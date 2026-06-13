import { ApiProperty } from '@nestjs/swagger';
import { IsOptional, IsString, IsUUID, MinLength } from 'class-validator';

export class ChatDto {
  @ApiProperty({ example: '¿Cómo se dice "estoy aprendiendo" en pasado?' })
  @IsString()
  @MinLength(1)
  message: string;

  @ApiProperty({ required: false, example: 'uuid-de-conversacion' })
  @IsOptional()
  @IsUUID()
  conversationId?: string;
}
