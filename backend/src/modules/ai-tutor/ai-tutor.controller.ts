import { Body, Controller, Get, Param, Post } from '@nestjs/common';
import { ApiBearerAuth, ApiOperation, ApiTags } from '@nestjs/swagger';
import { AiTutorService } from './ai-tutor.service';
import { ChatDto } from './dto/chat.dto';
import { CurrentUser } from '../../common/decorators/current-user.decorator';
import type { JwtPayload } from '../../common/decorators/current-user.decorator';

@ApiTags('ai-tutor')
@ApiBearerAuth()
@Controller('ai-tutor')
export class AiTutorController {
  constructor(private readonly tutor: AiTutorService) {}

  @Get('conversations')
  @ApiOperation({ summary: 'Listar conversaciones del usuario' })
  conversations(@CurrentUser() user: JwtPayload) {
    return this.tutor.listConversations(user.sub);
  }

  @Get('conversations/:id')
  @ApiOperation({ summary: 'Detalle de una conversación' })
  conversation(@CurrentUser() user: JwtPayload, @Param('id') id: string) {
    return this.tutor.getConversation(id, user.sub);
  }

  @Post('chat')
  @ApiOperation({ summary: 'Enviar mensaje al AI Tutor' })
  chat(@CurrentUser() user: JwtPayload, @Body() dto: ChatDto) {
    return this.tutor.chat(user.sub, dto);
  }
}
