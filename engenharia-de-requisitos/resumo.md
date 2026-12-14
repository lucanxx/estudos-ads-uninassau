# Resumo Prático — Engenharia de Requisitos

Anotações dos principais conceitos estudados na disciplina de **Engenharia de Requisitos** (ADS – UNINASSAU).

---

## 1. Requisitos Funcionais vs. Não Funcionais
- **Requisitos Funcionais (RF):** descrevem **o que o sistema deve fazer** (serviços, regras e comportamentos).
  - *Exemplo:* "O sistema deve permitir cadastrar um chamado de manutenção com data, cliente e descrição da falha."
- **Requisitos Não Funcionais (RNF):** descrevem **restrições e qualidades** do sistema (desempenho, segurança, usabilidade, disponibilidade).
  - *Exemplo:* "A tela de consulta de chamados deve carregar em até 2 segundos para até 100 usuários simultâneos."

## 2. Técnicas de Elicitação (Levantamento)
- **Entrevistas** (abertas ou estruturadas) com stakeholders e usuários finais.
- **Workshops e Grupos Focais** para alinhar expectativas entre áreas diferentes.
- **Observação / Aprendizagem orientada pelo usuário** para enxergar tarefas reais do dia a dia que muitas vezes não são ditas em entrevista.
- **Análise de sistemas legados e documentos** já existentes na empresa.

## 3. Histórias de Usuário — Os 3 Cs e Critérios INVEST
Formato clássico:
> *"Como **[papel]**, quero **[ação/funcionalidade]**, para **[benefício de negócio]**."*

- **3 Cs:** **Cartão** (descrição curta), **Conversa** (alinhamento com o time) e **Confirmação** (critérios de aceite verificáveis).
- **INVEST:** **I**ndependente, **N**egociável, **V**aliosa, **E**stimável, **S**mall (pequena) e **T**estável.

## 4. Verificação, Validação e Gerenciamento
- **Verificação:** estamos construindo o produto corretamente? *(Inspeção, análise, revisão técnica, testes contra a especificação).*
- **Validação:** estamos construindo o produto certo? *(Confirmação com o cliente/usuário se atende à necessidade real).*
- **Rastreabilidade:** cada requisito recebe um **ID único não reutilizável** (ex.: `RF-001`) para controlar versões, baselines e impacto de mudanças.
