import { ApiProperty } from '@nestjs/swagger';
import {
  IsArray,
  IsEmail,
  IsIn,
  IsNotEmpty,
  IsOptional,
  IsString,
  Matches,
  MinLength,
} from 'class-validator';

const LEVELS = ['A1', 'A2', 'B1', 'B2', 'C1', 'C2'] as const;

export class RegisterDto {
  @ApiProperty({ example: 'ana@ejemplo.com' })
  @IsEmail()
  email: string;

  @ApiProperty({ example: 'MiPass123' })
  @IsString()
  @MinLength(8)
  @Matches(/^(?=.*[A-Z])(?=.*\d).+/, {
    message: 'El password debe tener al menos 1 mayúscula y 1 número',
  })
  password: string;

  @ApiProperty({ example: 'Ana García' })
  @IsString()
  @IsNotEmpty()
  @MinLength(2)
  displayName: string;

  @ApiProperty({ example: 'A1', enum: LEVELS, required: false })
  @IsOptional()
  @IsIn(LEVELS)
  level?: typeof LEVELS[number];

  @ApiProperty({ example: ['viajar', 'trabajo'], required: false })
  @IsOptional()
  @IsArray()
  interests?: string[];

  @ApiProperty({ example: { days: ['lun', 'mie'], hours: '19-21' }, required: false })
  @IsOptional()
  availability?: Record<string, unknown>;
}
