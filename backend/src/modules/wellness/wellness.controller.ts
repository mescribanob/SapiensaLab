import { Controller, Get, Post, Body } from '@nestjs/common';
import { ApiBearerAuth, ApiOperation, ApiTags } from '@nestjs/swagger';
import { WellnessService } from './wellness.service';

@ApiTags('wellness')
@ApiBearerAuth()
@Controller('wellness')
export class WellnessController {
  constructor(private readonly wellness: WellnessService) {}

  @Get('daily-message')
  @ApiOperation({ summary: 'Mensaje motivacional del día' })
  daily() {
    return this.wellness.getDailyMessage();
  }
}
