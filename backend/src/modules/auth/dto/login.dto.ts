import { ApiProperty } from '@nestjs/swagger';
import { IsEmail, IsString, MinLength } from 'class-validator';

export class LoginDto {
  @ApiProperty({ example: 'ana@ejemplo.com' })
  @IsEmail()
  email: string;

  @ApiProperty({ example: 'MiPass123' })
  @IsString()
  @MinLength(8)
  password: string;
}
