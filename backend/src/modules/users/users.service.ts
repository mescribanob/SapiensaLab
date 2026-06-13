import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { User } from '../../database/entities/user.entity';
import { UserProgress } from '../../database/entities/user-progress.entity';
import { UpdateProfileDto } from './dto/update-profile.dto';

export interface UserStats {
  totalActiveDays: number;
  totalExercisesCompleted: number;
  totalMinutesStudied: number;
  totalPoints: number;
  currentStreak: number;
  bestStreak: number;
}

export interface StrengthWeakness {
  category: string;
  averageScore: number;
  attempts: number;
}

@Injectable()
export class UsersService {
  constructor(
    @InjectRepository(User) private readonly users: Repository<User>,
    @InjectRepository(UserProgress)
    private readonly progress: Repository<UserProgress>,
  ) {}

  async findById(id: string): Promise<User> {
    const user = await this.users.findOne({ where: { id } });
    if (!user) throw new NotFoundException('Usuario no encontrado');
    return user;
  }

  async updateProfile(id: string, dto: UpdateProfileDto): Promise<User> {
    const user = await this.findById(id);
    Object.assign(user, dto);
    return this.users.save(user);
  }

  async completeOnboarding(id: string, data: Partial<UpdateProfileDto>): Promise<User> {
    const user = await this.findById(id);
    Object.assign(user, data);
    return this.users.save(user);
  }

  async getStats(userId: string): Promise<UserStats> {
    const user = await this.findById(userId);
    const progress = await this.progress.find({ where: { userId } });
    const completed = progress.filter((p) => p.status === 'completed');
    const totalPoints = completed.reduce((sum, p) => sum + p.score, 0) + user.totalPoints;

    return {
      totalActiveDays: 0, // se calcula desde study_sessions
      totalExercisesCompleted: completed.length,
      totalMinutesStudied: 0,
      totalPoints,
      currentStreak: user.currentStreak,
      bestStreak: user.bestStreak,
    };
  }

  async getStrengthsAndWeaknesses(userId: string): Promise<{
    strengths: StrengthWeakness[];
    weaknesses: StrengthWeakness[];
  }> {
    const rows = await this.progress
      .createQueryBuilder('p')
      .leftJoinAndSelect('p.lesson', 'l')
      .where('p.user_id = :userId', { userId })
      .andWhere('p.attempts_count > 0')
      .getMany();

    const byCategory = new Map<string, { sum: number; count: number }>();
    for (const p of rows) {
      if (!p.lesson) continue;
      const cur = byCategory.get(p.lesson.category) ?? { sum: 0, count: 0 };
      cur.sum += p.score;
      cur.count += 1;
      byCategory.set(p.lesson.category, cur);
    }

    const list: StrengthWeakness[] = Array.from(byCategory.entries()).map(
      ([category, { sum, count }]) => ({
        category,
        averageScore: Math.round(sum / count),
        attempts: count,
      }),
    );

    list.sort((a, b) => b.averageScore - a.averageScore);
    return {
      strengths: list.slice(0, 2),
      weaknesses: list.slice(-2).reverse(),
    };
  }
}
