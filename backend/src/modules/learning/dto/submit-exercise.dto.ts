import { ApiProperty } from '@nestjs/swagger';

export class SubmitExerciseDto {
  @ApiProperty({
    description: 'Respuesta del usuario (forma depende del tipo de ejercicio)',
    example: 'She goes to school every day.',
  })
  answer: unknown;
}
