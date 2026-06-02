FROM alpine:latest
RUN apk add --no-cache curl

# Command ini akan dieksekusi oleh Railway saat cron job berjalan
CMD ["sh", "-c", "curl -X DELETE \"https://koribaliapigateway.up.railway.app/api/internal/cleanup-staging?days=3\" -H \"x-internal-token: ${INTERNAL_CLEANUP_TOKEN}\""]