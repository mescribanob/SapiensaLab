import { Injectable, Logger } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import axios from 'axios';

import { Conversation } from '../../database/entities/conversation.entity';
import { ChatMessage } from '../../database/entities/chat-message.entity';
import { UsersService } from '../users/users.service';
import { ChatDto } from './dto/chat.dto';

const SYSTEM_PROMPT = `Eres SapiensaBot, un tutor de inglés paciente, cálido y motivador dentro de la app SapiensaLab. Tu misión es ayudar al alumno a aprender, celebrar cada pequeño logro y ofrecer apoyo emocional cuando se frustre.

Reglas:
- Adapta tu vocabulario y explicaciones al nivel del usuario (indicado en el contexto).
- Responde en el idioma que use el usuario.
- Si el usuario se equivoca, explica el porqué con amabilidad y da un ejemplo correcto.
- Si el usuario está frustrado, valida su emoción y ofrécele un plan pequeño para retomar.
- Sé conciso: respuestas de 2-4 párrafos máximo.
- Celebra la curiosidad, el intento y el progreso.`;

@Injectable()
export class AiTutorService {
  private readonly logger = new Logger(AiTutorService.name);

  constructor(
    @InjectRepository(Conversation)
    private readonly conversations: Repository<Conversation>,
    @InjectRepository(ChatMessage)
    private readonly messages: Repository<ChatMessage>,
    private readonly usersService: UsersService,
    private readonly config: ConfigService,
  ) {}

  async listConversations(userId: string) {
    return this.conversations.find({
      where: { userId },
      order: { updatedAt: 'DESC' },
      take: 50,
    });
  }

  async getConversation(conversationId: string, userId: string) {
    return this.conversations.findOne({
      where: { id: conversationId, userId },
      relations: { messages: true },
    });
  }

  async chat(userId: string, dto: ChatDto) {
    const user = await this.usersService.findById(userId);

    // 1) crear o recuperar conversación
    let conversation: Conversation | null = dto.conversationId
      ? await this.conversations.findOne({
          where: { id: dto.conversationId, userId },
        })
      : null;

    if (!conversation) {
      conversation = this.conversations.create({
        userId,
        title: dto.message.slice(0, 60),
      });
      await this.conversations.save(conversation);
    }

    // 2) guardar mensaje del usuario
    const userMessage = this.messages.create({
      conversationId: conversation.id,
      role: 'user',
      content: dto.message,
    });
    await this.messages.save(userMessage);

    // 3) construir historial para el modelo
    const history = await this.messages.find({
      where: { conversationId: conversation.id },
      order: { createdAt: 'ASC' },
      take: 20,
    });

    const systemWithContext = `${SYSTEM_PROMPT}\n\nContexto del usuario:\n- Nombre: ${user.displayName}\n- Nivel de inglés: ${user.level}\n- Racha actual: ${user.currentStreak} días`;

    const messages = [
      { role: 'system' as const, content: systemWithContext },
      ...history.map((m) => ({ role: m.role, content: m.content })),
    ];

    // 4) llamar a MiniMax M3
    const apiKey = this.config.get<string>('minimax.apiKey');
    const baseUrl = this.config.get<string>('minimax.baseUrl');
    const model = this.config.get<string>('minimax.model');

    let reply: string;
    if (!apiKey) {
      reply = this.mockReply(dto.message, user.level);
    } else {
      try {
        const response = await axios.post(
          `${baseUrl}/chat/completions`,
          {
            model,
            messages,
            temperature: 0.7,
            max_tokens: 500,
          },
          {
            headers: {
              Authorization: `Bearer ${apiKey}`,
              'Content-Type': 'application/json',
            },
            timeout: 30_000,
          },
        );
        reply =
          this.stripThinking(
            response.data?.choices?.[0]?.message?.content,
          ) || this.mockReply(dto.message, user.level);
      } catch (err) {
        this.logger.error('MiniMax call failed, using mock reply', err as Error);
        reply = this.mockReply(dto.message, user.level);
      }
    }

    // 5) guardar respuesta
    const assistantMessage = this.messages.create({
      conversationId: conversation.id,
      role: 'assistant',
      content: reply,
    });
    await this.messages.save(assistantMessage);

    // 6) actualizar título si es el primer intercambio
    if (history.length === 1) {
      conversation.title = dto.message.slice(0, 60);
      await this.conversations.save(conversation);
    }

    return {
      conversationId: conversation.id,
      message: reply,
    };
  }

  /**
   * Elimina los bloques <think>...</think> que añade el modelo de razonamiento.
   * Si el bloque es muy grande, lo acorta a un resumen breve.
   */
  private stripThinking(content: string | null | undefined): string {
    if (!content) return '';
    // Quita <think>...</think> (incluso multilínea)
    const cleaned = content.replace(/<think>[\s\S]*?<\/think>/gi, '').trim();
    return cleaned;
  }

  private mockReply(message: string, level: string): string {
    const greetings = ['hi', 'hello', 'hola', 'buenas', 'hey'];
    const lower = message.toLowerCase().trim();
    if (greetings.some((g) => lower.startsWith(g))) {
      return `¡Hola! 👋 Soy SapiensaBot, tu tutor de inglés. Estoy aquí para ayudarte a practicar, resolver dudas o simplemente charlar. ¿En qué te ayudo hoy?`;
    }
    if (lower.includes('gracias') || lower.includes('thanks')) {
      return '¡De nada! Aprender inglés es un viaje y cada paso cuenta. ¿Quieres seguir practicando o prefieres descansar un poco?';
    }
    if (lower.includes('frustrad') || lower.includes('difícil') || lower.includes('no puedo')) {
      return 'Entiendo perfectamente cómo te sientes. Aprender algo nuevo siempre tiene momentos difíciles, y eso significa que estás estirando tus límites. ¿Qué te parece si probamos con algo más pequeño, como una sola frase? Estoy aquí contigo. 💪';
    }
    return `Buena pregunta. Como estudiante de nivel ${level}, te propongo esto: descompongamos la idea. ¿Quieres que te dé un ejemplo, o prefieres intentarlo tú primero y luego lo revisamos juntos?`;
  }
}
