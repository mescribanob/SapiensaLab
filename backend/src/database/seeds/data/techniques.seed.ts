export interface TechniqueSeed {
  title: string;
  shortSummary: string;
  description: string;
  steps: string[];
  reference?: string;
}

export const techniquesSeed: TechniqueSeed[] = [
  {
    title: 'Repetición espaciada',
    shortSummary: 'Repasar en intervalos crecientes para fijar en la memoria a largo plazo.',
    description: 'La repetición espaciada aprovecha la "curva del olvido" de Ebbinghaus. Al repasar un concepto justo antes de olvidarlo, se refuerza la huella en la memoria a largo plazo. Herramientas como Anki lo automatizan.',
    steps: [
      'Crea tarjetas con un concepto y su definición/ejemplo.',
      'Repasa las tarjetas cada día al iniciar la sesión.',
      'Marca cada tarjeta como "fácil", "normal" o "difícil".',
      'Las fáciles vuelven en intervalos largos (7, 14, 30 días).',
      'Las difíciles vuelven al día siguiente.',
    ],
    reference: 'Ebbinghaus, H. (1885). Memory: A Contribution to Experimental Psychology.',
  },
  {
    title: 'Active recall (recuperación activa)',
    shortSummary: 'Intentar recordar la respuesta antes de mirar la solución.',
    description: 'En lugar de releer pasivamente, intenta recordar activamente. El esfuerzo de recuperar la información de tu memoria fortalece las conexiones neuronales mucho más que la relectura.',
    steps: [
      'Lee un concepto o definición.',
      'Cierra el material.',
      'Intenta explicarlo o reproducirlo en voz alta o por escrito.',
      'Compara tu respuesta con la original.',
      'Identifica huecos y vuelve a intentar.',
    ],
    reference: 'Karpicke, J. D., & Roediger, H. L. (2008). The critical importance of retrieval for learning.',
  },
  {
    title: 'Técnica Pomodoro',
    shortSummary: '25 minutos de trabajo + 5 minutos de descanso, repetidamente.',
    description: 'Alterna bloques cortos de concentración profunda con descansos breves. Mantiene la atención alta y previene la fatiga mental. Ideal para sesiones de práctica y ejercicios.',
    steps: [
      'Elige una sola tarea.',
      'Pon un temporizador de 25 minutos.',
      'Trabaja sin interrupciones hasta que suene.',
      'Descansa 5 minutos (paseo, estiramientos, agua).',
      'Cada 4 pomodoros, haz una pausa larga de 15-30 minutos.',
    ],
    reference: 'Cirillo, F. (1987). The Pomodoro Technique.',
  },
  {
    title: 'Interleaving (práctica intercalada)',
    shortSummary: 'Mezclar diferentes tipos de ejercicios en una misma sesión.',
    description: 'En lugar de practicar una sola habilidad por mucho tiempo (práctica en bloque), alterna entre varias. Aunque se siente más difícil, mejora la retención y la capacidad de distinguir contextos.',
    steps: [
      'Prepara ejercicios de 3-4 categorías diferentes.',
      'Alterna entre ellos en bloques cortos (5-10 min cada uno).',
      'No busques perfección en una sola categoría antes de cambiar.',
      'Al final, reflexiona sobre qué patrón detectas entre categorías.',
    ],
    reference: 'Rohrer, D., & Taylor, K. (2007). The shuffling of mathematics problems improves learning.',
  },
  {
    title: 'Elaboración',
    shortSummary: 'Conectar lo nuevo con lo que ya sabes, con ejemplos propios.',
    description: 'Cuando aprendes algo nuevo, no lo memorices: explícalo con tus palabras, pon un ejemplo de tu vida, o conéctalo con algo que ya conoces. Esto crea una red de asociaciones más sólida.',
    steps: [
      'Después de leer un concepto, cierra el material.',
      'Escribe una explicación con tus propias palabras.',
      'Pon un ejemplo personal o cotidiano.',
      'Conecta con algo que ya sabías antes.',
      'Compara tu explicación con la fuente.',
    ],
  },
  {
    title: 'Dual coding',
    shortSummary: 'Combinar información verbal con imágenes o visualizaciones.',
    description: 'El cerebro procesa verbal y visual por canales distintos. Combinarlos refuerza el aprendizaje. Útil para vocabulario, gramática, listas, etc.',
    steps: [
      'Para cada concepto nuevo, dibuja un esquema, mapa mental o icono.',
      'Asocia cada palabra nueva con una imagen mental vívida.',
      'Repasa combinando lectura de la palabra + visualización de la imagen.',
    ],
    reference: 'Paivio, A. (1971). Imagery and verbal processes.',
  },
  {
    title: 'Aprendizaje por enseñanza',
    shortSummary: 'Explicarle a otra persona (o a ti mismo) lo aprendido.',
    description: 'Enseñar es la mejor forma de aprender. Si puedes explicarlo de forma que otro lo entienda, lo entiendes tú de verdad. No hace falta otra persona: háblate en voz alta o escríbelo.',
    steps: [
      'Estudia un tema durante 20-30 minutos.',
      'Cierra el material.',
      'Explícalo en voz alta como si le enseñaras a un niño de 10 años.',
      'Identifica los puntos donde te atascas.',
      'Vuelve al material solo en esos puntos.',
    ],
    reference: 'Fiorella, L., & Mayer, R. E. (2013). The relative benefits of learning by teaching.',
  },
  {
    title: 'Chunking (agrupación)',
    shortSummary: 'Agrupar información en bloques significativos.',
    description: 'La memoria de trabajo solo retiene 4±1 elementos a la vez. Agrupar información en chunks con significado permite manejar más cantidad. Ejemplo: recordar un teléfono como 654-32-11-09 en lugar de 10 dígitos sueltos.',
    steps: [
      'Identifica patrones o significados en la información.',
      'Agrupa los elementos en bloques coherentes.',
      'Asigna una etiqueta a cada bloque.',
      'Practica recordar primero los bloques, luego el detalle.',
    ],
    reference: 'Miller, G. A. (1956). The magical number seven, plus or minus two.',
  },
];
