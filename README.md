# Tiago Franco Fotografia — site

Site estático (um único `index.html`), feito para rodar de graça no GitHub + Cloudflare Pages.

## Publicar (uns 15 minutos)

1. **GitHub:** crie um repositório (ex.: `francofotografia`) e envie o `index.html` e esta pasta.
2. **Cloudflare:** em dash.cloudflare.com, vá em *Workers & Pages → Create → Pages → Connect to Git*, escolha o repositório. Não precisa de comando de build; o diretório de saída é `/`.
3. **Domínio:** em *Custom domains*, adicione `francofotografia.com.br`. O Cloudflare mostra os nameservers; troque-os no Registro.br.
4. Só cancele a 46graus **depois** que o site novo estiver no ar.

## Importante: as fotos

Por enquanto as fotos são carregadas do servidor da 46graus. Quando o plano for cancelado, elas param de aparecer.
Antes de cancelar, rode no Terminal do Mac, dentro desta pasta:

```
bash baixar-fotos.sh
```

O script baixa as fotos para a pasta `fotos/` e troca os endereços no `index.html`. Depois é só enviar de novo para o GitHub.

## Trocar ou adicionar fotos

No final do `index.html` há uma lista `photos` com o arquivo e a legenda de cada foto. Coloque o arquivo novo em `fotos/` e adicione uma linha na lista. Ideal: JPEG com 2000 px no lado maior, até ~500 KB.
