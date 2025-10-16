FROM pandoc/latex:2.9

RUN apk add --no-cache make

# This is the only required change: install the ConTeXt toolchain.
RUN tlmgr update --self && tlmgr install scheme-context

COPY actions/entrypoint.sh /entrypoint.sh
