export interface MotivationSeed {
  message: string;
  author?: string;
  category: 'general' | 'perseverance' | 'achievement' | 'curiosity' | 'rest';
}

export const motivationsSeed: MotivationSeed[] = [
  { message: 'Cada palabra nueva que aprendes es una puerta que se abre. Sigue así. 🚪', category: 'general' },
  { message: 'El progreso no es una línea recta. Habrá días difíciles, y eso es parte del camino.', category: 'perseverance' },
  { message: 'No te compares con quien empezó ayer. Compárate con quien eras hace un mes. 🌱', category: 'perseverance' },
  { message: 'Hoy aprendiste algo que ayer no sabías. Eso ya es un logro.', category: 'achievement' },
  { message: 'La curiosidad es el motor de todo aprendizaje. Mantenla viva.', category: 'curiosity' },
  { message: 'Descansar también es aprender. Tu cerebro necesita tiempo para integrar.', category: 'rest' },
  { message: 'Equivocarte es la forma más rápida de aprender. No le temas al error.', category: 'perseverance' },
  { message: 'Un minuto de práctica hoy vale más que una hora de intención mañana.', category: 'general' },
  { message: 'Tu cerebro está formando nuevas conexiones ahora mismo. Es magia real. ✨', category: 'achievement' },
  { message: 'Aprender es un acto de rebeldía contra la mediocridad. Bienvenido al club.', category: 'curiosity' },
  { message: 'No tienes que ser perfecto, solo tienes que seguir. Lo demás viene solo.', category: 'perseverance' },
  { message: 'La mejor inversión que puedes hacer es en ti mismo. Y lo estás haciendo.', category: 'achievement' },
  { message: '¿Sabías que tu cerebro consume el 20% de tu energía? Úsalo para algo que ames.', category: 'curiosity' },
  { message: 'Si no lo entiendes a la primera, es normal. A la tercera, será tuyo.', category: 'perseverance' },
  { message: 'Hoy es un gran día para ser un poco mejor que ayer.', category: 'general' },
];
