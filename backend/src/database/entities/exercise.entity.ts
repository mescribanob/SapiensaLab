import {
  Column,
  CreateDateColumn,
  Entity,
  Index,
  JoinColumn,
  ManyToOne,
  PrimaryGeneratedColumn,
} from 'typeorm';
import { Lesson } from './lesson.entity';

export type ExerciseType =
  | 'multiple_choice'
  | 'fill_blank'
  | 'true_false'
  | 'matching'
  | 'translation'
  | 'open';

@Entity('exercises')
@Index(['lesson', 'order'])
export class Exercise {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @ManyToOne(() => Lesson, (lesson) => lesson.exercises, { onDelete: 'CASCADE' })
  @JoinColumn({ name: 'lesson_id' })
  lesson: Lesson;

  @Column({ name: 'lesson_id', type: 'uuid' })
  lessonId: string;

  @Column({ type: 'varchar', length: 32 })
  type: ExerciseType;

  @Column({ type: 'text' })
  prompt: string;

  @Column({ name: 'prompt_translation', type: 'text', nullable: true })
  promptTranslation: string | null;

  @Column({ type: 'jsonb' })
  options: unknown; // varies by type: choices, word bank, etc.

  @Column({ name: 'correct_answer', type: 'jsonb' })
  correctAnswer: unknown;

  @Column({ type: 'text', nullable: true })
  explanation: string | null;

  @Column({ type: 'integer', default: 0 })
  order: number;

  @CreateDateColumn({ name: 'created_at' })
  createdAt: Date;
}
