# Projeto: site Tiago Franco Fotografia

Site novo para substituir francofotografia.com.br (hoje na plataforma paga 46graus). Objetivo: site estático, gratuito, hospedado no GitHub + Cloudflare Pages, mais artístico e editorial.

## Dono
- Tiago Franco, fotógrafo em **Campo Largo, PR** e Região Metropolitana de Curitiba
- Especialidades: lifestyle, família, marcas e pessoas; também autoral e fotografia de rua
- WhatsApp: +55 42 99857-4638 · Instagram: @tiagofrancofotografia · YouTube: canal UCj0sckd_Rj5kaJRYhnX_vyQ
- GitHub: usuário `francophotografy-spec`, repositório `francofotografia` (**público**, com o site). O `gh` deste Mac está logado em outra conta (despemillycamargo-cloud), sem acesso de escrita: envios até agora foram feitos pelo site do GitHub no Chrome do Tiago (perfil "MacBook Air de Tiago").

## Estado atual
- `index.html`: site de uma página (capa com foto sangrada, faixa de 3 verticais, galeria editorial em colunas com legendas, frase-manifesto, Histórias (ensaios em sequência, lista `stories` no script), depoimento, processo em 4 etapas, sobre, contato). Referências visuais: Cassandra Ladru, Julia & Gil, Chelsea Reece, Sascha Kraemer.
- `cliente.html`: Área do cliente (por enquanto só explica o processo e leva ao WhatsApp). Plano: seleção de fotos por pacote + entrega, própria no Cloudflare (R2 + Functions), sem fotos de clientes no repositório público. Fontes Instrument Serif + Manrope; cores papel #f4f3ef, tinta #121110, musgo #3f4a3c.
- As 12 fotos estão em `fotos/` e o index.html usa as cópias locais (nada mais vem da 46graus).
- `.nojekyll` na raiz é obrigatório: sem ele o GitHub Pages esconde as fotos que começam com `_` (`_mg_…`).
- Prévia no ar: https://francophotografy-spec.github.io/francofotografia/
- `baixar-fotos.sh`: baixa as fotos para `fotos/` e troca os links no index.html (sed no formato do macOS).
- Textos (sobre, processo, depoimento da Larissa Fialka) vieram do site atual.
- Legendas da galeria foram escritas olhando as fotos, mas nomes/contexto precisam de confirmação do Tiago. A foto do "Sobre" (dscf6159) é fotografia de rua, não retrato dele: falta uma foto do Tiago. As Histórias têm só 1–2 fotos cada; faltam as sequências dos ensaios.

## Próximos passos
1. Olhar as fotos, corrigir legendas e escolher a melhor foto de capa e a do "Sobre".
2. Produção: Cloudflare Pages conectado ao repo (sem build, saída `/`), domínio francofotografia.com.br e nameservers trocados no Registro.br. Só cancelar a 46graus depois que estiver no ar.
3. Opcional: páginas de galeria completas (Autoral, Ensaios, Rua), trazendo as fotos das páginas /autoral-1/, /ensaios-e-trabalhos/ e /fotografia-de-rua/ do site atual (renderizadas por JS).
