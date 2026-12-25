# O site é só ficheiros: um nginx pequeno, sem privilégios, serve-os tal como
# estão. As regras (endereços, cache, segurança) estão em servidor/nginx.conf.
FROM nginxinc/nginx-unprivileged:stable-alpine
COPY servidor/nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html 404.html /srv/site/
COPY assets /srv/site/assets
COPY contabilidade /srv/site/contabilidade
COPY contacto /srv/site/contacto
COPY internacional /srv/site/internacional
COPY privacidade /srv/site/privacidade
COPY tecnologia /srv/site/tecnologia
COPY termos /srv/site/termos
# Uma configuração errada para a publicação aqui, e o site anterior continua.
RUN nginx -t
EXPOSE 3000
HEALTHCHECK --interval=15s --timeout=5s --start-period=5s --retries=3 \
  CMD wget -qO- http://127.0.0.1:3000/saude || exit 1
