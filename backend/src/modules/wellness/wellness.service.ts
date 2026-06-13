import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { DailyMotivation } from '../../database/entities/daily-motivation.entity';

@Injectable()
export class WellnessService {
  constructor(
    @InjectRepository(DailyMotivation)
    private readonly motivations: Repository<DailyMotivation>,
  ) {}

  async getDailyMessage(): Promise<DailyMotivation> {
    const today = new Date();
    today.setHours(0, 0, 0, 0);

    // 1) mensaje del día si está pre-asignado
    const pinned = await this.motivations.findOne({
      where: { activeDate: today },
    });
    if (pinned) return pinned;

    // 2) pseudo-random estable según día del año
    const dayOfYear = Math.floor(
      (today.getTime() - new Date(today.getFullYear(), 0, 0).getTime()) / 86400000,
    );
    const count = await this.motivations.count();
    if (count === 0) {
      return this.motivations.create({
        message:
          'Hoy es un buen día para aprender algo nuevo. Empieza pequeño, pero empieza. 🌱',
        author: 'SapiensaLab',
        category: 'general',
        activeDate: null,
      });
    }
    const index = dayOfYear % count;
    const all = await this.motivations.find({ order: { id: 'ASC' } });
    return all[index];
  }
}
