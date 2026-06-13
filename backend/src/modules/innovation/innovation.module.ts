import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { StudyTechnique } from '../../database/entities/study-technique.entity';
import { InnovationController } from './innovation.controller';
import { InnovationService } from './innovation.service';

@Module({
  imports: [TypeOrmModule.forFeature([StudyTechnique])],
  controllers: [InnovationController],
  providers: [InnovationService],
  exports: [InnovationService],
})
export class InnovationModule {}
