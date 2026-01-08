<script setup lang="ts">
import { Search } from 'lucide-vue-next'
import { ref } from 'vue'

const searchQuery = ref('')
</script>

<template>
  <div class="min-h-screen p-8">
    <h1 class="text-2xl font-bold mb-6 text-gradient">Ricerca Semantica</h1>
    
    <div class="glass-card mb-6">
      <div class="relative">
        <Search class="absolute left-4 top-1/2 -translate-y-1/2 w-5 h-5 text-dark-500" />
        <input 
          v-model="searchQuery"
          type="text" 
          placeholder="Cerca nelle news con AI..."
          class="w-full bg-dark-900 border border-dark-700 rounded-xl py-3 pl-12 pr-4 text-dark-100 placeholder-dark-500 focus:border-primary-500"
        />
      </div>
    </div>

    <div class="glass-card text-center py-12">
      <Search class="w-12 h-12 text-dark-600 mx-auto mb-4" />
      <p class="text-dark-400">
        La ricerca semantica sarà disponibile dopo l'integrazione con ChromaDB.
      </p>
    </div>
  </div>
</template>
