#!/usr/bin/env bash
set -euo pipefail

# --- Налаштування ---
SITES=(
  "https://google.com"
  "https://facebook.com"
  "https://twitter.com"
)
LOG_FILE="website_status.log"
TIMEOUT=10
UA="curl-monitor/1.0"

# очистити/створити лог із таймштампом заголовка
{
  printf '=== Website availability check: %s ===\n' "$(date -u '+%Y-%m-%d %H:%M:%S UTC')"
} > "$LOG_FILE"

# --- Перевірка кожного сайту ---
for url in "${SITES[@]}"; do
  # виконуємо HTTP GET, слідуємо редіректам (-L), тихо (-s), з таймаутом
  code="$(curl -L -sS -o /dev/null -w '%{http_code}' \
            --max-time "$TIMEOUT" -A "$UA" "$url" || echo "000")"

  if [[ "$code" == "200" ]]; then
    line="<${url}> is UP"
  else
    line="<${url}> is DOWN"
  fi

  echo "$line" | tee -a "$LOG_FILE" >/dev/null
done

echo "Results written to: $LOG_FILE"
