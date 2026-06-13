import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { StudyTechnique } from '../../database/entities/study-technique.entity';

@Injectable()
export class InnovationService {
  constructor(
    @InjectRepository(StudyTechnique)
    private readonly techniques: Repository<StudyTechnique>,
  ) {}

  list() {
    return this.techniques.find({ order: { order: 'ASC' } });
  }
}
