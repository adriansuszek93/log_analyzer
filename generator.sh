#!/bin/bash

#!/bin/bash

OUTPUT_FILE="logs/app"
true > "$OUTPUT_FILE"

for num in {1..4}; do
# Definicje danych do losowania
LEVELS=("SUCCESS" "SUCCESS" "SUCCESS" "WARNING" "CRITICAL")
IPS=("192.168.1.50" "10.0.0.15" "172.16.254.1" "192.168.1.110" "10.0.0.22")
ENDPOINTS=("/api/v1/auth" "/api/v1/payment" "/api/v1/users/fetch" "/db/query" "/gateway/stream")

# Start od obecnego czasu minus 1000 sekund (by skończyć na "teraz")
CURRENT_EPOCH=$(($(date +%s) - 1000))

echo "Generowanie 1000 linii chronologicznych logów..."

# Blokowe dopisywanie do pliku (znacznie szybsze niż >> w pętli)
for i in {1..1000}
do
    # Formatowanie czasu ISO 8601 (następujące po sobie sekundy)
    TIMESTAMP=$(date -d "@$CURRENT_EPOCH" +"%Y-%m-%dT%H:%M:%S%z")

    # Losowanie komponentów
    LEVEL=${LEVELS[$((RANDOM % ${#LEVELS[@]}))]}
    IP=${IPS[$((RANDOM % ${#IPS[@]}))]}
    ENDPOINT=${ENDPOINTS[$((RANDOM % ${#ENDPOINTS[@]}))]}

    # Dopasowanie komunikatów do poziomów logowania
    case "$LEVEL" in
        "SUCCESS")
            MSG="Request processed successfully from $IP on $ENDPOINT"
            ;;
        "WARNING")
            MSG="Slow response time observed for $IP on $ENDPOINT (took $((RANDOM%2000+1000))ms)"
            ;;
        "CRITICAL")
            MSG="Connection timeout from $IP during handshake with $ENDPOINT"
            ;;
    esac

    # Wyplucie linii do bufora pętli
    echo "[$TIMESTAMP] [$LEVEL] $MSG"

    # Inkrementacja o 1 sekundę (zapewnia idealną chronologię)
    CURRENT_EPOCH=$((CURRENT_EPOCH + 1))
done > "$OUTPUT_FILE$num.log"

echo "Gotowe! Logi zapisano w pliku: $OUTPUT_FILE$num.log"
done