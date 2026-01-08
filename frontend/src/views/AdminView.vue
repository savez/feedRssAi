<script setup lang="ts">
import { RefreshCw, Trash2, Download, Database, Activity } from 'lucide-vue-next'
</script>

<template>
  <div class="min-h-screen p-8">
    <h1 class="text-2xl font-bold mb-6 text-gradient">Pannello Admin</h1>
    
    <div class="grid gap-6 md:grid-cols-2">
      <!-- Status -->
      <div class="glass-card">
        <h2 class="text-lg font-semibold mb-4 flex items-center gap-2">
          <Activity class="w-5 h-5 text-accent-500" />
          Stato Sistema
        </h2>
        <div class="space-y-3">
          <div class="flex justify-between">
            <span class="text-dark-400">Backend</span>
            <span class="text-accent-400">● Online</span>
          </div>
          <div class="flex justify-between">
            <span class="text-dark-400">Ollama</span>
            <span class="text-accent-400">● Online</span>
          </div>
          <div class="flex justify-between">
            <span class="text-dark-400">PostgreSQL</span>
            <span class="text-accent-400">● Online</span>
          </div>
          <div class="flex justify-between">
            <span class="text-dark-400">ChromaDB</span>
            <span class="text-accent-400">● Online</span>
          </div>
          <div class="flex justify-between">
            <span class="text-dark-400">Ultima analisi</span>
            <span class="text-dark-300">Mai eseguita</span>
          </div>
        </div>
      </div>

      <!-- Actions -->
      <div class="glass-card">
        <h2 class="text-lg font-semibold mb-4 flex items-center gap-2">
          <RefreshCw class="w-5 h-5 text-primary-500" />
          Azioni
        </h2>
        <div class="space-y-3">
          <button class="w-full flex items-center justify-center gap-2 px-4 py-3 bg-primary-600 hover:bg-primary-500 rounded-lg transition-colors">
            <RefreshCw class="w-4 h-4" />
            Forza Analisi
          </button>
          <button class="w-full flex items-center justify-center gap-2 px-4 py-3 bg-dark-700 hover:bg-dark-600 rounded-lg transition-colors">
            <Download class="w-4 h-4" />
            Esporta Markdown
          </button>
          <button class="w-full flex items-center justify-center gap-2 px-4 py-3 bg-red-600/20 hover:bg-red-600/30 text-red-400 rounded-lg transition-colors">
            <Trash2 class="w-4 h-4" />
            Pulisci Database
          </button>
        </div>
      </div>

      <!-- Stats -->
      <div class="glass-card md:col-span-2">
        <h2 class="text-lg font-semibold mb-4 flex items-center gap-2">
          <Database class="w-5 h-5 text-accent-500" />
          Statistiche
        </h2>
        <div class="grid grid-cols-2 md:grid-cols-4 gap-4">
          <div class="text-center p-4 bg-dark-900 rounded-lg">
            <div class="text-3xl font-bold text-primary-400">0</div>
            <div class="text-sm text-dark-400">Feed configurati</div>
          </div>
          <div class="text-center p-4 bg-dark-900 rounded-lg">
            <div class="text-3xl font-bold text-accent-400">0</div>
            <div class="text-sm text-dark-400">News totali</div>
          </div>
          <div class="text-center p-4 bg-dark-900 rounded-lg">
            <div class="text-3xl font-bold text-blue-400">0</div>
            <div class="text-sm text-dark-400">Riassunti generati</div>
          </div>
          <div class="text-center p-4 bg-dark-900 rounded-lg">
            <div class="text-3xl font-bold text-purple-400">0</div>
            <div class="text-sm text-dark-400">Analisi eseguite</div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>
