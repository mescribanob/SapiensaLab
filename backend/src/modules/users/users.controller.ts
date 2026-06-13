import { Body, Controller, Get, Patch, Post } from '@nestjs/common';
import { ApiBearerAuth, ApiOperation, ApiTags } from '@nestjs/swagger';
import { UsersService, UserStats } from './users.service';
import { UpdateProfileDto } from './dto/update-profile.dto';
import { CurrentUser } from '../../common/decorators/current-user.decorator';
import type { JwtPayload } from '../../common/decorators/current-user.decorator';

@ApiTags('users')
@ApiBearerAuth()
@Controller('users')
export class UsersController {
  constructor(private readonly users: UsersService) {}

  @Get('me')
  @ApiOperation({ summary: 'Perfil del usuario autenticado' })
  async me(@CurrentUser() user: JwtPayload) {
    return this.users.findById(user.sub);
  }

  @Patch('me')
  @ApiOperation({ summary: 'Editar perfil' })
  async update(@CurrentUser() user: JwtPayload, @Body() dto: UpdateProfileDto) {
    return this.users.updateProfile(user.sub, dto);
  }

  @Post('me/onboarding')
  @ApiOperation({ summary: 'Completar onboarding inicial' })
  async onboarding(@CurrentUser() user: JwtPayload, @Body() dto: UpdateProfileDto) {
    return this.users.completeOnboarding(user.sub, dto);
  }

  @Get('me/stats')
  @ApiOperation({ summary: 'Estadísticas del usuario' })
  stats(@CurrentUser() user: JwtPayload): Promise<UserStats> {
    return this.users.getStats(user.sub);
  }

  @Get('me/insights')
  @ApiOperation({ summary: 'Fortalezas y debilidades detectadas' })
  insights(@CurrentUser() user: JwtPayload) {
    return this.users.getStrengthsAndWeaknesses(user.sub);
  }
}
