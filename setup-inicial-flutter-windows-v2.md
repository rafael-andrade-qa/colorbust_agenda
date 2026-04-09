# Setup inicial Flutter no Windows — guia detalhado do zero

Este guia foi feito para quem **nunca buildou um projeto Flutter no Windows** e quer sair do zero até rodar o app localmente.

---

## O que você vai instalar

Para rodar o projeto no Windows, você precisa ter:

1. **Git**
2. **Flutter SDK**
3. **Android Studio**
4. **Plugin Flutter no Android Studio**
5. **Android SDK**
6. **Um emulador Android** ou **um celular Android com modo desenvolvedor + depuração USB**
7. **Aceitar as licenças do Android**
8. **Rodar `flutter doctor` para validar tudo**

---

## Antes de começar

Confira estes pontos no seu computador:

- Você está no **Windows 10 ou Windows 11 64 bits**
- Tem espaço livre em disco
- Tem internet estável
- Se quiser usar emulador, é bom ter:
  - pelo menos **8 GB de RAM**
  - virtualização habilitada na BIOS/UEFI

> Dica: se seu computador for fraco, você pode testar em um **celular Android via USB** em vez de usar emulador.

---

# PARTE 1 — Instalar o Git

## O que é
O Git é uma ferramenta usada em muitos fluxos de desenvolvimento. Ele também costuma ser recomendado no setup inicial do Flutter.

## Como instalar
1. Acesse o site oficial do Git for Windows.
2. Baixe o instalador.
3. Execute o instalador.
4. Na maior parte das telas, pode clicar em **Next** mantendo o padrão.
5. Finalize a instalação.

## Como testar
Abra o **Prompt de Comando** ou **PowerShell** e rode:

```bash
git --version
```

Se aparecer a versão do Git, deu certo.

---

# PARTE 2 — Instalar o Flutter SDK

## O que é
O Flutter SDK é o kit principal para desenvolver e rodar apps Flutter.

## Onde colocar
No Windows, uma forma simples e organizada é criar uma pasta como:

```text
C:\src
```

ou

```text
C:\Users\SEU_USUARIO\develop
```

### Importante
Evite instalar o Flutter em pastas com:
- espaços no caminho
- caracteres especiais
- permissões administrativas complicadas

Exemplo ruim:

```text
C:\Program Files\Flutter
```

Exemplo bom:

```text
C:\src\flutter
```

## Como instalar
1. Baixe o **Flutter SDK** no site oficial.
2. Extraia o arquivo ZIP.
3. Coloque a pasta extraída em um local como:

```text
C:\src\flutter
```

## Estrutura esperada
Depois de extrair, você deve ter algo parecido com:

```text
C:\src\flutter\bin
```

---

# PARTE 3 — Adicionar o Flutter ao PATH do Windows

Isso é importante para que o comando `flutter` funcione em qualquer terminal.

## Passo a passo
1. No Windows, pesquise por:

```text
variáveis de ambiente
```

2. Abra **Editar as variáveis de ambiente do sistema**
3. Clique em **Variáveis de Ambiente**
4. Na área de **Variáveis do usuário**, encontre a variável **Path**
5. Clique em **Editar**
6. Clique em **Novo**
7. Adicione este caminho:

```text
C:\src\flutter\bin
```

> Troque pelo caminho real onde você instalou o Flutter.

8. Clique em **OK** em tudo para salvar.

## Como testar
Feche o terminal atual e abra outro terminal novo.

Rode:

```bash
flutter --version
```

Se aparecer a versão do Flutter, o PATH funcionou.

---

# PARTE 4 — Instalar o Android Studio

## O que é
O Android Studio ajuda a instalar e gerenciar:
- Android SDK
- emulador Android
- ferramentas de build

## Como instalar
1. Baixe o **Android Studio** no site oficial da Android Developers.
2. Execute o instalador.
3. Mantenha as opções padrão se você não souber o que mudar.
4. Finalize a instalação.
5. Abra o Android Studio pela primeira vez.

## Na primeira abertura
O Android Studio normalmente oferece um assistente de setup.
Aceite a instalação padrão/recomendada.

---

# PARTE 5 — Instalar o plugin Flutter no Android Studio

## Passo a passo
1. Abra o Android Studio
2. Vá em:

```text
File > Settings
```

3. Clique em **Plugins**
4. Na aba **Marketplace**, pesquise por:

```text
Flutter
```

5. Clique em **Install**
6. Quando o Android Studio pedir, aceite instalar o suporte do **Dart**
7. Reinicie o Android Studio

---

# PARTE 6 — Instalar o Android SDK corretamente

Agora você vai garantir que o SDK do Android necessário esteja instalado.

## Abrir o SDK Manager
Você pode abrir de duas formas:

### Se estiver na tela inicial do Android Studio
- Clique em **More Actions**
- Depois em **SDK Manager**

### Se um projeto estiver aberto
- Vá em:

```text
Tools > SDK Manager
```

## Aba SDK Platforms
1. Abra a aba **SDK Platforms**
2. Verifique se a plataforma com **API Level 36** está marcada
3. Se não estiver instalada, marque e instale

## Aba SDK Tools
Abra a aba **SDK Tools** e confira se estes itens estão instalados:

- **Android SDK Build-Tools**
- **Android SDK Command-line Tools**
- **Android Emulator**
- **Android SDK Platform-Tools**

Se algum estiver faltando, marque e clique em instalar.

---

# PARTE 7 — Aceitar as licenças do Android

Depois de instalar o SDK, você precisa aceitar as licenças.

Abra o terminal e rode:

```bash
flutter doctor --android-licenses
```

Ele vai mostrar várias perguntas.
Digite:

```text
y
```

para aceitar tudo o que for pedido.

---

# PARTE 8 — Rodar o flutter doctor

Agora valide se a máquina está pronta.

No terminal, rode:

```bash
flutter doctor
```

## O que esse comando faz
Ele verifica se o Flutter encontrou corretamente:
- SDK
- Android Studio
- Android SDK
- emulador/dispositivo
- licenças

## O que você quer ver
O ideal é que apareça tudo com check verde, ou pelo menos o necessário para Android.

Se aparecer erro, normalmente o próprio `flutter doctor` já diz o que falta.

---

# PARTE 9 — Criar um emulador Android

Se você não quiser usar celular físico, crie um emulador.

## Como criar
1. Abra o Android Studio
2. Vá em:

```text
Tools > Device Manager
```

3. Clique em **Create Device**
4. Escolha um modelo de celular, por exemplo:
   - Pixel
   - Pixel 6
   - Pixel 7
5. Clique em **Next**
6. Escolha uma imagem do Android
7. Prefira uma imagem estável
8. Baixe a imagem se necessário
9. Finalize em **Finish**

## Como iniciar o emulador
No **Device Manager**, clique no botão de play do dispositivo.

Espere o Android abrir totalmente.

---

# PARTE 10 — Alternativa: usar celular Android via USB

Se preferir, você pode testar no seu celular.

## No celular
1. Vá em **Configurações**
2. Entre em **Sobre o telefone**
3. Toque várias vezes em **Número da versão** ou **Build number**
4. Isso ativa o **Modo Desenvolvedor**
5. Volte e entre em **Opções do Desenvolvedor**
6. Ative:
   - **Depuração USB**

## No PC
1. Conecte o celular via cabo USB
2. Quando aparecer a autorização no celular, aceite
3. No terminal, rode:

```bash
flutter devices
```

Se o celular aparecer, está pronto para uso.

---

# PARTE 11 — Descompactar o projeto

Agora vamos falar do projeto que você recebeu.

## Passos
1. Extraia o arquivo `.zip`
2. Coloque a pasta do projeto em um local simples, por exemplo:

```text
C:\Users\SEU_USUARIO\Documents\projetos\colorburst_agenda
```

ou

```text
C:\src\colorburst_agenda
```

---

# PARTE 12 — Abrir o projeto no terminal

Abra o terminal dentro da pasta do projeto.

A forma mais simples:
1. Entre na pasta do projeto pelo Explorador de Arquivos
2. Clique na barra de endereço
3. Digite:

```text
cmd
```

ou

```text
powershell
```

4. Pressione Enter

O terminal abrirá já dentro da pasta.

---

# PARTE 13 — Gerar a estrutura local do Flutter

Como o projeto foi entregue em formato enxuto para facilitar envio, pode ser necessário recriar a estrutura nativa localmente.

Dentro da pasta do projeto, rode:

```bash
flutter create .
```

## O que esse comando faz
Ele completa ou recria arquivos nativos do projeto Flutter, como pastas de Android, arquivos de configuração e parte da estrutura padrão.

### Importante
Esse comando deve ser executado **dentro da pasta do projeto**.

---

# PARTE 14 — Baixar as dependências

Depois rode:

```bash
flutter pub get
```

## O que esse comando faz
Ele baixa todas as dependências descritas no `pubspec.yaml`.

---

# PARTE 15 — Ver os dispositivos disponíveis

Antes de rodar o app, veja se o Flutter encontrou um dispositivo.

Rode:

```bash
flutter devices
```

Você deve ver algo como:
- emulador Android
- celular Android conectado

---

# PARTE 16 — Rodar o projeto

Com o emulador aberto ou celular conectado, rode:

```bash
flutter run
```

O Flutter vai compilar e abrir o aplicativo.

---

# PARTE 17 — Se quiser rodar pelo Android Studio

Também dá para abrir o projeto visualmente.

## Passos
1. Abra o Android Studio
2. Clique em **Open**
3. Selecione a pasta do projeto
4. Espere o Android Studio indexar o projeto
5. Abra o emulador ou selecione um dispositivo
6. Clique em **Run**

---

# PARTE 18 — Fluxo completo resumido de comandos

Se tudo já estiver instalado, dentro da pasta do projeto rode:

```bash
flutter doctor
flutter create .
flutter pub get
flutter devices
flutter run
```

---

# PARTE 19 — Problemas comuns e como resolver

## 1) `flutter` não é reconhecido
Erro parecido com:
```text
'flutter' não é reconhecido como um comando interno ou externo
```

### Causa
O PATH não foi configurado corretamente.

### Solução
- Verifique se adicionou:
```text
C:\src\flutter\bin
```
- Feche e abra o terminal novamente
- Teste:
```bash
flutter --version
```

---

## 2) Android Studio instalado, mas o Flutter não encontra
### Solução
- Abra o Android Studio ao menos uma vez
- Confira se o SDK foi instalado
- Rode:
```bash
flutter doctor
```

---

## 3) Licenças pendentes
### Solução
Rode:
```bash
flutter doctor --android-licenses
```
e aceite tudo com `y`.

---

## 4) Nenhum device encontrado
### Solução
- Abra o emulador manualmente
- Ou conecte um celular com depuração USB
- Depois rode:
```bash
flutter devices
```

---

## 5) O build demora muito na primeira vez
### Isso é normal
Na primeira execução o Flutter baixa e prepara muita coisa.

---

## 6) Erro relacionado ao Gradle
### Tente nesta ordem
```bash
flutter clean
flutter pub get
flutter run
```

Se ainda der erro:
- feche o Android Studio
- abra de novo
- rode `flutter doctor`
- tente novamente

---

## 7) O projeto abriu, mas algo visual ficou estranho
### Possíveis causas
- dependências ainda não baixadas
- primeira compilação incompleta
- hot reload em estado inconsistente

### Tente
```bash
flutter clean
flutter pub get
flutter run
```

---

# PARTE 20 — Comandos úteis no dia a dia

## Ver versão do Flutter
```bash
flutter --version
```

## Diagnóstico do ambiente
```bash
flutter doctor
```

## Ver dispositivos
```bash
flutter devices
```

## Baixar dependências
```bash
flutter pub get
```

## Rodar o projeto
```bash
flutter run
```

## Limpar build
```bash
flutter clean
```

---

# PARTE 21 — Ordem ideal para quem nunca usou Flutter

Siga exatamente esta ordem:

1. Instalar **Git**
2. Instalar **Flutter SDK**
3. Adicionar Flutter ao **PATH**
4. Instalar **Android Studio**
5. Instalar **plugin Flutter**
6. Instalar **Android SDK**
7. Instalar **API Level 36**
8. Instalar **Build-Tools**, **Platform-Tools**, **Command-line Tools** e **Emulator**
9. Rodar `flutter doctor --android-licenses`
10. Rodar `flutter doctor`
11. Criar e abrir um emulador
12. Extrair o projeto
13. Entrar na pasta do projeto
14. Rodar `flutter create .`
15. Rodar `flutter pub get`
16. Rodar `flutter run`

---

# PARTE 22 — Checklist final

Marque tudo antes de tentar abrir o projeto:

- [ ] Git instalado
- [ ] Flutter SDK instalado
- [ ] Flutter no PATH
- [ ] `flutter --version` funciona
- [ ] Android Studio instalado
- [ ] Plugin Flutter instalado
- [ ] Android SDK instalado
- [ ] API Level 36 instalado
- [ ] Android SDK Build-Tools instalado
- [ ] Android SDK Platform-Tools instalado
- [ ] Android SDK Command-line Tools instalado
- [ ] Android Emulator instalado
- [ ] Licenças aceitas com `flutter doctor --android-licenses`
- [ ] `flutter doctor` sem erro crítico
- [ ] Emulador aberto ou celular conectado
- [ ] Projeto extraído
- [ ] `flutter create .` executado
- [ ] `flutter pub get` executado
- [ ] `flutter run` executado

---

# PARTE 23 — Referências oficiais

Este guia foi baseado nas documentações oficiais do Flutter e Android Studio:

- Flutter — instalação geral
- Flutter — instalação manual do SDK
- Flutter — configuração Android
- Flutter — plugin no Android Studio
- Android Developers — instalação do Android Studio

Se quiser, o próximo passo ideal é usar este guia junto com o projeto e seguir os comandos na ordem:

```bash
flutter doctor
flutter create .
flutter pub get
flutter run
```
