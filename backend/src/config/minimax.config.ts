import { registerAs } from '@nestjs/config';

export default registerAs('minimax', () => ({
  apiKey: process.env.MINIMAX_API_KEY,
  baseUrl: process.env.MINIMAX_BASE_URL || 'https://api.minimax.chat/v1',
  model: process.env.MINIMAX_MODEL || 'MiniMax-M3',
}));
