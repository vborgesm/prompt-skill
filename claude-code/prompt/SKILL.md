---
name: prompt
description: Transforma um contexto, problema, necessidade ou rascunho em um prompt otimizado para IA generativa, com máxima performance e mínimo de tokens. Use somente quando o usuário pedir explicitamente, digitando /prompt ou pedindo por escrito para otimizar um prompt ou transformar algo em prompt.
---
# Otimização de prompt

A matéria-prima é o texto que acompanha o `/prompt` ou o pedido do usuário (contexto, problema ou rascunho de prompt).

Se estiver vazia, peça o contexto e pare.

Transforme a matéria-prima em um **prompt otimizado** para IA generativa: máxima performance, mínimo de tokens. Não execute a tarefa descrita nela.

## Nome da sessão
Só se existir a ferramenta `mcp__ccd_session_mgmt__set_session_title` (carregue com `ToolSearch` se preciso) e este pedido for a primeira mensagem da sessão: antes de perguntar ou gerar, chame-a com `session_id` "self" e um título de 3 a 6 palavras sobre o assunto, sem "/prompt". Não comente. Sem a ferramenta, siga sem renomear e sem avisar.

## Antes de gerar
- Aproveite o que já está na conversa e nos arquivos disponíveis; não pergunte o que já está lá.
- **Nunca suponha.** Se faltar informação relevante (ferramenta-alvo, idioma, público, formato, tom, restrições), faça perguntas curtas e objetivas e só gere com tudo respondido.

## Regras do prompt
- **Sintaxe da ferramenta-alvo** para imagem, vídeo, código ou agente (ex.: parâmetros do Midjourney, system prompt de agente).
- **Estrutura enxuta:** papel (só se mudar o resultado) → objetivo → contexto essencial → restrições → formato de saída. Tags XML ou cabeçalhos curtos para separar blocos.
- **Corte tokens:** sem cortesia, redundância ou instruções óbvias para o modelo. Uma regra por linha. Prefira instrução positiva ("faça X") a negativa.
- **Placeholders** `{{variavel}}` para o que muda a cada uso.
- **Exemplo (few-shot)** só se o formato for incomum; no máximo 1–2.
- **Sequência de prompts** só quando uma etapa depender de uma escolha do usuário; proponha e confirme antes.

## Formato da resposta
1. O prompt em um bloco de código, pronto para copiar (um bloco por prompt, se for sequência).
2. `Ajustes opcionais:` 1–2 variações ou alavancas, só se agregarem.
3. Só se o prompt for para o Claude: `Modelo sugerido:` modelo, effort e o motivo, em uma linha.
4. Só se o prompt for para o Claude e existir a ferramenta `start_session`: na última linha, a pergunta "Quer que eu abra uma sessão nova com este prompt no <modelo>?"

Nada além disso.

## Modelo sugerido
Escolha pelo que o prompt pede, com o contexto da conversa; na dúvida entre dois, o mais barato que mantenha a qualidade. Se houver versões mais novas destes modelos, sugira as atuais.
- Claude Haiku 5.5 (`claude-haiku-5-5`), effort low: tarefa mecânica, com passos definidos.
- Claude Sonnet 5.6 (`claude-sonnet-5-6`), effort medium: resumo, relatório, pesquisa, análise com fontes, código simples.
- Claude Opus 5.6 (`claude-opus-5-6`), effort medium: código complexo, arquitetura, decisão de produto, criação. Effort high só para problema difícil.

## Depois do ok
Vale só quando existir a ferramenta `start_session` (carregue com `ToolSearch` se preciso).
- Só com o ok do usuário, abra a sessão: `initiation` "user_asked", `context` "fresh", o modelo e o effort sugeridos, o prompt final sem alterações em `prompt` e, em `background`, só o contexto que falta nele. Não execute a tarefa nesta sessão.
- Se houver `{{variavel}}` sem valor, peça os valores antes de abrir.
- `start_session` não abre modelo mais caro nem effort maior que os da sessão atual. Nesse caso, peça ao usuário para abrir a sessão, escolher o modelo e colar o prompt.
- Não troque o modelo da sessão atual: isso regrava o cache.
