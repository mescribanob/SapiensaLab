import { LessonCategory } from '../../entities/lesson.entity';
import { ExerciseType } from '../../entities/exercise.entity';

interface ExerciseSeed {
  type: ExerciseType;
  prompt: string;
  promptTranslation?: string;
  options: unknown;
  correctAnswer: unknown;
  explanation?: string;
}

interface LessonSeed {
  category: LessonCategory;
  title: string;
  description: string;
  difficulty: number;
  durationMinutes: number;
  order: number;
  exercises: ExerciseSeed[];
}

export const lessonsSeed: LessonSeed[] = [
  // ─────────── VOCABULARY ───────────
  {
    category: 'vocabulary',
    title: 'Saludos básicos',
    description: 'Aprende a saludar y presentarte en inglés.',
    difficulty: 1,
    durationMinutes: 8,
    order: 1,
    exercises: [
      {
        type: 'multiple_choice',
        prompt: '¿Cómo se dice "Hola" en inglés?',
        options: ['Hello', 'Goodbye', 'Please', 'Sorry'],
        correctAnswer: 'Hello',
        explanation: '"Hello" es el saludo estándar en inglés. Informalmente puedes decir "Hi".',
      },
      {
        type: 'multiple_choice',
        prompt: '¿Cuál es la forma correcta de decir "Me llamo Ana"?',
        options: [
          'I am name Ana',
          'My name is Ana',
          'I have name Ana',
          'Name my Ana',
        ],
        correctAnswer: 'My name is Ana',
        explanation: 'La estructura es "My name is [nombre]".',
      },
      {
        type: 'fill_blank',
        prompt: 'Good morning! How are ___?',
        options: null,
        correctAnswer: 'you',
        explanation: '"How are you?" es la pregunta estándar para preguntar cómo está alguien.',
      },
      {
        type: 'matching',
        prompt: 'Empareja cada saludo con su traducción:',
        options: {
          pairs: [
            { left: 'Hello', right: 'Hola' },
            { left: 'Goodbye', right: 'Adiós' },
            { left: 'Good morning', right: 'Buenos días' },
            { left: 'Good night', right: 'Buenas noches' },
          ],
        },
        correctAnswer: ['Hello-Hola', 'Goodbye-Adiós', 'Good morning-Buenos días', 'Good night-Buenas noches'],
      },
      {
        type: 'true_false',
        prompt: '"Hi" es una forma informal de decir "Hello".',
        options: null,
        correctAnswer: true,
        explanation: 'Correcto. "Hi" es informal, "Hello" es más neutral.',
      },
    ],
  },
  {
    category: 'vocabulary',
    title: 'La familia',
    description: 'Vocabulario para hablar de tu familia en inglés.',
    difficulty: 1,
    durationMinutes: 10,
    order: 2,
    exercises: [
      {
        type: 'multiple_choice',
        prompt: '¿Cómo se dice "madre" en inglés?',
        options: ['Father', 'Mother', 'Sister', 'Brother'],
        correctAnswer: 'Mother',
      },
      {
        type: 'fill_blank',
        prompt: 'My sister is ___ than me. (older/younger/taller)',
        options: ['older', 'younger', 'taller'],
        correctAnswer: 'older',
        explanation: 'Cualquiera de las tres puede ser correcta gramaticalmente; aquí elegimos "older" como ejemplo.',
      },
      {
        type: 'multiple_choice',
        prompt: '¿Cómo se dice "tío" en inglés?',
        options: ['Uncle', 'Cousin', 'Nephew', 'Grandfather'],
        correctAnswer: 'Uncle',
      },
      {
        type: 'translation',
        prompt: 'Traduce: "Tengo dos hermanos y una hermana."',
        options: null,
        correctAnswer: 'I have two brothers and one sister.',
        explanation: 'Plural de brother es brothers, sister es sisters. "Tengo" = "I have".',
      },
    ],
  },

  // ─────────── GRAMMAR ───────────
  {
    category: 'grammar',
    title: 'Presente simple',
    description: 'Aprende a usar el presente simple en inglés.',
    difficulty: 2,
    durationMinutes: 12,
    order: 1,
    exercises: [
      {
        type: 'fill_blank',
        prompt: 'She ___ to school every day. (go)',
        options: null,
        correctAnswer: 'goes',
        explanation: 'En presente simple, en tercera persona del singular, añadimos -s o -es al verbo. "Go" → "goes".',
      },
      {
        type: 'fill_blank',
        prompt: 'They ___ English on Mondays. (study)',
        options: null,
        correctAnswer: 'study',
        explanation: 'Con I, you, we, they el verbo queda en su forma base.',
      },
      {
        type: 'true_false',
        prompt: '"He go to work" es una oración correcta en presente simple.',
        options: null,
        correctAnswer: false,
        explanation: 'Incorrecto. Debe ser "He goes to work".',
      },
      {
        type: 'multiple_choice',
        prompt: '¿Cuál es la forma negativa correcta?',
        options: [
          'She don\'t like coffee',
          'She doesn\'t likes coffee',
          'She doesn\'t like coffee',
          'She not like coffee',
        ],
        correctAnswer: 'She doesn\'t like coffee',
        explanation: 'En la negación, usamos "doesn\'t" + verbo en forma base.',
      },
    ],
  },
  {
    category: 'grammar',
    title: 'Artículos a, an, the',
    description: 'Cuándo usar cada artículo en inglés.',
    difficulty: 2,
    durationMinutes: 10,
    order: 2,
    exercises: [
      {
        type: 'fill_blank',
        prompt: 'I saw ___ elephant at the zoo. (a/an/the)',
        options: null,
        correctAnswer: 'an',
        explanation: '"Elephant" empieza con vocal, así que usamos "an".',
      },
      {
        type: 'multiple_choice',
        prompt: 'Completa: "___ sun is bright today"',
        options: ['A', 'An', 'The', 'no article'],
        correctAnswer: 'The',
        explanation: '"The sun" usa "the" porque ambos hablantes saben a qué sol nos referimos.',
      },
    ],
  },

  // ─────────── READING ───────────
  {
    category: 'reading',
    title: 'Una mañana en el café',
    description: 'Lee un texto corto y responde preguntas de comprensión.',
    difficulty: 1,
    durationMinutes: 8,
    order: 1,
    exercises: [
      {
        type: 'multiple_choice',
        prompt: 'Lee: "Maria goes to the café every morning. She orders a coffee and reads a book." ¿Qué hace María cada mañana?',
        options: [
          'Va al cine',
          'Va al café y lee',
          'Cocina en casa',
          'Trabaja en una oficina',
        ],
        correctAnswer: 'Va al café y lee',
      },
      {
        type: 'true_false',
        prompt: 'Según el texto, María pide un café por la mañana.',
        options: null,
        correctAnswer: true,
      },
    ],
  },

  // ─────────── LISTENING ───────────
  {
    category: 'listening',
    title: 'Pronunciación de números 1-10',
    description: 'Escucha y reconoce los números en inglés.',
    difficulty: 1,
    durationMinutes: 6,
    order: 1,
    exercises: [
      {
        type: 'multiple_choice',
        prompt: '¿Qué número escuchas? (audio: "seven")',
        options: ['Five', 'Six', 'Seven', 'Eight'],
        correctAnswer: 'Seven',
      },
      {
        type: 'fill_blank',
        prompt: 'Spell the number you hear: (audio: "four")',
        options: null,
        correctAnswer: 'F-O-U-R',
      },
    ],
  },

  // ─────────── WRITING ───────────
  {
    category: 'writing',
    title: 'Escribe sobre ti',
    description: 'Practica la escritura presentándote en inglés.',
    difficulty: 2,
    durationMinutes: 10,
    order: 1,
    exercises: [
      {
        type: 'open',
        prompt: 'Escribe 3 frases presentándote: nombre, edad y hobby favorito.',
        options: null,
        correctAnswer: null,
        explanation: 'No hay una única respuesta correcta. Lo importante es que uses "My name is", "I am X years old" y "I like".',
      },
    ],
  },
];
