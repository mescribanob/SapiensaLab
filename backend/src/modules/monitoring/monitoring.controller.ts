import { Body, Controller, Get, Param, Post, Query } from '@nestjs/common';
import { ApiBearerAuth, ApiOperation, ApiTags } from '@nestjs/swagger';
import { MonitoringService } from './monitoring.service';
import { StartSessionDto } from './dto/start-session.dto';
import { CurrentUser } from '../../common/decorators/current-user.decorator';
import type { JwtPayload } from '../../common/decorators/current-user.decorator';

@ApiTags('monitoring')
@ApiBearerAuth()
@Controller('monitoring')
export class MonitoringController {
  constructor(private readonly monitoring: MonitoringService) {}

  @Post('sessions')
  @ApiOperation({ summary: 'Iniciar una sesión de estudio' })
  start(@CurrentUser() user: JwtPayload, @Body() dto: StartSessionDto) {
    return this.monitoring.startSession(user.sub, dto);
  }

  @Post('sessions/:id/end')
  @ApiOperation({ summary: 'Finalizar una sesión de estudio' })
  end(@CurrentUser() user: JwtPayload, @Param('id') id: string) {
    return this.monitoring.endSession(id, user.sub);
  }

  @Get('heatmap')
  @ApiOperation({ summary: 'Heatmap de actividad de los últimos N días' })
  heatmap(@CurrentUser() user: JwtPayload, @Query('days') days?: string) {
    const n = days ? Math.min(parseInt(days, 10) || 90, 365) : 90;
    return this.monitoring.getHeatmap(user.sub, n);
  }

  @Get('stats')
  @ApiOperation({ summary: 'Estadísticas agregadas (hoy, semana, mes)' })
  stats(@CurrentUser() user: JwtPayload) {
    return this.monitoring.getStats(user.sub);
  }
}
