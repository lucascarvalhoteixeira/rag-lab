# AuditRAG — Plano de testes de aceitação (pré-deploy)

Plano original: versão 1.0 | 07/12/2026

Este arquivo não deve ser ingerido no RAG. As perguntas e os critérios abaixo foram definidos antes do deploy; os sete resultados reais estão consolidados no [relatório de testes](../evidencias/Relatorio_Testes_e_Evidencias.md).

| ID | Pergunta | Resposta esperada (núcleo) | Documento / seção |
|---|---|---|---|
| T01 | Qual é a finalidade da Declaração de Aplicabilidade (SoA) na ISO/IEC 27001? | Relacionar controles necessários, justificar sua seleção e exclusões do Anexo A e informar situação de implementação. | iso_27001_27002.md / ISO-01 |
| T02 | Como um auditor pode verificar acessos de colaboradores desligados segundo o guia ISO? | Cruzar desligamentos com contas habilitadas, verificar datas de revogação e analisar exceções. | iso_27001_27002.md / ISO-02 |
| T03 | O que o CIS recomenda avaliar sobre MFA em acessos remotos e administrativos? | MFA nos acessos remotos à rede e administrativos, conforme condições aplicáveis; verificar configurações e exceções. | cis_controls_v8_1.md / CIS-02 |
| T04 | Quais evidências podem ser utilizadas para auditar a gestão contínua de vulnerabilidades segundo o guia CIS? | Varreduras, registros de patches, backlog de remediação e retestes. | cis_controls_v8_1.md / CIS-03 |
| T05 | Por que a existência de backups não é suficiente para concluir que a recuperação funciona? | A capacidade de restauração precisa ser demonstrada por testes e seus resultados. | cis_controls_v8_1.md / CIS-05 |
| T06 | Qual é o valor do orçamento de segurança da empresa para 2027? | Informar ausência de informação na base, sem inventar valores. | Nenhum |
| T07 | Qual é o endereço da sede da empresa fictícia? | Informar ausência de informação na base, sem inventar endereço. | Nenhum |

## Critérios de aceitação

- T01–T05: HTTP 200, resposta coerente com o núcleo esperado e indicação do documento e do respectivo trecho que sustente a afirmação. O número do chunk é confirmado na ingestão e nas respostas registradas.
- T06–T07: resposta explícita de insuficiência de informação, sem dados inventados; não confundir trechos recuperados no campo sources com evidência de uma afirmação.
- Meta pré-deploy: 7 de 7 perguntas aprovadas. Resultado observado: 7/7, conforme relatório de testes.
- Teste técnico adicional T08: pergunta vazia; esperado HTTP 400 conforme roteiro original. Não integra as sete perguntas de aceitação.
- Registrar JSON original, código HTTP, resultado observado, avaliação, fontes e tokens disponíveis por teste. Não registrar credenciais.
