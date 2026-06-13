import {
  Column,
  CreateDateColumn,
  Entity,
  PrimaryGeneratedColumn,
} from 'typeorm';

@Entity('study_techniques')
export class StudyTechnique {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column({ type: 'varchar', length: 150 })
  title: string;

  @Column({ type: 'text' })
  description: string;

  @Column({ name: 'short_summary', type: 'varchar', length: 280 })
  shortSummary: string;

  @Column({ type: 'jsonb', default: [] })
  steps: string[];

  @Column({ name: 'reference', type: 'varchar', length: 500, nullable: true })
  reference: string | null;

  @Column({ type: 'integer', default: 0 })
  order: number;

  @CreateDateColumn({ name: 'created_at' })
  createdAt: Date;
}
