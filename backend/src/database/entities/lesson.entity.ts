import {
  Column,
  CreateDateColumn,
  Entity,
  Index,
  OneToMany,
  PrimaryGeneratedColumn,
  UpdateDateColumn,
} from 'typeorm';
import { Exercise } from './exercise.entity';

export type LessonCategory = 'reading' | 'listening' | 'grammar' | 'vocabulary' | 'writing';
export type LessonStatus = 'draft' | 'published';

@Entity('lessons')
@Index(['category', 'order'])
export class Lesson {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column({ type: 'varchar', length: 32 })
  category: LessonCategory;

  @Column({ type: 'varchar', length: 200 })
  title: string;

  @Column({ type: 'text' })
  description: string;

  @Column({ type: 'integer', default: 1 })
  difficulty: number; // 1-5

  @Column({ name: 'duration_minutes', type: 'integer', default: 10 })
  durationMinutes: number;

  @Column({ type: 'varchar', length: 16, default: 'published' })
  status: LessonStatus;

  @Column({ type: 'integer', default: 0 })
  order: number;

  @Column({ type: 'jsonb', default: {} })
  metadata: Record<string, unknown>;

  @CreateDateColumn({ name: 'created_at' })
  createdAt: Date;

  @UpdateDateColumn({ name: 'updated_at' })
  updatedAt: Date;

  @OneToMany(() => Exercise, (exercise) => exercise.lesson, { cascade: true })
  exercises: Exercise[];
}
