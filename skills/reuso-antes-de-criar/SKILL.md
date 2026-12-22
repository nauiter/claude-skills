---
name: "reuso-antes-de-criar"
description: "Usar antes de planejar ou criar página, site, app, componente, layout, automação ou script: procura o que já existe nos repositórios do usuário e pergunta se reaproveita."
---

# Reuso antes de criar

Evita que o agente crie do zero algo pior do que o que você já tem parado em outro repositório. A busca vem antes de qualquer plano.

## Quando usar
- Pedido de página, site, app, componente, layout, automação, script ou template novo.
- Pedido de refazer ou redesenhar algo por inteiro.
- Dispensado em ajuste pequeno no que já existe.

## Passo a passo
1. Resumir o que se procura em 1 linha: tipo, função, estilo.
2. Listar os repositórios que a conexão alcança. Incluir parados, encerrados e arquivados: pouco uso não significa baixa qualidade.
3. Em cada candidato, ler primeiro README, CLAUDE.md, a lista de rotas e as pastas de páginas e componentes. Abrir arquivos inteiros só nos 3 melhores.
4. Buscar por termos em português e inglês. Página de vendas: sales, landing, vendas, checkout, pricing, oferta, hero, faq, depoimentos.
5. Olhar também branches e histórico quando o código pode ter sido removido.
6. Se houver acesso ao computador, olhar a pasta local de projetos.
7. Mostrar até 3 candidatos: repositório, caminho, o que serve, o que falta.
8. Perguntar, com a recomendada primeiro:
   1. Reaproveitar o melhor candidato (recomendada)
   2. Usar só como referência
   3. Criar do zero
9. Só planejar depois da resposta.

## Se algo falhar
- Repositório fora do alcance: dizer qual e perguntar se libera o acesso ou segue sem ele. Nunca tratar como inexistente.
- Nada encontrado: dizer em 1 linha onde procurou e seguir.

## Limites
- A busca é só leitura. Não alterar o repositório de origem.
- Reaproveitar estrutura e código não libera textos, artes, depoimentos ou dados de uma marca ou cliente em outro projeto.
- Template comprado ou de terceiros: conferir a licença antes.
- Nunca copiar chaves, senhas ou arquivos .env.
- Prova social, contagem regressiva e vagas só com dado real.
- Copiar entre versões diferentes do mesmo framework exige adaptar. Avisar antes.

## Personalize
Preencha para acelerar a busca. Trate como ponto de partida e confira ao vivo.

- Stack padrão: <ex.: TypeScript, React, Tailwind>
- Pasta local de projetos: <caminho>

| Preciso de | Repositório e caminho | Cuidado |
|---|---|---|
| Página de vendas | <repositorio> `src/pages/...` | <ex.: não levar depoimentos> |
| Autenticação | <repositorio> `src/...` | <ex.: levar as migrations junto> |
