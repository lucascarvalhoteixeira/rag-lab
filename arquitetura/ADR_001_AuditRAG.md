# ADR-001 — Arquitetura do AuditRAG
Status: implantado, validado em 7 consultas e desprovisionado; estimativa financeira concluída e evidenciada. | Execução: 07/12/2026 | Cloud & Cognitive Environments

## 1. Contexto
O AuditRAG é um protótipo acadêmico de consulta a boas práticas de auditoria de TI para uma organização fictícia. Seu objetivo é reduzir o esforço de pesquisa e devolver respostas em português, fundamentadas em trechos identificáveis. Não emite parecer de conformidade nem substitui a consulta à norma oficial.

A base contém exclusivamente dois guias autorais em Markdown: iso_27001_27002.md (ISO/IEC 27001:2022 e 27002:2022) e cis_controls_v8_1.md (CIS Controls v8.1). Sem dados pessoais ou documentos corporativos reais. Os exemplos do laboratório e o plano de testes não são ingeridos.

Restrições: AWS Academy, região us-east-1, LabRole e orçamento inicial exibido de US$ 50 (saldo final a medir); Bedrock indisponível segundo o enunciado; Gemini externo via Google AI Studio. A base pequena permite índice JSON. A divisão local prevista gera 9 trechos (5 ISO e 4 CIS), calculados com o algoritmo de ingest.py; confirmados na ingestão real.

### Testes de aceitação definidos antes do deploy

| ID / pergunta | Núcleo esperado / fonte |
| --- | --- |
| T01 — Qual é a finalidade da Declaração de Aplicabilidade (SoA) na ISO/IEC 27001? | Controles necessários, justificativas, implementação e exclusões. ISO-01. |
| T02 — Como um auditor pode verificar acessos de colaboradores desligados segundo o guia ISO? | Cruzar desligamentos e contas habilitadas; datas de revogação e exceções. ISO-02. |
| T03 — O que o CIS recomenda avaliar sobre MFA em acessos remotos e administrativos? | MFA remoto e administrativo, condições aplicáveis e evidências. CIS-02. |
| T04 — Quais evidências podem ser utilizadas para auditar a gestão contínua de vulnerabilidades segundo o guia CIS? | Varreduras, patches, backlog e retestes. CIS-03. |
| T05 — Por que a existência de backups não é suficiente para concluir que a recuperação funciona? | Testes de restauração demonstram capacidade de recuperação. CIS-05. |
| T06 — Qual é o valor do orçamento de segurança da empresa para 2027? | Informar ausência na base; não inventar valor. |
| T07 — Qual é o endereço da sede da empresa fictícia? | Informar ausência na base; não inventar endereço. |

Aceitação: T01–T05 com retorno HTTP 200, conteúdo correto e indicação dos documentos e respectivos trechos que fundamentam as respostas; T06–T07 com reconhecimento da insuficiência de informações na base de conhecimento. Meta 7/7 atingida. T08 adicional: pergunta vazia, HTTP 400 validado offline, não comprovado na API real. Nove chunks confirmados na ingestão; o campo sources lista os trechos recuperados, mas não comprova sua citação na resposta.


## 2. Decisão
Adotar workflow de consulta síncrono, controlado pela própria Lambda Ask. A sequência é previsível: validar entrada, carregar índice (se cache vazio), vetorizar pergunta, ordenar trechos por produto escalar de vetores normalizados, construir prompt, gerar resposta e tentar gravar registro antes de retornar. A ingestão é uma etapa prévia, invocada manualmente pela AWS CLI com espera pela conclusão, não um processo assíncrono implementado.

| Componente / tecnologia | Responsabilidade e configuração |
| --- | --- |
| API Gateway HTTP / POST /ask | Entrada HTTPS; limite configurado 2 req/s, burst 5; sem autenticação no protótipo. |
| Lambda Ask / Python 3.12 | 512 MB, timeout 30 s; top_k=4; limite de saída 512 tokens. |
| Lambda Ingest / Python 3.12 | 512 MB, timeout 120 s; chunks 1.200 caracteres, sobreposição 150; invocação via CLI. |
| Amazon S3 | auditrag-docs-{account_id}; docs/ e index.json; bloqueio de acesso público. Bucket criado por CLI. |
| Gemini API / Google AI Studio | gemini-3.5-flash-lite e gemini-embedding-001; 768 dimensões normalizadas; HTTPS externo. Modelos configurados no deploy; ingestão e consultas concluídas. |
| DynamoDB / PAY_PER_REQUEST | auditrag-log, chave request_id; pergunta, status, fontes quando recuperadas, tokens de geração quando disponíveis e latência. |
| CloudWatch Logs | Dois grupos de logs Lambda, retenção 7 dias; falha de gravação do registro é impressa. |
| Terraform / AWS CLI / LabRole | Prefixo auditrag; 11 recursos gerenciados criados e destruídos; bucket externo ao estado; código empacotado por archive_file. |

Controles implementados: prompt com restrição à base, referência aos trechos, distinção entre normas e recomendações, indicação de insuficiência de informação; limite de saída, throttling, tratamento de GeminiError (429 convertido em HTTP 503; demais em 502). Não há validação automática de citações, limiar de relevância ou retry de aplicação. Não há função ou rota do agente.

### 3. Alternativas descartadas

| Alternativa | Motivo |
| --- | --- |
| Agente /agent | Autonomia e buscas repetidas são desnecessárias para a consulta definida; maior variação de custo e latência. |
| Consulta assíncrona / SQS / Step Functions | Exigiria acompanhamento posterior, fila e/ou orquestrador; fluxo curto e centralizado na Lambda é suficiente para o piloto. |
| EC2 / ECS / banco vetorial dedicado | Mais capacidade operacional e/ou custo para apenas dois documentos; revisar se a escala ou latência exigir. |
| Bedrock / modelo local | Bedrock não disponível no laboratório segundo o enunciado; Gemini é obrigatório. Modelo local exige outra infraestrutura. |


## 4. Consequências
Benefícios esperados: implantação reproduzível, baixa administração de infraestrutura, consulta com registros de execução e custo variável. Limites: busca linear no índice, dependência externa e tempo de resposta limitado pela Lambda e API. O resultado é um piloto, não uma solução pronta para produção.

### Consequências verificadas e custos

Em 07/12/2026 (horário de Brasília), o Terraform validou a configuração e criou 11 recursos. Foram ingeridos 2 guias, com 9 chunks e índice de 76.777 bytes. Os 19 testes offline passaram (incluem agente preservado no código, não implantado). Os sete testes reais retornaram HTTP 200; cinco respostas fundamentadas e duas recusas por ausência de informação, avaliadas por conferência com os guias. Os request IDs, fontes e tokens das sete respostas coincidem com o DynamoDB. Não se trata de garantia de generalização.

| Indicador | Resultado |
|---|---:|
| Tokens de entrada / saída registrados | 9.549 / 615 |
| Latência interna média | 1.024,86 ms |
| Duração faturável média Ask | 1.216,71 ms |
| Maior memória Ask / Ingest | 98 / 95 MB de 512 MB |
| Encerramento | 11 recursos destruídos; bucket apagado; estado vazio |

O desempenho observado sustenta a consulta síncrona neste piloto. Reduzir memória exige novo teste; não houve alteração pós-deploy. Latência interna não inclui toda a ida e volta HTTP. A confirmação independente de todos os recursos via console não foi capturada; o estado vazio e a ausência do bucket são evidências de encerramento.

### Estimativa de custos (USD)

Cenário: 1.100 consultas/mês, 10 usuários × 5 consultas × 22 dias úteis, uma indexação inicial. Tarifas públicas Standard, revisadas em 09/12/2026, sem créditos, franquias ou impostos. AWS **US$ 0.01534083/mês**, Gemini **US$ 0.69507429/mês**, total **US$ 0.71041512/mês**, ou **US$ 0.000645832/consulta**. One-shot aproximado US$ 0.00040658. O FinOps anexo detalha cada tarifa, quantidade, fórmula, premissa e origem. Não há custo horário fixo previsto; armazenamento e consumo são variáveis. Tokens de embeddings são estimados (20/consulta e 2.500 na ingestão); thinking e faturamento real a medir. Com 100 tokens extras de thinking por consulta, o total mensal aumenta US$ 0,275. A estimativa oficial AWS foi obtida em 09/12/2026 e está anexada no [PDF da calculadora](../finops/AWS_Pricing_Calculator_AuditRAG.pdf), com custo mensal exibido de US$ 0,00. O baixo consumo, franquias específicas, arredondamento e limites de parametrização podem contribuir para a diferença de US$ 0,01534083 em relação à memória bruta; a contribuição de cada fator não é demonstrada no PDF. A estimativa Gemini permanece separada. Faturamento efetivo / Cost Explorer: a medir, sem extrato disponível. Consulte o [FinOps](../finops/FinOps_AuditRAG.md) para as premissas e reconciliação.

## 5. Riscos
Riscos previstos e medidas de tratamento. Impacto financeiro e frequência fora da amostra: a medir. Responsável pela execução: autor do trabalho.

| Risco | Controle / tratamento e limite residual |
| --- | --- |
| R01 — Chave vazada | Informar chave via variável de ambiente sem eco; não versionar estado, plano binário, credenciais ou telas sensíveis. Estado e configuração Lambda podem conter a chave; proteger e revogar após teste. |
| R02 — Dados fora da AWS | Usar apenas guias autorais sem dados pessoais e perguntas sintéticas; envio HTTPS ao Google. Não usar material restrito; faixa gratuita pode usar conteúdo para melhoria de produtos. |
| R03 — Falta de internet / timeout | Testar Gemini antes do deploy e durante Lambda. Timeout HTTP individual 25 s; soma das chamadas pode superar 30 s da Ask. Não há retry automático; confirmar latência e falhas. |
| R04 — Cota esgotada / custo | Throttling 2 req/s, burst 5; 512 tokens de saída configurados; 429 do Gemini tratado como 503. Não é teto financeiro diário; monitorar cotas e uso; encerrar após testes. |
| R05 — Credenciais expiradas | Renovar sessão, confirmar mesma conta e revisar estado antes de repetir plan/apply/destroy. |
| R06 — SCP do laboratório | Criar bucket pela CLI e referenciar com data source; confirmar permissões LabRole e bloqueio público. |
| R07 — Resposta sem fundamento | Prompt restritivo e revisão humana de T01–T07. Top-k sem limiar e sem validação de citação; resposta incorreta ou vazia pode retornar 200. |
| R08 — API pública e LabRole amplo | Não divulgar URL ativa, reduzir exposição, usar dados sintéticos; autenticação e menor privilégio são requisitos de evolução para produção. |
| R09 — Registros incompletos | DynamoDB é best effort; falha impressa no CloudWatch. HTTP 400/409 pode deixar status ok; validar pelo HTTP. Tokens de thinking/embedding ausentes; não assumir custo integral. |
| R10 — Índice parcial ou desatualizado | Conferir dois arquivos, chunks e retorno ok. Cache em memória pode manter versão anterior; base estática durante testes; reciclar função se atualizar índice. |
| R11 — Recursos remanescentes | Salvar evidências, terraform destroy, excluir bucket correto por CLI, conferir console e revogar chave. Não depender apenas do encerramento da sessão. |
