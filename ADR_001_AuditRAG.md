# ADR-001 — Arquitetura do AuditRAG
Status: decisão proposta para implantação; validação operacional pendente. | 07/12/2026 | Cloud & Cognitive Environments

## 1. Contexto
O AuditRAG é um protótipo acadêmico de consulta a boas práticas de auditoria de TI para uma organização fictícia. Seu objetivo é reduzir o esforço de pesquisa e devolver respostas em português, fundamentadas em trechos identificáveis. Não emite parecer de conformidade nem substitui a consulta à norma oficial.

A base contém exclusivamente dois guias autorais em Markdown: iso_27001_27002.md (ISO/IEC 27001:2022 e 27002:2022) e cis_controls_v8_1.md (CIS Controls v8.1). Sem dados pessoais ou documentos corporativos reais. Os exemplos do laboratório e o plano de testes não são ingeridos.

Restrições: AWS Academy, região us-east-1, LabRole e créditos limitados (saldo a medir); Bedrock indisponível segundo o enunciado; Gemini externo via Google AI Studio. A base pequena permite índice JSON. A divisão local prevista gera 9 trechos (5 ISO e 4 CIS), calculados com o algoritmo de ingest.py; confirmar no deploy.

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

Aceitação: T01–T05 com HTTP 200, conteúdo correto e citações [docs/...#n] que sustentem a resposta; T06–T07 com recusa fundamentada por insuficiência de informação. Meta 7/7, a medir. T08 adicional: pergunta vazia, HTTP 400. Confirmar números de chunks após ingestão; sources lista recuperação, não comprova citação.


## 2. Decisão
Adotar workflow de consulta síncrono, controlado pela própria Lambda Ask. A sequência é previsível: validar entrada, carregar índice (se cache vazio), vetorizar pergunta, ordenar trechos por produto escalar de vetores normalizados, construir prompt, gerar resposta e tentar gravar registro antes de retornar. A ingestão é uma etapa prévia, invocada manualmente pela AWS CLI com espera pela conclusão, não um processo assíncrono implementado.

| Componente / tecnologia | Responsabilidade e configuração |
| --- | --- |
| API Gateway HTTP / POST /ask | Entrada HTTPS; limite configurado 2 req/s, burst 5; sem autenticação no protótipo. |
| Lambda Ask / Python 3.12 | 512 MB, timeout 30 s; top_k=4; limite de saída 512 tokens. |
| Lambda Ingest / Python 3.12 | 512 MB, timeout 120 s; chunks 1.200 caracteres, sobreposição 150; invocação via CLI. |
| Amazon S3 | auditrag-docs-{account_id}; docs/ e index.json; bloqueio de acesso público. Bucket criado por CLI. |
| Gemini API / Google AI Studio | gemini-3.5-flash-lite e gemini-embedding-001; 768 dimensões normalizadas; HTTPS externo. Modelos efetivos a confirmar. |
| DynamoDB / PAY_PER_REQUEST | auditrag-log, chave request_id; pergunta, status, fontes quando recuperadas, tokens de geração quando disponíveis e latência. |
| CloudWatch Logs | Dois grupos de logs Lambda, retenção 7 dias; falha de gravação do registro é impressa. |
| Terraform / AWS CLI / LabRole | Prefixo auditrag; 11 recursos gerenciados previstos; bucket externo ao estado; código empacotado por archive_file. |

Controles implementados: prompt com restrição à base, referência aos trechos, distinção entre normas e recomendações, indicação de insuficiência de informação; limite de saída, throttling, tratamento de GeminiError (429 convertido em HTTP 503; demais em 502). Não há validação automática de citações, limiar de relevância ou retry de aplicação. Não há função ou rota do agente.

## 3. Alternativas descartadas

| Alternativa | Motivo |
| --- | --- |
| Agente /agent | Autonomia e buscas repetidas são desnecessárias para a consulta definida; maior variação de custo e latência. |
| Consulta assíncrona / SQS / Step Functions | Exigiria acompanhamento posterior, fila e/ou orquestrador; fluxo curto e centralizado na Lambda é suficiente para o piloto. |
| EC2 / ECS / banco vetorial dedicado | Mais capacidade operacional e/ou custo para apenas dois documentos; revisar se a escala ou latência exigir. |
| Bedrock / modelo local | Bedrock não disponível no laboratório segundo o enunciado; Gemini é obrigatório. Modelo local exige outra infraestrutura. |


## 4. Consequências
Benefícios esperados: implantação reproduzível, baixa administração de infraestrutura, consulta rastreável e custo variável. Limites: busca linear no índice, dependência externa e tempo de resposta limitado pela Lambda e API. O resultado é um piloto, não uma solução pronta para produção.

### Premissas e medição de custos (USD)

Cenário acadêmico: 10 usuários × 5 consultas/dia × 22 dias úteis = 1.100 consultas/mês (premissa, não uso observado). Uma indexação inicial dos dois guias e nenhuma reindexação mensal no cenário-base; avaliar novamente se houver atualização da base.

| Parcela / insumo | Origem e valor |
| --- | --- |
| AWS — API Gateway e Lambda | 1.100 requisições mensais assumidas; Lambda 512 MB, duração faturável a medir no REPORT. Ingestão inicial separada. |
| AWS — S3, DynamoDB, CloudWatch | Armazenamento de documentos/índice, GETs conforme cache, PUTs de registros, tamanho dos itens e logs a medir. Incluir transferência externa aplicável. |
| AWS — total mensal e inicial | A estimar no AWS Pricing Calculator com região us-east-1 e carga do case. Cost Explorer, se disponível: a medir. |
| Gemini — geração Standard | US$ 0,30 / milhão de tokens de entrada; US$ 2,50 / milhão de tokens de saída (inclui thinking). Fonte oficial Google, 07/12/2026. |
| Gemini — embeddings Standard | US$ 0,15 / milhão de tokens de entrada. Fonte oficial Google, 07/12/2026. Uso de embeddings a medir/estimar. |
| Gemini — uso efetivo | Entrada e saída média, thinking e tokens de embeddings a medir. O código só registra promptTokenCount e candidatesTokenCount; não inclui thinking nem embeddings. |

### Memória de cálculo

C_Gemini por consulta = (0,30 × T_in + 2,50 × T_out_faturável + 0,15 × T_embed) / 1.000.000. T_out_faturável inclui thinking quando aplicável. C_Gemini/mês = 1.100 × C_Gemini por consulta. Indexação inicial: 0,15 × T_embed_documentos / 1.000.000, mais execução AWS de ingestão e operações S3.

Custo recorrente por consulta = (C_AWS_mensal + C_Gemini_mensal) / 1.100. C_AWS_mensal inclui armazenamento, logs e consumo; não há instância, NAT ou banco provisionado por hora no desenho. Não assumir custo fixo ou faturamento zero. Ingestão inicial é one-shot, separada do recorrente.

Valores finais: AWS/mês a medir; Gemini/mês a medir; custo por consulta a medir; ingestão inicial a medir. A faixa gratuita e créditos são condições do laboratório, não preços de produção. Atualizar após testes e anexar exportação da calculadora AWS e fontes de preço.

### Indicadores de aceitação

Meta 7/7 de testes de negócio; latência de ponta a ponta e duração Lambda a medir; 11 recursos Terraform previstos, a confirmar no plan/apply; ausência de recursos remanescentes a verificar após destroy. Nenhum resultado operacional é apresentado como observado.


## 5. Riscos
Riscos previstos na revisão pré-deploy. Ocorrências, impacto financeiro e frequência reais: a medir; registrar falhas efetivamente encontradas durante a implantação. Responsável pela execução e revisão: autor do trabalho.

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
| R09 — Rastreabilidade incompleta | DynamoDB é best effort; falha impressa no CloudWatch. HTTP 400/409 pode deixar status ok; validar pelo HTTP. Tokens de thinking/embedding ausentes; não assumir custo integral. |
| R10 — Índice parcial ou desatualizado | Conferir dois arquivos, chunks e retorno ok. Cache em memória pode manter versão anterior; base estática durante testes; reciclar função se atualizar índice. |
| R11 — Recursos remanescentes | Salvar evidências, terraform destroy, excluir bucket correto por CLI, conferir console e revogar chave. Não depender apenas do encerramento da sessão. |

### Referências e rastreabilidade

Enunciado oficial “Trabalho final: um RAG implantado no AWS Academy”, pp. 1–4; Aula 4, slides 33–36 e 47. Repositório original: github.com/Fabiobazacas/rag-lab. Fork: github.com/lucascarvalhoteixeira/rag-lab. Baseline: pacote AuditRAG_Adaptacao.zip e guias/plano de testes locais. Preços: https://ai.google.dev/gemini-api/docs/pricing (07/12/2026); AWS: https://calculator.aws/. Diagramas C4_Containers e Sequencia_Consulta acompanham o ADR. SHA do commit efetivamente implantado: a registrar.
