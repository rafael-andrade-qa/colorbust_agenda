# ColorBurst Agenda

Projeto em Flutter feito para cumprir os requisitos da atividade:
- tela de **cadastro/login**
- tela de **calendário**
- tela de **lista de tarefas**
- **adição de tarefas via dialog**
- **remoção de tarefas**
- **marcar tarefas como concluídas**
- tarefas do dia salvas **localmente**
- ordenação com **pendentes primeiro** e depois **concluídas**, em **ordem alfabética**

O visual foi pensado para fugir do layout comum, usando gradientes fortes, cores vibrantes e um estilo mais artístico.

---

## 1. Tecnologias usadas

- Flutter
- Dart
- `shared_preferences` para salvar usuário e tarefas localmente
- `table_calendar` para o calendário
- `intl` para datas em português

---

## 2. O que o app faz

### Cadastro/Login
- O usuário pode se cadastrar localmente com:
  - nome
  - RA
  - e-mail
  - senha
- Depois pode entrar usando e-mail e senha.
- Não usa Firebase, porque o enunciado diz que **não é necessário**.

### Calendário
- Exibe um calendário mensal.
- O usuário pode escolher um dia.
- Dias com tarefas aparecem com marcadores.
- Mostra resumo do dia selecionado:
  - pendentes
  - concluídas
  - total

### Tarefas
- Cada dia tem sua própria lista.
- É possível:
  - adicionar
  - marcar como concluída
  - remover
- A tarefa nova entra como **não concluída**.
- A lista é ordenada assim:
  1. pendentes primeiro
  2. concluídas depois
  3. tudo em ordem alfabética dentro de cada grupo

---

## 3. Estrutura do projeto

```bash
colorburst_agenda/
├── lib/
│   ├── main.dart
│   ├── models/
│   │   └── task_item.dart
│   ├── pages/
│   │   ├── auth_page.dart
│   │   ├── calendar_page.dart
│   │   ├── home_page.dart
│   │   └── tasks_page.dart
│   ├── services/
│   │   └── local_storage_service.dart
│   └── widgets/
│       └── add_task_dialog.dart
├── pubspec.yaml
├── analysis_options.yaml
├── setup_project.sh
└── README.md
```

---

## 4. Como rodar o projeto do zero

> **Importante:** este pacote já vem com todo o código Flutter da aplicação.  
> Como os diretórios nativos (`android`, `linux`, `windows`, `web` etc.) dependem da versão do Flutter instalada na sua máquina, o jeito mais seguro é gerar esses arquivos localmente com `flutter create .`.

### Pré-requisitos

Você precisa ter instalado:
- Flutter SDK
- Android Studio **ou** VS Code
- Um emulador Android, ou suporte a Windows/Linux

### Passo 1 — instalar o Flutter

No terminal, rode:

```bash
flutter doctor
```

Se aparecer tudo certo ou quase tudo certo, pode continuar.

---

## 5. Rodando no Windows

### Passo a passo

1. Extraia o `.zip` em uma pasta.
2. Abra o terminal dentro da pasta do projeto.
3. Rode os comandos abaixo:

```powershell
flutter create .
flutter pub get
flutter run
```

### Se quiser usar o script no Git Bash / WSL

```bash
chmod +x setup_project.sh
./setup_project.sh
flutter run
```

---

## 6. Rodando no Linux

1. Extraia o `.zip`.
2. Abra o terminal na pasta do projeto.
3. Rode:

```bash
chmod +x setup_project.sh
./setup_project.sh
flutter run
```

### Ou manualmente

```bash
flutter create .
flutter pub get
flutter run
```

---

## 7. Rodando no Android Studio

1. Extraia o projeto.
2. Abra a pasta no Android Studio.
3. Abra o terminal do Android Studio.
4. Rode:

```bash
flutter create .
flutter pub get
```

5. Inicie um emulador Android.
6. Rode:

```bash
flutter run
```

---

## 8. Como testar o app

### Primeiro acesso
- Abra o app.
- Vá para **Cadastro**.
- Preencha nome, RA, e-mail e senha.
- Toque em **Cadastrar**.

### Depois disso
- O app já entra na tela principal.
- Escolha um dia no calendário.
- Vá em **Tarefas**.
- Toque em **Nova tarefa**.
- Adicione tarefas.
- Marque como concluída.
- Delete quando quiser.

---

## 9. Onde os dados ficam salvos

Tudo fica salvo localmente com `shared_preferences`:
- usuário cadastrado
- status de login
- tarefas separadas por data

Isso significa que:
- não precisa internet
- não precisa Firebase
- os dados continuam depois de fechar o app

---

## 10. Requisitos atendidos

- [x] Cadastro/Login
- [x] Calendário
- [x] Lista de tarefas
- [x] Adição de tarefas via dialog
- [x] Remoção de tarefas
- [x] Marcar tarefas como concluídas
- [x] Tarefas diárias
- [x] Pendentes primeiro
- [x] Ordem alfabética
- [x] Layout criativo com cores vibrantes
- [x] Sem depender de Firebase

---

## 11. Sugestão para os prints da entrega

Tire 3 prints assim:

1. **Tela de Login/Cadastro**
2. **Tela do Calendário**
3. **Tela da Lista de Tarefas com o dialog de adicionar tarefa**

---

## 12. Sugestão de subida no GitHub

Como a atividade cita os arquivos `.dart`, você pode subir pelo menos a pasta `lib/` inteira para o GitHub.  
Se quiser subir o projeto completo, também funciona melhor para organização.

---

## 13. Observação final

Este projeto foi feito para ser simples de entender e editar, com código mais direto, sem arquitetura avançada, mas mantendo o funcionamento pedido no enunciado.
