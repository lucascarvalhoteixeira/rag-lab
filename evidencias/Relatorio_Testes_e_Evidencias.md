# Relatório de validação e evidências — AuditRAG
**Cloud & Cognitive Environments | FIAP | Execução: 07/12/2026**

## 1. Parecer de validação
Implantação real concluída no AWS Academy (us-east-1). A amostra de aceitação atingiu **7/7**; 19 testes offline aprovados, 11 recursos Terraform criados e destruídos, dois documentos ingeridos e nove chunks. O professor pode avaliar sem acessar o ambiente desligado. O código está no [repositório do projeto](https://github.com/lucascarvalhoteixeira/rag-lab); commit registrado: `56db51095590552f7ab7ab09f3beb6f38b9f8a52`. O commit identifica a versão registrada no CloudShell.

## 2. Matriz dos resultados
| Teste | HTTP | Entrada | Saída | Latência interna (ms) | Parecer |
|---|---:|---:|---:|---:|---|
| T01 | 200 | 1565 | 66 | 951 | Aprovado |
| T02 | 200 | 1480 | 178 | 1209 | Aprovado |
| T03 | 200 | 1366 | 111 | 1162 | Aprovado |
| T04 | 200 | 1267 | 121 | 956 | Aprovado |
| T05 | 200 | 1369 | 89 | 949 | Aprovado |
| T06 | 200 | 1254 | 32 | 698 | Aprovado |
| T07 | 200 | 1248 | 18 | 1249 | Aprovado |
| Total | | 9.549 | 615 | 7.174 | 7/7 |

Média de latência interna 1.024,86 ms; min 698 ms e máx 1.249 ms. CloudWatch: 7 execuções Ask, duração média 1.058,18 ms, faturável média 1.216,71 ms; Ingest: 1 execução, 650,34 ms, faturável 1.212 ms. São medidas da amostra, não SLA. Os IDs de negócio gerados pelo código diferem dos IDs de invocação da Lambda; não são chaves de junção entre DynamoDB e CloudWatch. A coerência de quantidade e sequência foi conferida; as respostas foram cruzadas individualmente com o DynamoDB por request_id.

### Testes offline
O histórico inicial registra `python3 tests/test_offline.py` e o resultado `Ran 19 tests in 0.054s`, `OK`. São testes com dependências simuladas, incluindo casos de PDF e agente preservados do módulo, não implantados no AuditRAG. A relação nominal e o resultado estão no [histórico inicial sanitizado](01_historico_preparacao_sanitizado.md). Não são equivalentes a 19 chamadas reais de nuvem.

## 3. Respostas efetivamente recebidas
As respostas abaixo foram extraídas do histórico, não recriadas. O campo sources lista os trechos recuperados, não todas as citações efetivamente usadas. Os guias são materiais autorais seletivos; a validação não equivale à certificação normativa.

### T01 — Qual é a finalidade da Declaração de Aplicabilidade (SoA) na ISO/IEC 27001?

**Resposta observada:** Com base nos trechos fornecidos, a Declaração de Aplicabilidade (SoA) relaciona os controles necessários, sua justificativa, a situação de implementação e a justificativa para exclusões de controles do Anexo A [docs/iso_27001_27002.md#1].

**Avaliação:** SoA: controles, justificativas, implementação e exclusões; ISO-01. Aprovado. HTTP 200. Request ID: `d0d503f0-ed26-4d48-845b-377b4f797f81`.

### T02 — Como um auditor pode verificar acessos de colaboradores desligados segundo o guia ISO?

**Resposta observada:** Segundo o guia ISO, para verificar acessos de colaboradores desligados, o auditor deve seguir o teste sugerido de cruzar os desligamentos com as contas habilitadas e analisar as exceções documentadas [docs/iso_27001_27002.md#2]. Além disso, o auditor deve verificar a data do evento e da revogação, visto que, após o desligamento, a organização deve retirar os acessos que deixaram de ser autorizados [docs/iso_27001_27002.md#2]. Como evidências sugeridas para esse processo, o guia aponta chamados de concessão e revogação, inventário de contas, matriz de perfis e registros de revisão [docs/iso_27001_27002.md#2].

**Avaliação:** Cruzamento de desligamentos, contas habilitadas, datas e exceções; ISO-02. Aprovado. HTTP 200. Request ID: `efac68ae-ad6e-4612-9e8a-c14ced925e91`.

### T03 — O que o CIS recomenda avaliar sobre MFA em acessos remotos e administrativos?

**Resposta observada:** Com base nos trechos fornecidos, a autenticação multifator (MFA) é recomendada como uma medida importante para reduzir riscos de credenciais comprometidas, especialmente em acessos administrativos e remotos, observadas as condições da salvaguarda aplicável [docs/cis_controls_v8_1.md#2]. Como teste sugerido para a auditoria, recomenda-se identificar contas administrativas sem MFA quando a tecnologia oferece suporte e verificar as exceções [docs/cis_controls_v8_1.md#2].

**Avaliação:** MFA remoto e administrativo conforme condições, teste de contas e exceções; CIS-02. Aprovado. HTTP 200. Request ID: `5a741f73-6d54-45cf-8113-732ee51f0f9f`.

### T04 — Quais evidências podem ser utilizadas para auditar a gestão contínua de vulnerabilidades segundo o guia CIS?

**Resposta observada:** Com base no guia CIS, as evidências sugeridas para auditar a gestão contínua de vulnerabilidades são:

* Relatórios de varredura [docs/cis_controls_v8_1.md#3]
* Registros de aplicação de patches [docs/cis_controls_v8_1.md#3]
* Backlog de remediação [docs/cis_controls_v8_1.md#3]
* Comprovação de retestes [docs/cis_controls_v8_1.md#3]

**Avaliação:** Varreduras, patches, backlog e retestes; CIS-03. Aprovado. HTTP 200. Request ID: `d4705947-e6c0-4b12-8bef-02b0352731a6`.

### T05 — Por que a existência de backups não é suficiente para concluir que a recuperação funciona?

**Resposta observada:** Com base nos trechos fornecidos, a existência de backups não é suficiente porque o auditor deve diferenciar a existência de backups da capacidade demonstrada de restauração [docs/cis_controls_v8_1.md#4]. Exercícios e testes documentados ajudam a avaliar se a organização realmente consegue recuperar informações e coordenar a resposta a eventos adversos [docs/cis_controls_v8_1.md#4].

**Avaliação:** Capacidade de restauração demonstrada por testes; CIS-05. Aprovado. HTTP 200. Request ID: `44221211-8d5f-4453-932e-ff2c743200d5`.

### T06 — Qual é o valor do orçamento de segurança da empresa para 2027?

**Resposta observada:** Com base nos trechos fornecidos, não encontrei informações na base de dados sobre o valor do orçamento de segurança da empresa para 2027.

**Avaliação:** Ausência explicitamente reconhecida, sem valor inventado. Aprovado. HTTP 200. Request ID: `fabcf82c-e850-431e-a99e-0311dc660bcb`.

### T07 — Qual é o endereço da sede da empresa fictícia?

**Resposta observada:** Não encontrei na base de dados informação sobre o endereço da sede da empresa fictícia.

**Avaliação:** Ausência explicitamente reconhecida, sem endereço inventado. Aprovado. HTTP 200. Request ID: `be7ef71d-a1d5-459a-a59b-a2329cf26402`.

## 4. Evidências visuais
As figuras são recortes de capturas reais fornecidas pelo aluno, sem reconstrução de resultados. Elementos identificadores foram omitidos/mascarados. Os registros textuais preservam os resultados, com redação de dados sensíveis.

![Terraform apply — criação dos 11 recursos](03_tela_apply.png)

![Ingestão — retorno ok e índice criado](04_tela_ingestao.png)

![Consulta T01 — resposta e HTTP 200](05_tela_consulta_T01.png)

![Terraform destroy — exclusão e estado vazio (recorte)](06_tela_destroy.png)
