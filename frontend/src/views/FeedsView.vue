<script setup lang="ts">
import { Rss, Plus, Trash2 } from 'lucide-vue-next'
</script>

<template>
  <div class="min-h-screen p-8">
    <h1 class="text-2xl font-bold mb-6 text-gradient">Gestione Feed RSS</h1>
    
    <div class="glass-card">
      <p class="text-dark-400 mb-4">
        Editor JSON per la gestione dei feed (placeholder - Monaco Editor verrà integrato nella Fase 5)
      </p>
      
      <div class="bg-dark-900 rounded-lg p-4 font-mono text-sm text-dark-300">
        <pre>{
  "feeds": [
    {
      "name": "AWS Security Blog",
      "url": "https://aws.amazon.com/blogs/security/feed/"
    }
  ]
}</pre>
      </div>
    </div>
  </div>
</template>
