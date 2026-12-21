# Atualizações do Pluma OS

Este é o servidor de atualizações do Pluma OS, hospedado no GitHub.

Quando o Davi quiser mandar uma atualização:
1. Edita `versao.json` com a nova versão e as notas.
2. Coloca os arquivos novos em `arquivos/` e lista os caminhos em `arquivos` no JSON.
   Exemplo: {"origem": "arquivos/pluma-atualizar", "destino": "/usr/local/bin/pluma-atualizar"}
3. Quem tiver o Pluma OS abre "Atualizar o Pluma OS" e recebe.

O atualizador baixa este arquivo:
https://raw.githubusercontent.com/PlumaOs/pluma-os-iso/main/atualizacoes/versao.json
