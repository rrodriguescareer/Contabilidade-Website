# Endereços públicos

Os links do site usam pastas, sem extensão de ficheiro:

- Início: `/`
- Contabilidade: `/contabilidade/`
- Tecnologia: `/tecnologia/`
- Internacional: `/internacional/`
- Contacto: `/contacto/`
- Privacidade: `/privacidade/`
- Termos e Condições: `/termos/`

Cada pasta contém o respetivo `index.html`, servido automaticamente.

## Onde corre

No servidor próprio (Coolify, projeto **RR Contabilidade**). Um push para `main` publica. O `Dockerfile` leva para a imagem só as páginas e os `assets`; uma página nova precisa da sua linha `COPY`.

As regras estão em `servidor/nginx.conf`:

- o endereço oficial é `www.rr-contabilidade.com`; sem `www`, encaminha para lá;
- os endereços antigos (`contacto.html`, `contacto/index.html`…) encaminham logo para a pasta, com os parâmetros;
- as páginas confirmam-se sempre; os `assets` com `?v=` ficam 30 dias no browser, por isso ao mudar um CSS, script ou imagem é preciso subir o número do `?v=` nas páginas;
- a Content Security Policy lista os serviços de fora (Google Fonts, avisos do portal IRS, Calendly, Formspree). Um serviço novo tem de ser acrescentado lá.

Os `.html` da raiz e `assets/clean-url.js` fazem o mesmo encaminhamento quando o site é aberto noutro alojamento.

Para testar localmente, inicie `python3 -m http.server 8000` na raiz do repositório e abra as rotas acima. Abrir os HTML diretamente por `file://` não reproduz o funcionamento do alojamento.
