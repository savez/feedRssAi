#!/bin/bash
# ===========================================
# Script di inizializzazione Ollama
# Scarica il modello LLM al primo avvio
# ===========================================

set -e

MODEL="${OLLAMA_MODEL:-phi3:mini}"
OLLAMA_HOST="${OLLAMA_HOST:-http://localhost:11434}"

echo "============================================="
echo "  FeedRSS AI - Ollama Model Initialization"
echo "============================================="
echo ""
echo "Host Ollama: $OLLAMA_HOST"
echo "Modello: $MODEL"
echo ""

# Attendi che Ollama sia pronto
echo "⏳ Attendo che Ollama sia disponibile..."
until curl -s "$OLLAMA_HOST/api/tags" > /dev/null 2>&1; do
    echo "   Ollama non ancora pronto, riprovo in 5 secondi..."
    sleep 5
done
echo "✅ Ollama è pronto!"
echo ""

# Controlla se il modello è già presente
echo "🔍 Verifico se il modello '$MODEL' è già installato..."
if curl -s "$OLLAMA_HOST/api/tags" | grep -q "\"name\":\"$MODEL\""; then
    echo "✅ Modello '$MODEL' già presente, nessun download necessario."
else
    echo "📥 Download del modello '$MODEL' in corso..."
    echo "   (Questo potrebbe richiedere alcuni minuti alla prima esecuzione)"
    echo ""
    
    curl -X POST "$OLLAMA_HOST/api/pull" \
        -H "Content-Type: application/json" \
        -d "{\"name\": \"$MODEL\"}" \
        --no-buffer | while read -r line; do
            status=$(echo "$line" | grep -o '"status":"[^"]*"' | cut -d'"' -f4)
            if [ -n "$status" ]; then
                echo "   $status"
            fi
        done
    
    echo ""
    echo "✅ Modello '$MODEL' scaricato con successo!"
fi

echo ""
echo "============================================="
echo "  Inizializzazione completata!"
echo "============================================="
echo ""
echo "Il modello è pronto per l'uso."
echo "API Ollama disponibile su: $OLLAMA_HOST"
echo ""
