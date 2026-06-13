import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { Lesson } from '../../database/entities/lesson.entity';
import { Exercise } from '../../database/entities/exercise.entity';
import { UserProgress } from '../../database/entities/user-progress.entity';
import { StudySession } from '../../database/entities/study-session.entity';
import { LearningController } from './learning.controller';
import { LearningService } from './learning.service';

@Module({
  imports: [TypeOrmModule.forFeature([Lesson, Exercise, UserProgress, StudySession])],
  controllers: [LearningController],
  providers: [LearningService],
  exports: [LearningService],
})
export class LearningModule {}
