import { NestFactory } from '@nestjs/core';
import { ValidationPipe, VersioningType } from '@nestjs/common';
import { DocumentBuilder, SwaggerModule } from '@nestjs/swagger';
import helmet from 'helmet';
import { ConfigService } from '@nestjs/config';
import { AppModule } from './app.module';
import { HttpExceptionFilter } from './common/filters/http-exception.filter';
import { TransformInterceptor } from './common/interceptors/transform.interceptor';

async function bootstrap() {
  const app = await NestFactory.create(AppModule, { cors: true });
  const config = app.get(ConfigService);

  // Security
  app.use(helmet());

  // CORS
  const corsOrigins = (config.get<string>('CORS_ORIGINS') || '')
    .split(',')
    .map((o) => o.trim())
    .filter(Boolean);
  app.enableCors({
    origin: corsOrigins.length > 0 ? corsOrigins : true,
    credentials: true,
  });

  // Global prefix + versioning
  app.setGlobalPrefix(config.get<string>('API_PREFIX') || 'api/v1');
  app.enableVersioning({ type: VersioningType.URI, defaultVersion: '1' });

  // Global validation pipe
  app.useGlobalPipes(
    new ValidationPipe({
      whitelist: true,
      forbidNonWhitelisted: true,
      transform: true,
      transformOptions: { enableImplicitConversion: true },
    }),
  );

  // Global filters and interceptors
  app.useGlobalFilters(new HttpExceptionFilter());
  app.useGlobalInterceptors(new TransformInterceptor());

  // Swagger
  const swaggerConfig = new DocumentBuilder()
    .setTitle('SapiensaLab API')
    .setDescription('API REST de SapiensaLab — plataforma de aprendizaje móvil')
    .setVersion('0.1.0')
    .addBearerAuth()
    .addTag('auth', 'Registro, login y tokens')
    .addTag('users', 'Perfil de usuario')
    .addTag('learning', 'Categorías, lecciones y ejercicios')
    .addTag('ai-tutor', 'Chat con el asistente de IA')
    .addTag('monitoring', 'Estadísticas de estudio')
    .addTag('wellness', 'Mensajes motivacionales')
    .addTag('innovation', 'Técnicas de estudio validadas')
    .build();
  const document = SwaggerModule.createDocument(app, swaggerConfig);
  SwaggerModule.setup(`${config.get('API_PREFIX') || 'api/v1'}/docs`, app, document);

  const port = parseInt(config.get<string>('PORT') || '3000', 10);
  await app.listen(port);
  // eslint-disable-next-line no-console
  console.log(`🚀 SapiensaLab API corriendo en http://localhost:${port}/${config.get('API_PREFIX')}`);
  // eslint-disable-next-line no-console
  console.log(`📚 Swagger: http://localhost:${port}/${config.get('API_PREFIX')}/docs`);
}
bootstrap();
