
# BebedourOS

![Godot](https://img.shields.io/badge/Godot-4.x-478CBF?logo=godotengine&logoColor=white)
![GDScript](https://img.shields.io/badge/Language-GDScript-blue)
![Platform](https://img.shields.io/badge/Platform-Windows-lightgrey)

## Sobre o projeto

O BebedourOS é um jogo sério educacional desenvolvido
como Trabalho de Conclusão de Curso (TCC) do curso de
Ciência da Computação da Universidade Estadual de
Maringá (UEM).

O projeto tem como objetivo auxiliar a compreensão dos
algoritmos de escalonamento de processos, abordados na
disciplina de Sistemas Operacionais, por meio de uma
experiência interativa e de uma metáfora didática
ambientada em um contexto escolar.

## Metáfora didática

O jogo estabelece uma analogia entre o funcionamento
do escalonamento de processos e uma situação cotidiana
em um ambiente escolar.

| Elemento do jogo | Conceito de Sistemas Operacionais |
|---|---|
| Alunos | Processos |
| Bebedouro | CPU |
| Fila de espera | Fila de processos prontos |
| Tempo bebendo água | Tempo de execução |
| Professor | Sistema operacional |

O jogador assume o papel de responsável pelo
escalonamento, tomando decisões de acordo com as
regras do algoritmo selecionado.

## Algoritmos implementados

- **FCFS (First Come, First Served):** execução dos
  processos de acordo com sua ordem de chegada.
- **SJF (Shortest Job First):** seleção do processo
  disponível com o menor tempo de execução, utilizando
  a abordagem não preemptiva.
- **RR (Round Robin):** execução dos processos em
  intervalos de tempo definidos por um quantum,
  com retorno à fila quando necessário.

## Funcionalidades

- Três algoritmos de escalonamento de processos.
- Três níveis de dificuldade por algoritmo.
- Nove cenários de simulação.
- Instruções e orientações para o jogador.
- Representação visual da fila de processos prontos.
- Interação com os processos durante a simulação.
- Gráfico de Gantt atualizado durante a execução.
- Apresentação de métricas de escalonamento.
- Feedback sobre as decisões do jogador.
- Interface gráfica bidimensional em pixel art.

## Imagens do jogo

### Menu inicial

<!-- Inserir imagem do menu inicial -->

### Simulação de escalonamento

<!-- Inserir imagem de uma fase do jogo -->

### Tela de resultados

<!-- Inserir imagem da tela de resultados -->

## Download e execução

A versão executável do BebedourOS para Windows está
disponível na seção Releases deste repositório.

[Baixar BebedourOS](../../releases/latest)

### Como jogar

1. Acesse a seção Releases.
2. Baixe o arquivo ZIP da versão disponível.
3. Extraia todos os arquivos em uma pasta.
4. Execute o arquivo BebedourOS.exe.
5. Selecione o algoritmo e o nível de dificuldade.
6. Siga as instruções apresentadas no jogo.

Não é necessário instalar o Godot Engine para executar
a versão exportada do jogo.

## Tecnologias utilizadas

- Godot Engine 4.x
- GDScript
- Git
- GitHub

## Executando o código-fonte

Para abrir e editar o projeto:

1. Instale o Godot Engine 4.x.
2. Clone ou baixe este repositório.
3. Abra o gerenciador de projetos do Godot.
4. Importe o arquivo `project.godot`.
5. Abra o projeto e pressione F5 para executá-lo.

## Estrutura do projeto

O projeto foi organizado de maneira modular, separando
a lógica de escalonamento, o gerenciamento dos cenários,
a representação dos processos e os componentes gráficos.

- `assets/` — Recursos gráficos do jogo.
- `scenes/` — Cenas, personagens, menus e interfaces.
- `scripts/` — Scripts e lógica de funcionamento.
- `project.godot` — Arquivo de configuração do projeto.

## Contexto acadêmico

- **Instituição:** Universidade Estadual de Maringá (UEM)
- **Departamento:** Departamento de Informática (DIN)
- **Curso:** Ciência da Computação
- **Autora:** Mirian Marcia Mulatti Silva
- **Orientador:** [Nome do orientador]
- **Ano:** 2026

## Uso de Inteligência Artificial

A ferramenta ChatGPT, desenvolvida pela OpenAI, foi
utilizada como recurso auxiliar durante o desenvolvimento
do projeto, contribuindo para a discussão de soluções
técnicas, elaboração e revisão de código, identificação
de erros e organização da documentação.

As decisões de projeto, a revisão, a adaptação e a
validação das soluções permanecem sob responsabilidade
da autora, em conformidade com a Instrução Normativa
GRE nº 1/2026 da Universidade Estadual de Maringá.
