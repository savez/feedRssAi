<script setup lang="ts">
import { Rss, Sparkles, Search, Settings } from 'lucide-vue-next'
</script>

<template>
  <div class="min-h-screen">
    <!-- Header -->
    <header class="glass border-b border-dark-700/50 sticky top-0 z-50">
      <div class="container mx-auto px-4 py-4">
        <div class="flex items-center justify-between">
          <div class="flex items-center gap-3">
            <div class="w-10 h-10 rounded-xl bg-gradient-to-br from-primary-500 to-accent-500 flex items-center justify-center">
              <Rss class="w-5 h-5 text-white" />
            </div>
            <h1 class="text-xl font-bold text-gradient">FeedRSS AI</h1>
          </div>
          
          <nav class="flex items-center gap-2">
            <router-link 
              to="/" 
              class="px-4 py-2 rounded-lg hover:bg-dark-800 text-dark-300 hover:text-white flex items-center gap-2"
              active-class="bg-dark-800 text-white"
            >
              <Sparkles class="w-4 h-4" />
              <span class="hidden sm:inline">Dashboard</span>
            </router-link>
            <router-link 
              to="/feeds" 
              class="px-4 py-2 rounded-lg hover:bg-dark-800 text-dark-300 hover:text-white flex items-center gap-2"
              active-class="bg-dark-800 text-white"
            >
              <Rss class="w-4 h-4" />
              <span class="hidden sm:inline">Feed</span>
            </router-link>
            <router-link 
              to="/search" 
              class="px-4 py-2 rounded-lg hover:bg-dark-800 text-dark-300 hover:text-white flex items-center gap-2"
              active-class="bg-dark-800 text-white"
            >
              <Search class="w-4 h-4" />
              <span class="hidden sm:inline">Ricerca</span>
            </router-link>
            <router-link 
              to="/admin" 
              class="px-4 py-2 rounded-lg hover:bg-dark-800 text-dark-300 hover:text-white flex items-center gap-2"
              active-class="bg-dark-800 text-white"
            >
              <Settings class="w-4 h-4" />
              <span class="hidden sm:inline">Admin</span>
            </router-link>
          </nav>
        </div>
      </div>
    </header>

    <!-- Main Content -->
    <main class="container mx-auto px-4 py-8">
      <!-- Banner analisi in corso (placeholder) -->
      <div class="mb-6 p-4 rounded-xl bg-primary-500/10 border border-primary-500/30 flex items-center gap-3">
        <div class="w-2 h-2 rounded-full bg-primary-500 animate-pulse"></div>
        <span class="text-primary-300">Analisi in corso... Questo è un placeholder.</span>
      </div>

      <!-- TLDR Section -->
      <section class="mb-8">
        <h2 class="text-2xl font-bold mb-4 text-gradient">📰 TLDR del Giorno</h2>
        <div class="glass-card">
          <p class="text-dark-300 text-lg leading-relaxed">
            Questo è un placeholder per il mega riassunto giornaliero delle top 5 news.
            Il sistema è in fase di configurazione...
          </p>
        </div>
      </section>

      <!-- Top 5 News -->
      <section class="mb-8">
        <h2 class="text-xl font-semibold mb-4 text-dark-200">🔥 Top 5 News</h2>
        <div class="grid gap-4 md:grid-cols-2 lg:grid-cols-3">
          <div v-for="i in 5" :key="i" class="glass-card hover:border-primary-500/50 cursor-pointer">
            <div class="flex items-start justify-between mb-3">
              <span class="px-2 py-1 text-xs rounded-full bg-primary-500/20 text-primary-300">
                Categoria
              </span>
              <span class="text-xs text-dark-500">{{ i }}h fa</span>
            </div>
            <h3 class="font-semibold text-dark-100 mb-2">
              Placeholder News Title {{ i }}
            </h3>
            <p class="text-sm text-dark-400 line-clamp-3">
              Lorem ipsum dolor sit amet, consectetur adipiscing elit. 
              Sed do eiusmod tempor incididunt ut labore...
            </p>
            <div class="mt-4 pt-4 border-t border-dark-700/50">
              <span class="text-xs text-dark-500">Fonte: example.com</span>
            </div>
          </div>
        </div>
      </section>

      <!-- All News -->
      <section>
        <h2 class="text-xl font-semibold mb-4 text-dark-200">📋 Tutte le News</h2>
        <div class="glass-card text-center py-12">
          <p class="text-dark-400">
            Le news appariranno qui dopo la prima analisi.
          </p>
        </div>
      </section>
    </main>

    <!-- Footer -->
    <footer class="border-t border-dark-800 py-6 mt-12">
      <div class="container mx-auto px-4 text-center text-dark-500 text-sm">
        FeedRSS AI - Aggregatore news con riassunti AI
      </div>
    </footer>
  </div>
</template>
