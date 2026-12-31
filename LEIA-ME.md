# Skill /prompt para o Claude

Você conta o que precisa, do seu jeito, e ela devolve um **prompt pronto para copiar**, curto e bem montado. Ela não executa a tarefa: só escreve o prompt. Se faltar informação, pergunta antes.

## Qual parte eu instalo?

| Onde você usa o Claude | O que instalar |
|---|---|
| Chat, no site claude.ai ou no app do Claude | [Chat](#chat-claudeai-e-app) |
| Claude Code (terminal ou aba "Code" do app) | [Claude Code](#claude-code) |

Antes de tudo, **extraia o zip** `prompt-skill.zip`:
- **Mac:** dê dois cliques nele.
- **Windows:** botão direito no zip > **Extrair Tudo**. Não rode nada de dentro do zip sem extrair.

## Chat (claude.ai e app)

Vale para Mac e Windows. O arquivo é `chat/prompt.zip`. **Não extraia esse**: envie o zip como está.

> No Mac, o Safari às vezes descompacta zips sozinho. O `prompt.zip` de dentro da pasta `chat` não é afetado ao extrair o zip principal.

**1. Ligue a execução de código** (as skills dependem dela):
**Settings (Configurações) > Capabilities (Recursos) > Code execution and file creation** (em algumas contas: "Create and edit files").
Em contas Team ou Enterprise, quem libera é o administrador, em **Organization settings > Plugins & skills**.

**2. Envie a skill.** No site [claude.ai](https://claude.ai) ou no app do Claude:
- Clique em **Plugins** na barra lateral (ou abra [claude.ai/plugins](https://claude.ai/plugins)) > **Add** > **Upload plugin**.
- Se no seu menu aparecer **Customize** em vez de Plugins: **Customize > Skills** > botão **+** > **+ Create skill** > **Upload a skill**.
- Escolha o arquivo `chat/prompt.zip`.

**3. Confira** se a chave ao lado da skill `prompt` está ligada.

Os nomes dos menus podem aparecer traduzidos. A skill fica na sua conta: enviada no site, vale também no app, e vice-versa.

**Como testar:** numa conversa nova, escreva:

```
/prompt quero um e-mail pedindo reembolso de um voo cancelado
```

O esperado é ela fazer perguntas curtas ou devolver o prompt num bloco para copiar. Se o `/prompt` não for reconhecido, escreva "use a skill prompt para: ...".

**Como desinstalar:** abra a lista de skills ([claude.ai/customize/skills](https://claude.ai/customize/skills) ou a área de Plugins), abra a `prompt`, desligue a chave, clique em **...** > **Delete** e confirme.

## Claude Code

### Mac

1. Abra a pasta `claude-code`.
2. Dê dois cliques em `instalar-mac.command`.
3. Se o Mac bloquear, veja [Se o instalador for bloqueado](#se-o-instalador-for-bloqueado).
4. Quando aparecer "Skill /prompt instalada", feche a janela.

### Windows

1. Abra a pasta `claude-code` (já extraída).
2. Dê dois cliques em `instalar-windows.bat`.
3. Se o Windows bloquear, veja [Se o instalador for bloqueado](#se-o-instalador-for-bloqueado).
4. Quando aparecer "Skill /prompt instalada", pressione uma tecla.

Se você usa o Claude Code **dentro do WSL**, o instalador `.bat` não serve: faça a instalação manual dentro do WSL, como no Mac.

O instalador não pede senha de administrador nem usa internet. Se você já tinha uma skill chamada `prompt`, a antiga é guardada em `.claude/skills-backup` antes da troca.

### Instalação manual (Mac ou Windows)

Copie a pasta `claude-code/prompt` (a pasta inteira) para dentro da pasta de skills. Se já existir uma `prompt` lá, mova-a antes para outro lugar.

- **Mac:** no Finder, menu **Ir > Ir para Pasta** (Shift+Command+G), digite `~/.claude` e confirme. Crie a pasta `skills` se não existir.
- **Windows:** no Explorador de Arquivos, clique na barra de endereço, digite `%USERPROFILE%\.claude` e Enter. Crie a pasta `skills` se não existir.

Se a pasta `.claude` não existir, abra o Claude Code uma vez para ele criá-la.

O resultado tem que ser: `.claude/skills/prompt/SKILL.md`.

### Como testar

Abra uma **sessão nova** e digite:

```
/prompt quero um script que renomeie minhas fotos pela data
```

O esperado é ela fazer perguntas curtas ou devolver o prompt num bloco para copiar. Em algumas versões do app ela também dá nome à sessão e oferece abrir outra com o prompt.

### Como desinstalar

Apague a pasta `prompt` de dentro de `.claude/skills` (caminhos na instalação manual). Para voltar à skill antiga, se havia uma, mova a pasta de `.claude/skills-backup` para `.claude/skills` e renomeie para `prompt`.

### Se você instalou também no chat

O Claude Code pode sincronizar sozinho as skills da sua conta claude.ai, e você pode ver a `prompt` duas vezes em `/skills`. Nesse caso, basta uma das instalações.

## Se o instalador for bloqueado

Isso acontece com qualquer script baixado da internet que não é assinado. Só libere se você recebeu o arquivo de alguém em quem confia. Os instaladores são texto: você pode abri-los e ler antes.

### Mac (Gatekeeper)

1. Dê dois cliques no `instalar-mac.command` e, no aviso, clique em **OK** ou **Concluído** (não em "Mover para o Lixo").
2. Abra **Ajustes do Sistema > Privacidade e Segurança**.
3. Role até a seção **Segurança** e clique em **Abrir Mesmo Assim** ao lado do nome do arquivo.
4. Confirme. (O Mac pode pedir sua senha nesse passo.)

Em macOS 14 ou anterior: clique no arquivo segurando **Control** > **Abrir** > **Abrir**.

Alternativa sem mexer em ajustes: abra o **Terminal**, digite `bash ` (com um espaço no final), arraste o `instalar-mac.command` para a janela e pressione Enter.

### Windows (SmartScreen)

- Na tela azul "O Windows protegeu o computador", clique em **Mais informações** > **Executar assim mesmo**.
- Ou, antes de extrair: botão direito no `prompt-skill.zip` > **Propriedades** > marque **Desbloquear** > **OK**, e extraia de novo.
- Se o computador for de empresa ou o bloqueio persistir, use a instalação manual.
