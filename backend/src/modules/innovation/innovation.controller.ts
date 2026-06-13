import { Controller, Get } from '@nestjs/common';
import { ApiBearerAuth, ApiOperation, ApiTags } from '@nestjs/swagger';
import { InnovationService } from './innovation.service';

@ApiTags('innovation')
@ApiBearerAuth()
@Controller('innovation')
export class InnovationController {
  constructor(private readonly innovation: InnovationService) {}

  @Get('techniques')
  @ApiOperation({ summary: 'Lista de técnicas de estudio validadas' })
  techniques() {
    return this.innovation.list();
  }
}
