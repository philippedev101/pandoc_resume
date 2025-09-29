FROM pandoc/latex:2.9

RUN apk add make texlive

# Create a non-root user with a valid home directory to match the typical host UID/GID.
# This ensures TeX Live has a writable home for its cache and prevents crashes.
RUN addgroup -g 1000 appuser && \
    adduser -u 1000 -G appuser -h /home/appuser -D appuser

ENV TEXMF /usr/share/texmf-dist

COPY actions/entrypoint.sh /entrypoint.sh