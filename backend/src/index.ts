// ===========================================
// FeedRSS AI - Backend Entry Point (Placeholder)
// ===========================================

import Fastify from 'fastify';
import cors from '@fastify/cors';

const fastify = Fastify({
  logger: true
});

// CORS
await fastify.register(cors, {
  origin: true
});

// Health check
fastify.get('/health', async () => {
  return { status: 'ok', timestamp: new Date().toISOString() };
});

// Placeholder route
fastify.get('/', async () => {
  return { 
    message: 'FeedRSS AI Backend',
    version: '1.0.0',
    status: 'placeholder - in development'
  };
});

// Start server
const start = async () => {
  try {
    const port = parseInt(process.env.PORT || '8080');
    await fastify.listen({ port, host: '0.0.0.0' });
    console.log(`🚀 Server running on port ${port}`);
  } catch (err) {
    fastify.log.error(err);
    process.exit(1);
  }
};

start();
