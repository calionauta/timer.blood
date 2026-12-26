# timer.blood — guia do usuário

O Timer Blood é um app de treino para **Android** com dois tipos de prática: **respiração**
(timer guiado por fases) e **força** (séries por tempo ou por repetições, sem registrar pesos).
O app abre em **inglês** por padrão; troque para **Português (Brasil)** em **Ajustes → Idioma**.

Os programas ficam salvos no aparelho. O app avisa por som e por tela cada fase, série,
descanso e conclusão.

---

## 1. Tela inicial

- **Seções**: cada (**Respiração** e **Força**) tem o botão **Nova respiração** /
  **Novo treino** e cartões de programas com:
  - **Iniciar** — começa a sessão;
  - lápis (**Editar**) — abre o editor;
  - **Mais ações** (⋯) — **Editar**, **Duplicar** ou **Excluir** (com confirmação
    **Excluir programa?**).
- **Ajustes** no canto superior direito abre as preferências.
- **Retomar treino?** aparece no topo quando há uma sessão interrompida guardada, com o nome do
  programa, **Retomar** e **Descartar**. Retomar volta ao ponto salvo; Descartar apaga o convite.

## 2. Criar um programa de respiração

**Nova respiração** abre **Programa de respiração** (o botão **Salvar** fica no topo;
**Voltar** pergunta **Descartar alterações?** se houver mudanças, com **Descartar** ou
**Continuar editando**).

- **Nome** — nome do programa (padrão “Respiração”).
- **Fases** — **Inspire**, **Segure**, **Expire**, **Segure vazio**, ajustadas com − / +
  em passos de 0,5 s. Inspire e Expire precisam de ao menos 0,5 s; Segure e Segure vazio podem
  ficar em 0 s (fase pulada).
- **Duração por** — **Voltas** (1 a 999) ou **Duração total** (15 s a 60 min, em passos de
  15 s). No modo duração total o app calcula as voltas mais próximas do alvo e mostra as voltas
  calculadas e a duração efetiva; a duração total considera as voltas (o preparo é à parte).
- **Preparo (s)** — contagem antes da primeira fase, 0 a 60 s; um programa novo usa o valor de
  **Ajustes → Preparo (s)**.
- **Variação** — liga a variação natural dos tempos entre voltas; os botões de fase escolhem
  quais fases variam e **Amplitude** (0 a 50%, em passos de 5%) define o quanto.
- A prévia mostra o total da primeira volta, as voltas e o total efetivo quando o modo é duração
  total; problemas de validação aparecem junto ao controle correspondente e desabilitam **Salvar**.

Durante a sessão: o orbe cresce/diminui conforme a fase dentro de um anel externo que indica o
tempo decorrido (preenchido) e o restante (trilho); com **Reduzir movimento** o orbe fica
estático e o anel continua marcando o progresso. Também aparecem o tempo restante, o nome da
fase, **Em seguida**, a volta atual, **Voltas feitas** e **Voltas restantes**. Controles:
**Pausar** / **Retomar**, **Pular** e **Encerrar** (pede confirmação). No fim, **Resumo** mostra
tempo total e voltas, com **Concluir** para voltar à tela inicial.

## 3. Criar um programa de força

**Novo treino** abre **Programa de força** (mesmo **Salvar** / **Voltar** do editor de respiração).

- **Nome (opcional)** — se vazio, o cartão mostra “Força”.
- **Itens** — use **Adicionar item**; cada item tem:
  - **Nome (opcional)**;
  - **Séries** (1 a 99);
  - **Tipo de série** — **Tempo** (duração 1 s a 3600 s) ou **Repetições** (1 a 999);
  - em **Repetições**, **Ritmo automático**: desligado conclui ao tocar; ligado usa
    **Segundos por repetição** (0,5 s a 60 s);
  - **Descanso entre séries** (aparece quando há mais de uma série) e, opcionalmente,
    **Descanso após o item** (apenas entre itens, com duração própria);
  - **Subir** / **Descer** reordenam, **Remover** apaga o item e mostra **Desfazer**;
  - os botões − / + ficam desabilitados nos limites; **Salvar** fica desabilitado enquanto houver
    erro de validação, e o erro aparece junto ao cartão correspondente.
- **Duração estimada** aparece no topo; se houver repetições manuais, o aviso indica que elas
  não entram na estimativa cronometrada.

Durante a sessão: contagem **Prepare-se**, depois o item atual com fase (**Tempo**, **Descanso**
ou repetições), número de série, tempo/contagem e próximos passos. No centro há um elemento de
esforço animado (halteres pulsando; estático com **Reduzir movimento**) cercado por um anel que
marca o tempo decorrido/restante da fase ou o progresso das repetições cadenciadas. Em **Repetições**
manuais o alvo aparece como “3 Repetições” e o botão **Concluir série** encerra a série inteira
(uma vez, após fazer as repetições); com ritmo automático o contador avança sozinho. Controles: **Pular** (série/descanso), **+15 s** e **Pular descanso** durante o
descanso, **Pausar** / **Retomar**, **Encerrar** (confirmação). O **Resumo** final mostra tempo
total, séries, repetições e puladas.

## 4. Ajustes

- **Idioma** — English ou Português (Brasil); aplica na hora.
- **Som** — chaves independentes para **Fases da respiração**, **Fim de série**, **Fim de
  descanso**, **Contagem**, **Conclusão** e **Som ambiente**; **Volume** em passos de 10
  (0 desliga tudo). O som ambiente toca só na sessão de respiração e quando ligado e com volume.
- **Comportamento** — **Reduzir movimento** (orbe e halteres ficam estáticos, mantendo os anéis), **Preparo (s)** (padrão
  para novos programas), **Manter tela ligada** (mantém a tela ativa durante a sessão) e
  **Perguntar ao retomar** (oferece retomar sessão interrompida ao reabrir o app).

## 5. Sons, ciclo de vida e acessibilidade

- Cues são sintetizados no aparelho e não bloqueiam a sessão se falharem.
- Ao sair do app durante uma sessão ativa, ela é pausada e guardada como instantâneo; ao voltar
  pelo card **Retomar treino?**, continua do ponto salvo. Sessões encerradas ou concluídas não
  oferecem retomada.
- Botões e chaves têm rótulos falados; os elementos centrais são decorativos e as informações
  também aparecem em texto (fase, tempo, volta atual, voltas feitas/restantes ou série), com
  fontes alinhadas para os números não tremerem.
- O botão voltar do sistema fecha planilhas primeiro, depois volta uma tela; na tela inicial sai
  do app. Gesto de voltar da borda também volta telas.
