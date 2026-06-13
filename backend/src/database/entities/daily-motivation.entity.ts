import {
  Column,
  CreateDateColumn,
  Entity,
  Index,
  PrimaryGeneratedColumn,
} from 'typeorm';

export type MotivationCategory = 'general' | 'perseverance' | 'achievement' | 'curiosity' | 'rest';

@Entity('daily_motivations')
@Index(['activeDate'])
export class DailyMotivation {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column({ type: 'text' })
  message: string;

  @Column({ type: 'varchar', length: 32, default: 'general' })
  category: MotivationCategory;

  @Column({ name: 'author', type: 'varchar', length: 100, nullable: true })
  author: string | null;

  @Column({ name: 'active_date', type: 'date', nullable: true })
  activeDate: Date | null;

  @CreateDateColumn({ name: 'created_at' })
  createdAt: Date;
}
