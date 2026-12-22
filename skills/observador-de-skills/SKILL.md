---
name: "observador-de-skills"
description: "Usar quando o usuário corrigir o método, repetir um fluxo, uma falha se repetir, ao fechar tarefa com aprendizado, ou pedir revisão das skills."
---

# Observador de skills

Registra o aprendizado na hora e só muda skill com aprovação.

Adaptado de [task-observer](https://github.com/rebelytics/one-skill-to-rule-them-all), de Eoghan Henn (rebelytics.com), sob [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Mudanças: tradução para português, versão reduzida, formato de registro em uma linha e regra de proposta na segunda ocorrência. Esta adaptação também está sob CC BY 4.0.

## Quando registrar
- Correção do usuário sobre método, formato ou regra.
- Falha, bloqueio ou rota alternativa que funcionou.
- Fluxo manual repetido sem skill.
- Custo real (créditos, tokens) diferente do previsto.

Preferência pontual de uma entrega não entra.

## Como registrar
Uma linha em `skill-observations.md`, na memória ou na pasta do projeto:
`- [aberta] AAAA-MM-DD | skill-alvo ou NOVA | o que aconteceu | evidência | mudança sugerida | ocorrências: N`

- Antes, ler o arquivo. Se já houver linha igual, somar a ocorrência em vez de duplicar.
- Só gravar fato dito pelo usuário ou visto na tarefa. Sem dado sensível, senha ou chave.
- Registrar não é agir: não editar skill neste passo.

## Quando propor mudança
- Correção explícita do usuário ou 2ª ocorrência: propor ao fim da tarefa.
- O resto: acumular até o usuário pedir revisão.
- Regra quebrada pela 2ª vez: propor checagem objetiva (passo obrigatório ou script), não mais um lembrete.

## Revisão
1. Ler as linhas abertas e agrupar por skill.
2. Ler o SKILL.md atual antes de propor.
3. Propor no máximo 3 mudanças por vez, com 1 linha por mudança.
4. Marcar a linha como [proposta]. Só vira [aplicada] ou [recusada] quando o usuário disser.
