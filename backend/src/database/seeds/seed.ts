/**
 * Seed: lecciones y ejercicios de inglés (A1-A2), mensajes motivacionales y técnicas de estudio.
 *
 * Uso:
 *   npm run seed
 */
import { DataSource } from 'typeorm';
import { config as loadEnv } from 'dotenv';
import { User } from '../entities/user.entity';
import { Lesson } from '../entities/lesson.entity';
import { Exercise } from '../entities/exercise.entity';
import { UserProgress } from '../entities/user-progress.entity';
import { StudySession } from '../entities/study-session.entity';
import { Conversation } from '../entities/conversation.entity';
import { ChatMessage } from '../entities/chat-message.entity';
import { DailyMotivation } from '../entities/daily-motivation.entity';
import { StudyTechnique } from '../entities/study-technique.entity';
import { lessonsSeed } from './data/lessons.seed';
import { motivationsSeed } from './data/motivations.seed';
import { techniquesSeed } from './data/techniques.seed';

loadEnv();

async function main() {
  const ds = new DataSource({
    type: 'postgres',
    url: process.env.DATABASE_URL,
    entities: [
      User,
      Lesson,
      Exercise,
      UserProgress,
      StudySession,
      Conversation,
      ChatMessage,
      DailyMotivation,
      StudyTechnique,
    ],
    synchronize: true,
  });
  await ds.initialize();
  console.log('📦 Conectado a la BD');

  // Limpiar tablas de contenido (no tocamos usuarios)
  await ds.getRepository(Exercise).delete({});
  await ds.getRepository(Lesson).delete({});
  await ds.getRepository(DailyMotivation).delete({});
  await ds.getRepository(StudyTechnique).delete({});

  // Insertar lecciones + ejercicios
  for (const lessonData of lessonsSeed) {
    const lesson = ds.getRepository(Lesson).create({
      category: lessonData.category,
      title: lessonData.title,
      description: lessonData.description,
      difficulty: lessonData.difficulty,
      durationMinutes: lessonData.durationMinutes,
      status: 'published',
      order: lessonData.order,
      metadata: {},
    });
    const saved = await ds.getRepository(Lesson).save(lesson);
    for (let i = 0; i < lessonData.exercises.length; i++) {
      const ex = lessonData.exercises[i];
      await ds.getRepository(Exercise).save(
        ds.getRepository(Exercise).create({
          lessonId: saved.id,
          type: ex.type,
          prompt: ex.prompt,
          promptTranslation: ex.promptTranslation ?? null,
          options: ex.options,
          correctAnswer: ex.correctAnswer,
          explanation: ex.explanation ?? null,
          order: i,
        }),
      );
    }
  }
  console.log(`✅ ${lessonsSeed.length} lecciones creadas con ejercicios`);

  // Motivaciones
  for (const m of motivationsSeed) {
    await ds.getRepository(DailyMotivation).save(
      ds.getRepository(DailyMotivation).create({
        message: m.message,
        author: m.author ?? null,
        category: m.category,
        activeDate: null,
      }),
    );
  }
  console.log(`✅ ${motivationsSeed.length} mensajes motivacionales creados`);

  // Técnicas
  for (let i = 0; i < techniquesSeed.length; i++) {
    const t = techniquesSeed[i];
    await ds.getRepository(StudyTechnique).save(
      ds.getRepository(StudyTechnique).create({
        title: t.title,
        description: t.description,
        shortSummary: t.shortSummary,
        steps: t.steps,
        reference: t.reference ?? null,
        order: i,
      }),
    );
  }
  console.log(`✅ ${techniquesSeed.length} técnicas de estudio creadas`);

  await ds.destroy();
  console.log('🎉 Seed completado');
}

main().catch((err) => {
  console.error('❌ Error en seed:', err);
  process.exit(1);
});
