import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { Lesson, LessonCategory } from '../../database/entities/lesson.entity';
import { Exercise } from '../../database/entities/exercise.entity';
import { UserProgress, ProgressStatus } from '../../database/entities/user-progress.entity';
import { StudySession } from '../../database/entities/study-session.entity';
import { SubmitExerciseDto } from './dto/submit-exercise.dto';

export interface CategorySummary {
  category: LessonCategory;
  totalLessons: number;
  completedLessons: number;
  progressPercentage: number;
}

@Injectable()
export class LearningService {
  constructor(
    @InjectRepository(Lesson) private readonly lessons: Repository<Lesson>,
    @InjectRepository(Exercise) private readonly exercises: Repository<Exercise>,
    @InjectRepository(UserProgress)
    private readonly progress: Repository<UserProgress>,
    @InjectRepository(StudySession)
    private readonly sessions: Repository<StudySession>,
  ) {}

  async getCategories(userId: string): Promise<CategorySummary[]> {
    const allLessons = await this.lessons.find({
      where: { status: 'published' },
    });

    const userProgress = await this.progress.find({ where: { userId } });
    const completedByLesson = new Set(
      userProgress.filter((p) => p.status === 'completed').map((p) => p.lessonId),
    );

    const categories: LessonCategory[] = [
      'reading',
      'listening',
      'grammar',
      'vocabulary',
      'writing',
    ];

    return categories.map((category) => {
      const lessonsInCat = allLessons.filter((l) => l.category === category);
      const completed = lessonsInCat.filter((l) => completedByLesson.has(l.id)).length;
      return {
        category,
        totalLessons: lessonsInCat.length,
        completedLessons: completed,
        progressPercentage:
          lessonsInCat.length === 0
            ? 0
            : Math.round((completed / lessonsInCat.length) * 100),
      };
    });
  }

  async getLessonsByCategory(category: LessonCategory, userId: string) {
    const lessons = await this.lessons.find({
      where: { category, status: 'published' },
      order: { order: 'ASC' },
    });
    const progress = await this.progress.find({ where: { userId } });
    const progressMap = new Map(progress.map((p) => [p.lessonId, p]));

    return lessons.map((l) => ({
      id: l.id,
      title: l.title,
      description: l.description,
      difficulty: l.difficulty,
      durationMinutes: l.durationMinutes,
      status: progressMap.get(l.id)?.status ?? 'not_started',
      score: progressMap.get(l.id)?.score ?? 0,
    }));
  }

  async getLessonDetail(lessonId: string, userId: string) {
    const lesson = await this.lessons.findOne({
      where: { id: lessonId },
      relations: { exercises: true },
    });
    if (!lesson) throw new NotFoundException('Lección no encontrada');

    const exercises = (lesson.exercises || []).sort((a, b) => a.order - b.order);
    const progress = await this.progress.findOne({
      where: { userId, lessonId },
    });

    return {
      id: lesson.id,
      title: lesson.title,
      description: lesson.description,
      category: lesson.category,
      difficulty: lesson.difficulty,
      durationMinutes: lesson.durationMinutes,
      status: progress?.status ?? 'not_started',
      score: progress?.score ?? 0,
      exercises: exercises.map((e) => ({
        id: e.id,
        type: e.type,
        prompt: e.prompt,
        promptTranslation: e.promptTranslation,
        options: e.options,
        // correctAnswer NO se envía al cliente antes de responder
      })),
    };
  }

  async submitExercise(
    userId: string,
    lessonId: string,
    exerciseId: string,
    dto: SubmitExerciseDto,
  ) {
    const exercise = await this.exercises.findOne({ where: { id: exerciseId } });
    if (!exercise) throw new NotFoundException('Ejercicio no encontrado');

    const isCorrect = this.checkAnswer(exercise, dto.answer);

    let progress = await this.progress.findOne({ where: { userId, lessonId } });
    if (!progress) {
      progress = this.progress.create({
        userId,
        lessonId,
        status: 'in_progress' as ProgressStatus,
        attemptsCount: 0,
        score: 0,
      });
    }
    progress.attemptsCount += 1;
    if (isCorrect) {
      progress.score = Math.min(100, progress.score + 100 / 5); // +20 por acierto
    }
    if (progress.score >= 80) {
      progress.status = 'completed';
      progress.completedAt = new Date();
    } else if (progress.score > 0) {
      progress.status = 'in_progress';
    }
    await this.progress.save(progress);

    // Track study session
    const session = this.sessions.create({
      userId,
      startedAt: new Date(),
      endedAt: new Date(),
      durationSeconds: 0,
      activity: 'exercise',
      activityId: exerciseId,
      metadata: { lessonId, isCorrect },
    });
    await this.sessions.save(session);

    return {
      correct: isCorrect,
      explanation: exercise.explanation,
      score: progress.score,
      status: progress.status,
    };
  }

  private checkAnswer(exercise: Exercise, answer: unknown): boolean {
    const correct = exercise.correctAnswer;
    if (Array.isArray(correct) && Array.isArray(answer)) {
      return JSON.stringify([...correct].sort()) === JSON.stringify([...answer].sort());
    }
    if (typeof correct === 'string' && typeof answer === 'string') {
      return correct.trim().toLowerCase() === answer.trim().toLowerCase();
    }
    if (typeof correct === 'boolean' && typeof answer === 'boolean') {
      return correct === answer;
    }
    return JSON.stringify(correct) === JSON.stringify(answer);
  }
}
