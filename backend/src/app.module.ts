import { Module } from '@nestjs/common';
import { ConfigModule, ConfigService } from '@nestjs/config';
import { TypeOrmModule } from '@nestjs/typeorm';
import { ThrottlerGuard, ThrottlerModule } from '@nestjs/throttler';
import { APP_GUARD } from '@nestjs/core';

import databaseConfig from './config/database.config';
import jwtConfig from './config/jwt.config';
import minimaxConfig from './config/minimax.config';

import { User } from './database/entities/user.entity';
import { Lesson } from './database/entities/lesson.entity';
import { Exercise } from './database/entities/exercise.entity';
import { UserProgress } from './database/entities/user-progress.entity';
import { StudySession } from './database/entities/study-session.entity';
import { Conversation } from './database/entities/conversation.entity';
import { ChatMessage } from './database/entities/chat-message.entity';
import { DailyMotivation } from './database/entities/daily-motivation.entity';
import { StudyTechnique } from './database/entities/study-technique.entity';

import { AuthModule } from './modules/auth/auth.module';
import { JwtAuthGuard } from './modules/auth/guards/jwt-auth.guard';
import { UsersModule } from './modules/users/users.module';
import { LearningModule } from './modules/learning/learning.module';
import { AiTutorModule } from './modules/ai-tutor/ai-tutor.module';
import { MonitoringModule } from './modules/monitoring/monitoring.module';
import { WellnessModule } from './modules/wellness/wellness.module';
import { InnovationModule } from './modules/innovation/innovation.module';
import { HealthModule } from './modules/health/health.module';

@Module({
  imports: [
    ConfigModule.forRoot({
      isGlobal: true,
      load: [databaseConfig, jwtConfig, minimaxConfig],
    }),

    ThrottlerModule.forRoot([
      { name: 'short', ttl: 1000, limit: 10 },
      { name: 'medium', ttl: 60000, limit: 100 },
      { name: 'long', ttl: 3600000, limit: 1000 },
    ]),

    TypeOrmModule.forRootAsync({
      inject: [ConfigService],
      useFactory: (config: ConfigService) => ({
        type: 'postgres',
        url: config.get<string>('DATABASE_URL'),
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
        synchronize: true, // ⚠️ solo en desarrollo; en producción usar migraciones
        logging: config.get('NODE_ENV') === 'development' ? ['error', 'warn'] : false,
      }),
    }),

    AuthModule,
    UsersModule,
    LearningModule,
    AiTutorModule,
    MonitoringModule,
    WellnessModule,
    InnovationModule,
    HealthModule,
  ],
  providers: [
    { provide: APP_GUARD, useClass: ThrottlerGuard },
    { provide: APP_GUARD, useClass: JwtAuthGuard },
  ],
})
export class AppModule {}
