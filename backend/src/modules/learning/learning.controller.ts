import { Body, Controller, Get, Param, Post, Query } from '@nestjs/common';
import { ApiBearerAuth, ApiOperation, ApiTags } from '@nestjs/swagger';
import { LearningService, CategorySummary } from './learning.service';
import { SubmitExerciseDto } from './dto/submit-exercise.dto';
import { CurrentUser } from '../../common/decorators/current-user.decorator';
import type { JwtPayload } from '../../common/decorators/current-user.decorator';

@ApiTags('learning')
@ApiBearerAuth()
@Controller('learning')
export class LearningController {
  constructor(private readonly learning: LearningService) {}

  @Get('categories')
  @ApiOperation({ summary: 'Resumen de categorías con progreso del usuario' })
  categories(@CurrentUser() user: JwtPayload): Promise<CategorySummary[]> {
    return this.learning.getCategories(user.sub);
  }

  @Get('categories/:category/lessons')
  @ApiOperation({ summary: 'Lecciones de una categoría' })
  lessonsByCategory(
    @CurrentUser() user: JwtPayload,
    @Param('category') category: string,
  ) {
    return this.learning.getLessonsByCategory(category as any, user.sub);
  }

  @Get('lessons/:id')
  @ApiOperation({ summary: 'Detalle de una lección con sus ejercicios' })
  lessonDetail(@CurrentUser() user: JwtPayload, @Param('id') id: string) {
    return this.learning.getLessonDetail(id, user.sub);
  }

  @Post('lessons/:lessonId/exercises/:exerciseId/submit')
  @ApiOperation({ summary: 'Enviar respuesta a un ejercicio' })
  submit(
    @CurrentUser() user: JwtPayload,
    @Param('lessonId') lessonId: string,
    @Param('exerciseId') exerciseId: string,
    @Body() dto: SubmitExerciseDto,
  ) {
    return this.learning.submitExercise(user.sub, lessonId, exerciseId, dto);
  }
}
