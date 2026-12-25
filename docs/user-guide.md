# timer.blood — guia do usuário

O Timer Blood é um app de treino para **Android** e **macOS desktop** com dois tipos de prática:
**respiração** (um timer guiado por fases) e **força** (séries medidas por tempo ou por
repetições, sem registrar pesos). O app abre em **inglês** por padrão; troque para
**Português (Brasil)** em **Settings → Language**.

O app guarda seus programas no próprio aparelho. Você cria os programas na **Biblioteca** e os
inicia quando quiser; o app avisa por som e por tela cada fase, série, descanso e conclusão.

---

## 1. Biblioteca (tela inicial)

- **Último usado**: quando existe um programa usado por último, aparece um cartão com o botão
  **Iniciar último usado** para começar direto por ele.
- **Respiração** e **Força**: duas seções, cada uma com o botão **Novo programa** e a lista dos
  programas salvos. Cada cartão mostra o nome e um resumo (para respiração: as fases e o número de
  voltas; para força: “N exercícios · M séries”) e o botão **Iniciar**.
- O botão **⋯** de cada cartão abre as ações **Duplicar** e **Excluir**. Excluir pede confirmação
  (**Excluir programa?** com **Cancelar** / **Excluir**).
- **Ajustes** (no topo da tela) abre as preferências do app.
- **Retomar treino?**: se houver um treino interrompido que ainda pode ser retomado, aparece um
  cartão com **Retomar** e **Descartar** (veja a seção 5).

---

## 2. Criar um programa de respiração

**Novo programa** na seção Respiração abre o editor **Programa de respiração**.

| Campo | O que faz |
|---|---|
| **Nome** | Nome do programa (começa como “Respiração”). |
| **Fases** | **Inspire**, **Segure**, **Expire** e **Segure vazio**, cada uma ajustada em passos de 0,5 s. Inspire e Expire precisam ter ao menos 0,5 s; Segure e Segure vazio podem ficar em 0 s (a fase é pulada). |
| **Voltas** | Número de voltas do ciclo completo, de 1 a 999. |
| **Preparo (s)** | Contagem regressiva de aquecimento antes da primeira fase, de 0 a 60 s. Um programa novo começa com o valor de **Preparo (s)** dos Ajustes. |
| **Variação** | Liga ou desliga a variação natural dos tempos entre voltas (veja abaixo). |
| **Fases com variação** | Quatro botões (Inspire, Segure, Expire, Segure vazio): cada fase ligada varia na sua própria duração. |
| **Amplitude** | Até quanto cada fase varia, de 0 % a 50 %. Deslize o controle ou toque para subir de 5 em 5 %. |
| **Prévia da 1ª volta** | Mostra a duração de cada fase e o **Total da volta** (soma das fases da primeira volta). |

### Como a variação funciona

- A **1ª volta é sempre exatamente o tempo base** que você definiu.
- A partir da **2ª volta**, cada fase ligada em **Fases com variação** varia ± a **Amplitude**
  em torno do tempo base, de forma pseudoaleatória que muda a cada sessão.
- Inspire e Expire nunca caem abaixo de 0,5 s, mesmo com variação negativa. Segure e Segure vazio
  podem chegar a 0 s.
- Com **Variação** desligada, ou Amplitude em 0 %, todas as voltas repetem o tempo base.

### Validação e salvamento

Os erros aparecem dentro do próprio editor e bloqueiam o **Salvar**:

- “Voltas deve ficar entre 1 e 999”
- “Informe ao menos uma fase” (todas as quatro fases em 0 s)
- “Inspire deve ter ao menos 0,5 s” / “Expire deve ter ao menos 0,5 s”
- “Amplitude deve ficar entre 0% e 50%”

**Salvar** grava o programa e volta para a Biblioteca. **Cancelar** descarta; se você mudou algo,
o editor pergunta **Descartar alterações?** com **Continuar editando** e **Descartar**.

Para mudar um programa salvo, por enquanto crie outro com os valores desejados: a edição de um
programa existente já está ligada no app, mas ainda não tem botão na Biblioteca.

---

## 3. Criar um programa de força

**Novo programa** na seção Força abre o editor **Programa de força**. Um programa é uma lista
ordenada de **itens** (exercícios), sem catálogo e sem pesos.

### Itens

- **Nome** (opcional) do programa.
- **Itens**: **Adicionar item** cria um item; cada item tem **Subir**, **Descer**, **Duplicar** e
  **Remover**.
- Em cada item:
  - **Nome (opcional)** do item. Sem nome, ele aparece como “Item 1”, “Item 2”…
  - **Séries**: de 1 a 99.
  - **Tipo de série**:
    - **Tempo**: **Duração (s)**, de 1 s a 3600 s, em passos de 5 s. A série termina quando o
      relógio zera.
    - **Repetições**: **Repetições alvo**, de 1 a 999.
      - **Ritmo automático** desligado: a série é manual — o app mostra o alvo e você toca no
        botão **Toque para concluir** quando terminar as repetições; o app conta o alvo inteiro.
      - **Ritmo automático** ligado: **Segundos por repetição**, de 0,5 s a 60 s em passos de
        0,5 s. A cada intervalo o app marca uma repetição; ao completar o alvo, a série termina
        sozinha.
  - **Descanso entre séries**: até 3600 s, em passos de 5 s. Em 0 s não há descanso entre séries.
  - **Descanso após o item**: um interruptor e a duração do descanso (até 3600 s, em passos de
    5 s). Vale **entre itens**, nunca depois do último item do programa.
- **Duração estimada**: soma das séries de tempo, das séries de repetições com ritmo automático e
  dos descansos. Séries manuais de repetições não têm relógio e contam 0 na estimativa.

### Validação e salvamento

Os erros aparecem dentro do editor e bloqueiam o **Salvar**:

- “Adicione ao menos um item”
- “Séries deve ficar entre 1 e 99”
- “Duração deve ficar entre 1 s e 3600 s”
- “Repetições deve ficar entre 1 e 999”
- “Segundos por repetição deve ficar entre 0,5 s e 60 s”
- “Descanso deve ficar até 3600 s”

**Salvar** grava o programa; **Cancelar** descarta com a mesma pergunta **Descartar alterações?**
quando há mudanças.

---

## 4. Durante a sessão

Ao iniciar um programa, o app toca o som de preparo (se ligado) e mostra **Prepare-se** contando
os segundos do **Preparo (s)**. No programa de força, o preparo é o **Preparo (s)** dos Ajustes.

### Programa de respiração

- O **orbe** cresce no Inspire, fica grande em Segure, encolhe no Expire e pequeno em Segure vazio;
  com **Reduzir movimento** ligado, ele vira um anel de progresso estático.
- No centro aparecem o nome da fase (**Inspire**, **Segure**, **Expire**, **Segure vazio**), a
  contagem em segundos e o número da volta (**Volta N de M**).
- Botões: **Pausar** / **Retomar**, **Pular** (termina a fase atual e vai para a próxima),
  **Encerrar** (pede confirmação **Encerrar treino?** com **Cancelar** / **Encerrar**).
- Em cada mudança de fase toca o sinal de fase, e no fim o sinal de conclusão (veja os Ajustes).

### Programa de força

- O topo mostra o nome do programa, o item atual e a série (**Série N de M**), e a linha **Em
  seguida** com o próximo passo.
- **Tempo**: mostrando a fase, a contagem em segundos e o próximo passo.
- **Repetições manuais**: um botão grande com o alvo; toque em **Toque para concluir** para
  encerrar a série.
- **Repetições com ritmo automático**: contador “feitas / alvo” e uma barra que enche a cada
  repetição (com **Reduzir movimento**, a barra avança uma vez por repetição concluída, não de
  forma contínua). A série termina sozinha ao chegar ao alvo.
- **Descanso**: contagem do descanso com o próximo passo e os botões **+15 s** (acrescenta 15 s,
  até o limite de 10 min de descanso) e **Pular descanso**.
- Fora do descanso os botões são **Pular** (encerra o passo atual; uma série pulada conta como
  **Pulada**, não como concluída), **Pausar** / **Retomar** e **Encerrar** (confirmação
  **Encerrar treino?**).

### Resumo

Ao terminar ou encerrar, o app mostra **Resumo**, com o estado **Concluído** ou **Encerrado**:

- Respiração: **Tempo total** e a volta em que parou.
- Força: **Séries**, **Repetições** e **Puladas**.

O botão **Concluir** volta para a Biblioteca. Encerrar um treino não apaga os programas.

---

## 5. Retomar um treino

- Enquanto uma sessão corre, o app salva um **snapshot** ao mudar de fase ou série e ao pausar ou
  encerrar. Esse snapshot fica no aparelho e tem validade de **24 horas**.
- Ao abrir o app, se existir um snapshot válido e o programa correspondente ainda existir na
  Biblioteca, aparece o cartão **Retomar treino?** com **Retomar** e **Descartar**.
- **Retomar** volta para a sessão no passo salvo, com o tempo já decorrido daquele passo, e a
  sessão segue correndo.
- **Descartar** apaga o snapshot e continua na Biblioteca.
- Com **Perguntar ao retomar** desligado nos Ajustes (ou sem snapshot, ou com o snapshot mais
  velho que 24 h, ou se o programa foi excluído), o snapshot é descartado e o app abre direto na
  Biblioteca.
- No Android, quando o sistema recria a atividade (por exemplo ao girar a tela ou após o app ser
  fechado em segundo plano), a sessão em andamento é restaurada no lugar, sem passar pela pergunta.

---

## 6. Ajustes

Cada mudança nos Ajustes é salva na hora, no próprio aparelho. A tela rola para mostrar
todas as opções.

### Idioma

- **Language**: o app abre em **English**; selecione **Português (Brasil)** para usar a
  interface em português. A escolha é salva na hora.

### Som

- **Fases da respiração**: sinal a cada mudança de fase (incluindo o Prepare-se) de um programa
  de respiração.
- **Fim de série**: sinal quando uma série de força termina.
- **Fim de descanso**: sinal quando um descanso termina.
- **Contagem**: sinal nos segundos finais (3, 2, 1) de uma contagem de tempo, descanso ou
  preparo.
- **Conclusão**: sinal no fim do treino.
- **Som ambiente**: som de fundo em loop durante as sessões de **respiração** (não toca nos
  treinos de força).
- **Volume**: de 0 a 100, em passos de 5. Em 0 o áudio é desligado por completo (nenhum sinal nem
  ambiente toca). Padrão: 80.

Os seis sinais começam ligados. Limitações atuais: **Fim de série** e **Fim de descanso**
funcionam como um único interruptor de força (os sinais de força só param quando os dois estão
desligados), e o interruptor **Conclusão** é salvo mas ainda não altera os sinais — o som de
conclusão toca sempre que o treino termina, e não toca quando o treino é encerrado.

### Comportamento

- **Reduzir movimento**: substitui as animações por indicação estática — o orbe da respiração vira
  um anel de progresso parado e a barra de ritmo da força avança uma vez por repetição concluída.
- **Manter tela ligada**: no **macOS**, mantém a tela acesa enquanto uma sessão está em andamento.
  No **Android**, o interruptor é salvo, mas ainda não tem efeito nativo (a tela pode apagar
  conforme o sistema). Padrão: ligado.
- **Perguntar ao retomar**: mostrar o cartão **Retomar treino?** ao abrir o app. Padrão: ligado.
- **Preparo (s)**: de 0 a 60 s, em passos de 1 s. É o aquecimento de todo treino de força e o valor
  inicial do Preparo de um programa novo de respiração. Padrão: 3 s.

---

## 7. Onde ficam os dados

- **Android**: em `/data/data/app.calionauta.timerblood/files` (área privada do app).
- **macOS**: em `~/Library/Application Support/timer-blood`.

Ficam lá três coisas: a biblioteca de programas, os ajustes e o snapshot do treino em andamento.
Os arquivos são gravados de forma atômica; se um arquivo estiver corrompido, o app guarda uma
cópia numerada e volta ao padrão. Falhas de leitura ou de gravação aparecem como uma mensagem da
faixa de erro no topo da tela (**Não foi possível ler os dados salvos** / **Não foi possível
salvar os dados**), sem fechar o app.

---

## 8. O que está verificado e o que não está

O app é desenvolvido num host Linux; nem tudo pode ser experimentado nele.

### Verificado no host (Linux), por `bash scripts/verify-all.sh`

- Ferramentas: versões de `blood` e `clang-19` e o teste headless de `pkg/ui` (renderiza texto sem
  janela nem display).
- `sh scripts/blood check` e `sh scripts/blood lint` do workspace inteiro.
- Todos os testes Blood: lógica e sessões de respiração e força, planejador de sinais, persistência
  e snapshots, síntese de som, editores/players/ligações do app na shell, conversão PCM e fila de
  áudio do Android, codificação WAV/PCM do macOS.
- Verificação estática do pacote macOS: fontes, `Info.plist`, sintaxe do script de build e
  documentação (o app macOS **não** é compilado nem executado aqui).
- Build do APK Android e verificação estática do APK: assinatura, conteúdo (`lib/arm64-v8a/libapp.so`,
  `classes.dex`, `AndroidManifest.xml`), pacote `app.calionauta.timerblood`, atividade
  `android.app.NativeActivity`, SDK mínimo 28 e símbolos exportados.

### Verificado em aparelho (passos manuais)

- **macOS**: checklist em `docs/build-macos.md` (compilar na Mac, abrir o bundle, rodar os dois
  tipos de treino, conferir tela, som e manter tela ligada).
- **Android**: instalação e roteiro em `docs/dev-setup.md` — `adb install -r dist/timer-blood.apk`,
  criar e rodar treinos, botão Voltar durante a sessão, girar a tela e recriar a atividade; e o
  roteiro de escuta de som no mesmo arquivo (sinais por fase, ambiente em loop sem falha, volume,
  desligar o som, falha silenciosa sem crash).

### Não verificado no host

- Executar o app: o host Linux não tem entrada própria; o app só roda em Mac ou Android.
- Tocar áudio de verdade (saída de som), tocar na tela, girar o aparelho, suspender e retomar o
  app em segundo plano, e a tela permanecer acesa no Android.
- Build do bundle macOS (precisa de um Mac com Xcode).
