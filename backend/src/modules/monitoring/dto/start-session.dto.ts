import { ApiProperty } from '@nestjs/swagger';
import { IsOptional, IsString, IsUUID } from 'class-validator';

export class StartSessionDto {
  @ApiProperty({ required: false, example: 'lesson' })
  @IsOptional()
  @IsString()
  activity?: string;

  @ApiProperty({ required: false })
  @IsOptional()
  @IsUUID()
  activityId?: string;
}
