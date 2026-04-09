# Enunciado do Projeto — Aplicativo de Tarefas Diárias em Flutter

## Descrição Geral

Neste projeto, o aluno deverá desenvolver um **aplicativo mobile em Flutter** voltado para a **organização de tarefas diárias**. A proposta é construir uma aplicação funcional, com interface criativa e visualmente marcante, permitindo ao usuário acompanhar tarefas por data, cadastrar novas atividades e gerenciar o status de conclusão.

O objetivo do trabalho é praticar conceitos fundamentais de desenvolvimento com Flutter, como criação de telas, navegação entre páginas, organização de interface, manipulação de listas e controle de estado básico.

---

## Objetivo do Projeto

Desenvolver um aplicativo que permita ao usuário:

- realizar **login e/ou cadastro**
- visualizar um **calendário**
- selecionar uma data específica
- adicionar tarefas para o dia escolhido
- remover tarefas
- marcar tarefas como concluídas

---

## Requisitos Obrigatórios

O aplicativo deve conter, obrigatoriamente, as seguintes partes:

### 1. Tela de Cadastro/Login
A aplicação deve possuir uma tela inicial para autenticação do usuário, podendo ser:
- uma única tela com opção de login e cadastro
- ou duas telas separadas, uma para login e outra para cadastro

### 2. Tela de Calendário
A aplicação deve possuir uma tela com um calendário funcional, permitindo a seleção de dias.

### 3. Tela de Lista de Tarefas
Ao selecionar uma data, o usuário deve visualizar a lista de tarefas correspondente àquele dia.

### 4. Tela ou Diálogo para Adicionar Tarefas
A aplicação deve oferecer um meio de inserir novas tarefas, podendo ser por:
- uma nova tela
- ou um **ShowDialog**

---

## Funcionalidades Obrigatórias

O aplicativo deve permitir:

- **adicionar tarefas**
- **remover tarefas**
- **marcar tarefas como concluídas**

---

## Regras de Funcionamento das Tarefas

As tarefas devem seguir as regras abaixo:

1. As tarefas são cadastradas por dia.
2. Toda tarefa nova deve ser criada inicialmente como **não concluída**.
3. O usuário poderá marcar uma tarefa como concluída posteriormente.
4. Na exibição da lista:
   - as **tarefas pendentes** devem aparecer primeiro
   - as **tarefas concluídas** devem aparecer depois
5. Dentro de cada grupo, as tarefas devem estar em **ordem alfabética**.

---

## Requisitos de Interface e Design

O aluno tem liberdade criativa para o desenvolvimento visual da aplicação, porém o projeto deve seguir as orientações abaixo:

- utilizar **cores vibrantes**
- apresentar um visual **criativo**
- evitar layouts genéricos ou muito comuns
- demonstrar cuidado com a identidade visual do aplicativo

> O design também faz parte da avaliação.

---

## Entregáveis

Para que o trabalho seja considerado completo, o aluno deverá entregar:

### 1. Projeto no GitHub
O projeto deve ser publicado em um repositório no GitHub.

### 2. Arquivos do Projeto
Devem ser enviados os arquivos do projeto conforme a orientação da atividade, com atenção especial aos arquivos **`.dart`**.

### 3. Três Prints do Aplicativo
Devem ser anexadas **3 imagens** mostrando o aplicativo em funcionamento, contemplando:

- tela de **login/cadastro**
- tela de **calendário**
- tela de **lista de tarefas** ou de **adição de tarefas**

### 4. Resposta do Aluno
No campo de resposta, o aluno deverá escrever um texto autoral contendo:

- o **link do repositório no GitHub**
- uma explicação de **como o código foi desenvolvido**
- as principais **estruturas utilizadas no projeto**

---

## Critérios Importantes

- trabalhos com **plágio** serão desconsiderados
- a falta de qualquer item solicitado nas observações importantes pode invalidar a entrega
- **não é obrigatório que o Firebase esteja funcionando**

---

## Sugestão de Estrutura do Projeto

Abaixo está uma sugestão simples de organização:

- `main.dart`
- `login_screen.dart`
- `calendar_screen.dart`
- `tasks_screen.dart`
- `task_dialog.dart`
- `models/task.dart`

Essa estrutura é apenas uma sugestão e pode ser adaptada conforme a estratégia do aluno.

---

## Competências Trabalhadas

Com este projeto, espera-se que o aluno pratique:

- criação de interfaces em Flutter
- navegação entre telas
- uso de widgets básicos
- manipulação de listas
- ordenação de dados
- organização lógica de tarefas
- noções de experiência visual e design de interface

---

## Resumo Final do Que Deve Ser Feito

O aluno deverá desenvolver um aplicativo em Flutter com foco em tarefas diárias, contendo login/cadastro, calendário, lista de tarefas e funcionalidade para adicionar, remover e concluir tarefas. O sistema deve respeitar a organização pedida no enunciado, manter as tarefas associadas a datas e apresentar uma interface criativa e diferenciada. Além do código, será necessário entregar prints do app funcionando, repositório no GitHub e uma explicação autoral sobre o desenvolvimento.

---

## Checklist de Verificação

- [ ] Tela de login/cadastro criada
- [ ] Tela de calendário criada
- [ ] Tela de lista de tarefas criada
- [ ] Funcionalidade de adicionar tarefas implementada
- [ ] Funcionalidade de remover tarefas implementada
- [ ] Funcionalidade de marcar como concluída implementada
- [ ] Tarefas pendentes exibidas antes das concluídas
- [ ] Ordenação alfabética aplicada
- [ ] Interface criativa com cores vibrantes
- [ ] Três prints do aplicativo separados
- [ ] Projeto publicado no GitHub
- [ ] Resposta do aluno escrita de forma autoral
