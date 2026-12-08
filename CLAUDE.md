# Projeto: site Tiago Franco Fotografia

Site novo para substituir francofotografia.com.br (hoje na plataforma paga 46graus). Objetivo: site estático, gratuito, hospedado no GitHub + Cloudflare Pages, mais artístico e editorial.

## Dono
- Tiago Franco, fotógrafo em **Campo Largo, PR** e Região Metropolitana de Curitiba
- Especialidades: lifestyle, família, marcas e pessoas; também autoral e fotografia de rua
- WhatsApp: +55 42 99857-4638 · Instagram: @tiagofrancofotografia · YouTube: canal UCj0sckd_Rj5kaJRYhnX_vyQ
- GitHub: usuário `francophotografy-spec`, repositório `francofotografia` (criado, hoje **privado**, só com README)

## Estado atual
- `index.html`: site de uma página (capa com foto sangrada, galeria com lightbox, depoimento, processo em 4 etapas, sobre, contato). Fontes Instrument Serif + Manrope; cores papel #f4f3ef, tinta #121110, musgo #3f4a3c.
- As 12 fotos ainda são carregadas do CDN da 46graus (cdn-sites-images.46graus.com). Elas somem quando o plano for cancelado.
- `baixar-fotos.sh`: baixa as fotos para `fotos/` e troca os links no index.html (sed no formato do macOS).
- Textos (sobre, processo, depoimento da Larissa Fialka) vieram do site atual.
- As legendas da galeria são genéricas: as fotos ainda não foram vistas, então confirme com o Tiago o que cada uma mostra.

## Próximos passos
1. Rodar `bash baixar-fotos.sh` (precisa de internet normal do Mac) e conferir a pasta `fotos/`.
2. Olhar as fotos, corrigir legendas e escolher a melhor foto de capa e a do "Sobre".
3. `git init`, ligar ao remoto `github.com/francophotografy-spec/francofotografia` e dar push na branch main.
4. Prévia: deixar o repo público e ativar GitHub Pages (main, /root) → francophotografy-spec.github.io/francofotografia
5. Produção: Cloudflare Pages conectado ao repo (sem build, saída `/`), domínio francofotografia.com.br e nameservers trocados no Registro.br. Só cancelar a 46graus depois que estiver no ar.
6. Opcional: páginas de galeria completas (Autoral, Ensaios, Rua), trazendo as fotos das páginas /autoral-1/, /ensaios-e-trabalhos/ e /fotografia-de-rua/ do site atual (renderizadas por JS).
