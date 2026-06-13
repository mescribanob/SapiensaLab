import { Controller, Get } from '@nestjs/common';
import { Public } from '../../common/decorators/public.decorator';
import { ApiOperation, ApiTags } from '@nestjs/swagger';

@ApiTags('health')
@Controller('health')
export class HealthController {
  @Public()
  @Get()
  @ApiOperation({ summary: 'Health check del servicio' })
  health() {
    return {
      status: 'ok',
      timestamp: new Date().toISOString(),
      service: 'sapiensalab-api',
      version: '0.1.0',
    };
  }
}
