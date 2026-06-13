import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Between, Repository } from 'typeorm';
import { StudySession } from '../../database/entities/study-session.entity';
import { UserProgress } from '../../database/entities/user-progress.entity';
import { StartSessionDto } from './dto/start-session.dto';

export interface HeatmapDay {
  date: string; // YYYY-MM-DD
  count: number;
  intensity: 0 | 1 | 2 | 3 | 4;
}

@Injectable()
export class MonitoringService {
  constructor(
    @InjectRepository(StudySession)
    private readonly sessions: Repository<StudySession>,
    @InjectRepository(UserProgress)
    private readonly progress: Repository<UserProgress>,
  ) {}

  async startSession(userId: string, dto: StartSessionDto) {
    const session = this.sessions.create({
      userId,
      startedAt: new Date(),
      activity: dto.activity ?? null,
      activityId: dto.activityId ?? null,
    });
    return this.sessions.save(session);
  }

  async endSession(sessionId: string, userId: string) {
    const session = await this.sessions.findOne({ where: { id: sessionId, userId } });
    if (!session) return null;
    session.endedAt = new Date();
    session.durationSeconds = Math.floor(
      (session.endedAt.getTime() - session.startedAt.getTime()) / 1000,
    );
    return this.sessions.save(session);
  }

  async getHeatmap(userId: string, days = 90): Promise<HeatmapDay[]> {
    const since = new Date();
    since.setDate(since.getDate() - days);

    const sessions = await this.sessions
      .createQueryBuilder('s')
      .where('s.user_id = :userId', { userId })
      .andWhere('s.started_at >= :since', { since })
      .getMany();

    const byDay = new Map<string, number>();
    for (const s of sessions) {
      const key = s.startedAt.toISOString().slice(0, 10);
      byDay.set(key, (byDay.get(key) ?? 0) + 1);
    }

    const result: HeatmapDay[] = [];
    const cursor = new Date(since);
    const today = new Date();
    while (cursor <= today) {
      const key = cursor.toISOString().slice(0, 10);
      const count = byDay.get(key) ?? 0;
      result.push({
        date: key,
        count,
        intensity: this.intensity(count),
      });
      cursor.setDate(cursor.getDate() + 1);
    }
    return result;
  }

  async getStats(userId: string) {
    const today = new Date();
    today.setHours(0, 0, 0, 0);
    const weekAgo = new Date(today);
    weekAgo.setDate(weekAgo.getDate() - 7);
    const monthAgo = new Date(today);
    monthAgo.setDate(monthAgo.getDate() - 30);

    const sessions = await this.sessions.find({
      where: {
        userId,
        startedAt: Between(monthAgo, new Date()),
      },
    });

    const totalToday = sessions
      .filter((s) => s.startedAt >= today)
      .reduce((sum, s) => sum + s.durationSeconds, 0);
    const totalWeek = sessions
      .filter((s) => s.startedAt >= weekAgo)
      .reduce((sum, s) => sum + s.durationSeconds, 0);
    const totalMonth = sessions.reduce((sum, s) => sum + s.durationSeconds, 0);

    const completed = await this.progress.count({
      where: { userId, status: 'completed' },
    });

    return {
      totalSecondsToday: totalToday,
      totalSecondsWeek: totalWeek,
      totalSecondsMonth: totalMonth,
      totalExercisesCompleted: completed,
    };
  }

  private intensity(count: number): 0 | 1 | 2 | 3 | 4 {
    if (count === 0) return 0;
    if (count <= 2) return 1;
    if (count <= 5) return 2;
    if (count <= 10) return 3;
    return 4;
  }
}
