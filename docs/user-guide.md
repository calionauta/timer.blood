# timer.blood — guia do usuário

O Timer Blood é um app de treino para **Android** com dois tipos de prática: **respiração**
(timer guiado por fases) e **força** (séries por tempo ou por repetições, sem registrar pesos).
O app abre em **inglês** por padrão; troque para **Português (Brasil)** em **Ajustes → Geral → Idioma**.

Os programas ficam salvos no aparelho. O app avisa por som e por tela cada fase, série,
descanso e conclusão.

---

## 1. Tela inicial

- **Abas Respiração / Força**: cada aba agrupa somente o que pertence àquele tipo — o botão
  **Nova respiração** / **Novo treino**, os cartões de programas, o aviso de retomada e o
  **Histórico**.
- Cartões de programas com **Iniciar** seguido do nome do programa (começa a sessão), lápis
  (**Editar**) e **Mais ações** (⋯ — **Editar**, **Duplicar** ou **Excluir**, com confirmação
  **Excluir programa?**).
- **Ajustes** no canto superior direito abre as preferências.
- **Retomar treino?** aparece no topo da aba correspondente quando há uma sessão interrompida
  guardada, com o nome do programa, **Retomar** e **Descartar**. Retomar volta ao ponto salvo;
  Descartar apaga o convite.
- **Abas Programas / Histórico / Ritmo** dentro de cada tipo. O **Histórico** lista todos os
  treinos salvos daquela aba, do mais recente para o mais antigo: nome do
  programa, **Concluído** ou **Incompleto**, data/hora (Hoje, Ontem ou data), duração amigável e
  totais úteis — voltas feitas de total na respiração; exercícios, séries, repetições e puladas
  na força simples, e repetições feitas de total na força por fases. Cada registro tem **Remover registro** com confirmação; **Limpar histórico** apaga
  somente os registros daquele tipo, também com confirmação. Ao encerrar uma sessão ativa, a
  confirmação pergunta se ela deve ser salva como sessão incompleta (padrão: sim); desligar a chave
  descarta a sessão sem gravar nada no histórico. Em **Ajustes → Geral**, a chave **Sessões
  incompletas contam na sequência** (padrão: ligada) decide se esses registros incompletos valem
  como sessões parciais feitas para a sequência da rotina.
- **Ritmo** planeja a rotina daquele tipo (respiração e força têm rotinas e calendários
  independentes). **Definir rotina** abre o editor: ligue os dias da semana e adicione quantos
  horários quiser em cada dia (toque num horário para alterar, no ícone de lixeira para remover,
  ou em **Adicionar horário**; **Salvar** guarda, **Voltar** pergunta antes de descartar).
  O editor mostra o total de **sessões por semana**; horários repetidos no mesmo dia são
  ignorados; sem dias ligados, a rotina fica desligada. Mudar dias ou quantidades de horários
  inicia uma base nova de acompanhamento (sem cobrar o passado com a rotina nova); mudar apenas o
  horário mantém o progresso. Mudanças de rotina/experimento encerram qualquer teste em andamento.
- No calendário do Ritmo, alterne **Semana** / **Mês** com setas para navegar; ao sair do
  período atual aparece **Hoje** para voltar. **✓** completo, **~** desvio, **○** planejado e
  **·** livre; tocar num dia abre os detalhes (feito/planejado; em dia livre mostra também
  sessões extras feitas).
  Um dia esperado ainda em andamento não conta como desvio. Um desvio isolado é tolerado e a
  sequência continua; dois dias esperados incompletos seguidos abrem um **Novo começo** sem
  linguagem de falha (o próximo dia completo retoma a sequência). Sessões **Concluídas** sempre
  contam; sessões **Incompletas** salvas no histórico também contam, por padrão, e podem ser
  excluídas desse cálculo desligando a chave em **Ajustes → Geral**.
- Depois de dois recomeços, aparece uma sugestão opcional e dispensável de rotina mais leve, com
  `≈ N desvios em 2 semanas` (visível quando a rotina realmente pode ficar mais leve, com pelo
  menos dois dias ou dois horários num dia): **Testar por 2 semanas** aplica uma versão com uma
  sessão a menos (remove um horário do dia mais cheio ou o último dia) e começa o acompanhamento
  naquele dia; durante o teste aparece um aviso com **Editar rotina** e, ao terminar, **Manter**
  (mantém o acompanhamento do teste) ou **Voltar ao anterior** (restaura a rotina e recomeça o
  acompanhamento hoje). **Agora não** dispensa a sugestão. O cartão de rotina em
  **Ajustes → Respiração/Força** mostra a rotina atual e leva ao mesmo editor.

## 2. Criar um programa de respiração

**Nova respiração** abre uma página rolável com **Do zero** e oito **Modelos** de métodos
conhecidos, na ordem: **Buteyko**, **Respiração 4-7-8**, **Respiração quadrada**, **Suspiro
fisiológico**, **Expiração prolongada**, **Respiração coerente**, **Respiração alternada** e
**Método Wim Hof**. Cada modelo é apresentado pelo nome do método, seguido de pills de finalidade reaproveitáveis
(Relaxar, Dormir, Focar, Energizar, Controle da respiração) e de uma instrução traduzida de como
fazer, sem rótulo. A seção **Modelos** tem título próprio na hierarquia da página. Escolher **Do zero** abre
um **Programa de respiração** vazio; escolher um modelo copia os valores dele com nome do método
editável e id novo ao salvar, e cancelar nunca adiciona nada à biblioteca. O botão **Salvar** fica
no topo; **Voltar** pergunta **Descartar alterações?** se houver mudanças, com **Descartar** ou
**Continuar editando**.

- **Nome (opcional)** — se vazio, o cartão e o cabeçalho usam “Respiração”.
- **Fases** — **Inspire**, **Segure**, **Expire**, **Segure vazio**, em campos numéricos
  alinhados com − / + em passos de 0,5 s; também dá para digitar o valor direto. Inspire e Expire precisam de ao menos 0,5 s; Segure e Segure vazio podem
  ficar em 0 s (fase pulada). Cada pausa (**Segure** e **Segure vazio**) pode ser **Com tempo**
  ou **Até tocar**; em **Até tocar** a fase conta o tempo para cima, fica indeterminada nos anéis,
  ignora variação/progressão e exige **Voltas** no lugar de duração total.
- **Duração por** — **Voltas** (1 a 999) ou **Duração total** (15 s a 60 min, em passos de
  15 s). No modo duração total o app calcula as voltas mais próximas do alvo e mostra as voltas
  calculadas e a duração efetiva; a duração total considera as voltas (o preparo é à parte).
- **Preparo (s)** — contagem antes da primeira fase, 0 a 60 s; um programa novo usa o valor de
  **Ajustes → Geral → Preparo (s)**.
- **Variação** — fica no editor de cada programa de respiração (não em Ajustes): liga a variação
  natural dos tempos entre voltas; os botões de fase escolhem quais fases variam e **Amplitude**
  (0 a 50%, em passos de 5%) define o quanto. A primeira volta fica fixa; a variação aleatória
  começa na segunda volta e é calculada sobre a base progressiva daquela volta. Em
  **Ajustes → Respiração** há uma dica apontando para cá.
- **Progressão por fase** — logo abaixo de Variação, com uma regra independente para **Inspire**,
  **Segure**, **Expire** e **Segure vazio**. Toque na fase para expandir: ligue **Progressão desta
  fase** e escolha **Porcentagem** (aumentar ou diminuir um passo de 1–100% a cada N voltas ou a
  cada N segundos de tempo ativo planejado) ou **Início → fim** (a fase começa em X s e termina em
  Y s, distribuída nas voltas do programa; o campo de duração da fase acompanha o valor inicial).
  A prévia mostra a primeira, a volta do meio e a última; cada linha recolhida resume a regra e
  indica `±10%` quando a fase também varia aleatoriamente. Em **Duração total**, o alvo em
  segundos continua calculando as voltas pela base, então a duração efetiva pode diferir do alvo
  quando há progressão; as duas durações aparecem na prévia.
- **Modelos** — disponíveis em **Nova respiração → Modelos**, sem entrar automaticamente na
  biblioteca. Todos usam preparo de 3 s e ficam sem variação/progressão, exceto Buteyko:
  - **Buteyko** — Inspire 3 s, Segure 1 s, Expire 7 s, Segure vazio 8 s, 20 voltas (≈ 7 min,
    6 min 50 s de respiração mais 3 s de preparo), variação aleatória ±10% em todas as fases e
    progressão de Segure vazio de 8 s até 11 s. **Pills:** Relaxar · Controle da
    respiração.
  - **Respiração 4-7-8** — Inspire 4 s, Segure 7 s, Expire 8 s, 5 min no total. **Pills:**
    Relaxar · Dormir.
  - **Respiração quadrada** — Inspire 4 s, Segure 4 s, Expire 4 s, Segure vazio 4 s, 5 min.
    **Pills:** Relaxar · Focar.
  - **Suspiro fisiológico** — Inspire 4 s (com um segundo suspiro curto), Expire 8 s, 5 min.
    **Pills:** Relaxar.
  - **Expiração prolongada** — Inspire 4 s, Expire 6 s, 5 min. **Pills:** Relaxar · Focar.
  - **Respiração coerente** — Inspire 5 s, Expire 5 s (~6 respirações/min), 5 min. **Pills:**
    Relaxar.
  - **Respiração alternada** — Inspire 5 s por uma narina, Expire 5 s pela outra alternando, 5 min.
    **Pills:** Focar.
  - **Método Wim Hof** — protocolo próprio: 30 respirações de 2 s inspire / 2 s expire, retenção
    com segure vazio **Até tocar** e uma respiração de recuperação (inspire, segure 15 s, solte),
    repetido por 4 ciclos. O editor compacto ajusta respirações, ritmo, ciclos, pausa da
    recuperação e preparo; sente-se ou deite-se, nunca pratique na água ou perto dela, nem
    dirigindo, e pare se sentir tontura. **Pills:** Energizar.
  Ao salvar, qualquer modelo vira um programa normal: pode ser editado, duplicado ou excluído; se
  excluir, não volta ao reabrir o app. As pills de finalidade são rótulos
  reutilizados entre modelos, não promessas clínicas.
- A prévia mostra o total da primeira volta, as voltas e o total efetivo quando o modo é duração
  total; com **Até tocar**, o total finito aparece como total das fases com tempo (pausas abertas
  não contam). Problemas de validação aparecem junto à fase/controle correspondente e desabilitam
  **Salvar**.

Durante a sessão, respiração e força usam o mesmo modelo de tela: um cartão com título e subtítulo
no topo, dois anéis concêntricos no mesmo componente, posição e tamanho responsivo (até 240 pt), o
tempo/fase/próximo passo logo abaixo e os controles na mesma área inferior alinhada, com margem de
segurança da barra do sistema. Na respiração, o orbe cresce/diminui conforme a fase dentro dos
anéis — o interno marca a fase atual e o externo, maior e colado a ele, marca o tempo total da
sessão (preparo mais as voltas com a progressão e a variação aplicadas). Na contagem **Prepare-se**, o orbe começa
cheio e se esvazia até o início da sessão; depois, enche em **Inspire** e se contrai até sumir ao final de
**Expire** e permanece vazio em **Segure vazio**; com **Reduzir movimento** ele fica oculto nessa
fase, estático nas outras, e os anéis continuam marcando o progresso. Também aparecem o tempo
restante, o nome da fase, **Em seguida**, a volta atual, **Voltas feitas** e **Voltas restantes**.
Controles inferiores: **Pausar** / **Retomar**, **Pular** e **Encerrar** (pede confirmação; nele é
possível salvar a sessão como incompleta, padrão sim, ou descartar sem gravar histórico). No fim,
**Resumo** fica ancorado no topo: título e situação, tempo total em destaque, voltas em linha e
**Concluir** abaixo das estatísticas (a tela rola em aparelhos compactos ou texto grande). Durante cada
fase toca a textura escolhida para ela (cada fase tem som e tom próprios; 10 texturas realistas,
Tom contínuo e 10 sons ambientes), trocada sem pausa ao mudar de fase e interrompida ao pausar,
encerrar ou desligar **Som das fases da respiração**. Em fases **Até tocar** o tempo conta para
cima, pausa congela e o botão **Preciso respirar** / **Soltar o ar** (ou **Pular**) encerra a fase;
no método Wim Hof o player mostra retenção e recuperação e o histórico conta **ciclos**.

## 3. Criar um programa de força

**Novo treino** abre uma folha com **Simples** (editor de **Programa de força** de itens) ou
**Por fases** (editor compartilhado do programa de força por fases).

- **Nome (opcional)** — se vazio, o cartão mostra “Força”. O mesmo vale para o nome de cada
  item.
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

Em **Por fases**, o programa usa os mesmos blocos da respiração com rótulos de força: **Descendo**,
**Pausa em baixo**, **Subindo** e **Pausa em cima**; o cartão **Ordem dos blocos** permite trocar
**Descer / Pausa em baixo** e **Subir / Pausa em cima** de posição preservando duração, variação e
progressão de cada bloco. O plano inicial tem 3 s descendo, 1 s de pausa embaixo, 2 s subindo, 1 s
de pausa em cima e 10 repetições (usando o preparo de **Ajustes → Geral**). Os controles de
variação, progressão, prévia e repetições são os mesmos do editor de respiração; ao salvar, o
programa aparece com o resumo de repetições e ordem dos blocos. Programas por fases não aparecem
no seletor de super sets.

Durante a sessão por fases, os rótulos seguem a ordem escolhida: com **Descer / Pausa em baixo**
primeiro, **Descendo**, **Pausa em baixo**, **Subindo** e **Pausa em cima**; com **Subir / Pausa em
cima** primeiro, **Subindo**, **Pausa em cima**, **Descendo** e **Pausa em baixo**. O jogador mostra a repetição atual, **Repetições feitas**
e **Repetições restantes**, prévia do próximo bloco, **Pausar** / **Retomar**, **Pular**,
**Encerrar** (com opção de salvar como incompleta) e **Resumo** com as repetições feitas de total.
O histórico grava na aba **Força** como força por fases, com as repetições feitas de total. Os sons
e sinos das fases seguem as chaves próprias em **Ajustes → Força** (independentes da respiração e
da ordem), e a retomada restaura a ordem dos blocos, a fase e a repetição em andamento.

Durante a sessão: contagem **Prepare-se**, depois o item atual com fase (**Tempo**, **Descanso**
ou **Repetições**), número de série, tempo/contagem e próximos passos. Nos últimos 3 s antes de uma
troca, um aviso visual destaca o próximo passo na mesma linha de próximo passo e o som de contagem
dispara **3, 2, 1** (ligado por **Ajustes → Força → Avisar 3 s antes da troca**). A tela reaproveita
o mesmo cartão e posição da respiração: dois anéis concêntricos no mesmo componente e tamanho
responsivo (até 240 pt), sem orbe dentro; o interno marca a fase/série atual (tempo ou progresso das
repetições) e o externo, maior e colado a ele, marca o tempo total da sessão. O tempo restante ou a
contagem de repetições, a fase e o próximo passo ficam no mesmo bloco abaixo do anel usado pela
respiração. Em **Repetições** manuais, a fase mostra **Repetições** e o alvo é destacado acima do
botão **Concluir série**, que encerra a série inteira (uma vez, após fazer as repetições); com
ritmo automático o contador avança sozinho. Controles na mesma área inferior: **Pular**
(série/descanso), **+15 s** e **Pular descanso** durante o descanso, **Pausar** / **Retomar**,
**Encerrar** (confirmação com opção de salvar como sessão incompleta), sem precisar rolar. O
**Resumo** final segue o mesmo modelo da respiração, ancorado no topo: tempo total em destaque,
séries, repetições (e puladas quando houver) e **Concluir**. Em **Ajustes → Força** dá para ligar um **metrônomo** separado para a fase de
treino/exercício e para o descanso: quando ligado, toca um clique suave a cada segundo, com a
contagem reiniciada ao entrar em cada etapa.


## 4. Super sets (combinar programas)

Em cada aba, **Novo super set** combina programas já salvos daquele tipo (respiração ou força):

- **Nome (opcional)** — se vazio, usa “Super set”.
- **Blocos** — escolha um programa salvo para cada bloco, **Repetições** (1 a 99, campo numérico
  com − / +), **Descanso após bloco** (chave + duração em passos de 5 s; aplicado após cada repetição, exceto na última
  cópia do super set), e use **Adicionar bloco**, **Subir/Descer**, **Duplicar** ou **Remover**
  (com **Desfazer**). A **Duração estimada** atualiza conforme os blocos mudam; se algum bloco
  tiver pausa aberta, aparece como total com tempo (pausas abertas não contam).
- O cartão do super set fica numa seção **Super sets** da aba; **Iniciar** executa cada bloco na
  ordem, repetindo o programa e inserindo os descansos, com os mesmos controles, pausa, resumo e
  retomada de uma sessão comum. O histórico mostra o nome do super set e os totais agregados
  (voltas de respiração, ou exercícios/séries/repetições de força).
- Um programa que ainda é usado por um super set não pode ser excluído; a tela avisa para remover
  ou editar o super set antes.

## 5. Ajustes

Os ajustes ficam separados em três grupos: **Geral** (comum aos dois treinos), **Respiração** e
**Força**. As abas Respiração e Força mostram **Rotina** antes de **Som**.

- **Geral** — **Idioma** (English ou Português (Brasil), aplica na hora), **Volume** (campo
  numérico 0–100; os botões − / + andam de 10 em 10 e 0 desliga tudo), som de **Conclusão**, **Reduzir movimento** (explicado na tela: deixa o
  orbe da respiração parado — oculto em **Segure vazio** — e atualiza repetições com ritmo passo
  a passo, mantendo os anéis), **Preparo (s)** (padrão para novos programas), **Manter tela
  ligada** (mantém a tela ativa durante a sessão) e **Perguntar ao retomar** (oferece retomar
  sessão interrompida ao reabrir o app) e **Sessões incompletas contam na sequência** (padrão
  ligado; sessões incompletas salvas valem como parciais feitas para a sequência da rotina).
- No cabeçalho de **Ajustes**, ao lado do título, um selo discreto mostra um visto e **Salvo**;
  o destaque na cor de acento se renova por alguns instantes depois de cada mudança persistida,
  sem trocar o texto nem ocupar uma linha do corpo.
- **Respiração** — a seção **Rotina** (resumo + **Editar rotina**) aparece antes de **Som**.
  **Som das fases da respiração** (som contínuo por fase), **Sinal de troca de fase** (sino ao
  entrar em cada fase) e quatro linhas expansíveis, uma para cada fase (**Inspirar**, **Segurar**,
  **Expirar**, **Segurar vazio**), resumindo o som e o tom escolhidos; toque em qualquer ponto da
  linha — inclusive no resumo — para abrir os detalhes (só uma fica aberta por vez). Cada fase escolhe seu próprio som numa tela cheia de lista agrupada e
  rolável com 21 opções, com o botão voltar no topo: 10 sons realistas e calmos inspirados na natureza (Maré mansa, Brisa de
  pinheiro, Chuva fina, Rio calmo, Vento nas folhas, Lareira baixa, Eco do vale, Tronco oco,
  Névoa, Vento nas gramas), **Tom contínuo**, o som contínuo original mantido como opção extra, e
  10 sons ambientes contínuos que sugerem movimento (Maré que rola, Cachoeira, Trem noturno,
  Barco à deriva, Ventilador, Estrada aberta, Tempestade ao longe, Cabine de voo, Vento no campo,
  Roda d'água). Não existe mais chave separada de **Som ambiente**: os sons ambientes ficam na
  mesma lista. Novos programas começam com Maré mansa em Inspirar/Expirar e Tronco oco em
  Segurar/Segurar vazio (preferências já salvas são preservadas). Toque no nome para escolher ou
  no ▶ para ouvir cerca de 2 s; enquanto toca, o botão vira um ícone visível de parar (×) e
  interrompe a prévia. Cada fase tem **Tom**, com aviso na tela de que o número é em semitons, de
  -12 a +12 (0 = original; padrões Inspirar 0, Expirar -2, Segurar 0, Segurar vazio -4), editável
  por − / + ou digitando (aceita sinal negativo), com ▶ para pré-ouvir; o deslocamento desloca
  todas as camadas, ressonâncias, grãos e o centro tonal suave da textura, para que até meio tom
  seja perceptível. O botão de pré-ouvir interrompe a prévia ao ser tocado. A dica de que a
  variação de tempo por fase fica no editor de cada programa de respiração continua na tela.
- **Força** — **Rotina** (resumo + **Editar rotina**) antes de **Som**; **Sinal de troca de ação** (sino ao trocar exercício, descanso ou série), **Avisar 3 s antes da troca** (aviso visual e som 3, 2, 1 antes de trocar
  exercício, descanso ou série), **Fim de série**, **Fim de descanso**, **Metrônomo no treino** e
  **Metrônomo no descanso** (ligados/desligados separadamente; um clique suave por segundo na
  etapa correspondente).
- **Força por fases** — abaixo dos sons simples, o cartão **Força por fases** tem **Som das fases da
  força** e **Sino de troca de fase** próprios, além das quatro linhas de som e tom fixas por fase
  semântica (**Descendo**, **Pausa em baixo**, **Subindo** e **Pausa em cima**), independentes da
  ordem do programa; o seletor de som e o tom atualizam só as preferências de força, e **Restaurar
  padrões** em Força repõe esses sons e tons sem mexer nos da respiração.
- **Restaurar padrões** — no fim de cada aba (**Geral**, **Respiração**, **Força**), com confirmação
  **Restaurar ajustes?**. Restaura apenas os ajustes daquela aba (também o idioma e a chave de
  sessões incompletas na aba Geral, ou os sons e tons nas demais) e mantém programas, rotinas e
  histórico.

## 6. Sons, ciclo de vida e acessibilidade

- Cues e texturas contínuas (naturais e ambientes) são sintetizados no aparelho e não bloqueiam a
  sessão se falharem.
- A paleta usa pares de alto contraste (texto >= 4,5:1 e componentes >= 3:1) testados para tema
  claro e escuro, inclusive em escala de cinza/monocromática; botões ativos, interruptores,
  escolhas segmentadas, campos com contorno, anéis de progresso e avisos de erro usam
  preenchimento, contorno e texto — não só cor.
- Ao sair do app durante uma sessão ativa, ela é pausada e guardada como instantâneo; ao voltar
  pelo card **Retomar treino?**, continua do ponto salvo, mantendo o tempo já decorrido, o
  descanso estendido e os contadores de séries/repetições; na força por fases, restaura também a
  ordem dos blocos e a repetição em andamento. Sessões encerradas ou concluídas não oferecem
  retomada.
- Botões e chaves têm rótulos falados; os elementos centrais são decorativos e as informações
  também aparecem em texto (fase, tempo, volta atual, voltas feitas/restantes ou série), com
  fontes alinhadas para os números não tremerem.
- O botão voltar do sistema fecha planilhas primeiro, depois volta uma tela; na tela inicial sai
  do app. Gesto de voltar da borda também volta telas.
