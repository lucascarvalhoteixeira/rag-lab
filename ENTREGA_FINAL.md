# AuditRAG — Entrega final
**FIAP | Cloud & Cognitive Environments | Execução: 07/12/2026**

Assistente de Auditoria de TI com RAG, utilizando guias autorais baseados em ISO/IEC 27001, 27002 e CIS Controls v8.1. Workflow síncrono; AWS Academy e Gemini. A solução foi implantada, testada e desprovisionada.

## Acesso aos entregáveis

| Critério | Peso | Local |
|---|---:|---|
| ADR | 25% | [ADR definitivo](arquitetura/ADR_001_AuditRAG.pdf) / [Markdown](arquitetura/ADR_001_AuditRAG.md) |
| Diagramas | 20% | [C4](arquitetura/C4_Containers.pdf) e [sequência](arquitetura/Sequencia_Consulta.pdf) |
| Terraform | 25% | [Código no GitHub, commit registrado](https://github.com/lucascarvalhoteixeira/rag-lab/tree/56db51095590552f7ab7ab09f3beb6f38b9f8a52); main.tf, variables.tf, outputs.tf, lambda/ e CLOUDSHELL.md |
| Evidências | 15% | [Relatório](evidencias/Relatorio_Testes_e_Evidencias.pdf), [histórico de preparação](evidencias/01_historico_preparacao_sanitizado.md), [histórico do deploy](evidencias/02_historico_deploy_consultas_sanitizado.txt), [apply](evidencias/03_tela_apply.png), [consulta](evidencias/05_tela_consulta_T01.png), [destroy](evidencias/06_tela_destroy.png) |
| Custo | 15% | [FinOps](finops/FinOps_AuditRAG.pdf), [precificação oficial AWS](finops/AWS_Pricing_Calculator_AuditRAG.pdf), [memória de cálculo](finops/Memoria_Calculo_AWS.csv) |

## Resultados da implantação
- 19/19 testes offline; 11 recursos implantados; 2 documentos e 9 chunks; 7/7 consultas aprovadas (5 fundamentadas e 2 fora da base); 11 recursos destruídos; bucket excluído.
- Commit registrado: `56db51095590552f7ab7ab09f3beb6f38b9f8a52` ([commit](https://github.com/lucascarvalhoteixeira/rag-lab/commit/56db51095590552f7ab7ab09f3beb6f38b9f8a52)).
- Estimativa de 1.100 consultas/mês: calculadora AWS exibe US$ 0,00/mês; memória bruta independente AWS US$ 0,01534083/mês, Gemini US$ 0,69507429/mês, total US$ 0,71041512/mês e US$ 0,000645832/consulta. Valores estimados, não faturamento. A comparação e as limitações estão no FinOps.
- [Respostas T01–T07](evidencias/07_respostas_T01_T07.json), [DynamoDB](evidencias/dynamodb.json), [CloudWatch Ask](evidencias/cloudwatch_ask.json), [CloudWatch Ingest](evidencias/cloudwatch_ingest.json) e [ingestão](evidencias/auditrag-ingest.json).

## Reprodução e distribuição
Este pacote de documentação complementa o [repositório GitHub](https://github.com/lucascarvalhoteixeira/rag-lab), que contém o código Terraform, Python, os testes e o roteiro CLOUDSHELL.md. O laboratório está desprovisionado; não é necessário endpoint ativo para a correção. Use chave própria/autorizada para reprodução. Base de conhecimento e plano pré-deploy estão em AuditRAG_Base_e_Testes/ no repositório; não ingerir evidências nem o plano. A versão de código registrada permanece identificada pelo SHA, mesmo após novos commits documentais.

## Observações de execução e segurança
O extrato do faturamento efetivo (Cost Explorer), a confirmação administrativa do encerramento da sessão e a revogação da chave anteriormente exposta não foram disponibilizados. A exclusão dos recursos Terraform e do bucket está comprovada. O teste complementar T08 foi validado offline, sem comprovação de chamada ao vivo; não integra os sete testes exigidos. A estimativa da calculadora foi realizada e está incorporada; a memória bruta informa os parâmetros não explicitados ou não aceitos na ferramenta. Nunca publicar credenciais, estado ou planos binários do Terraform. O PDF AWS foi preservado sem alteração do arquivo recebido.

## Integridade
[SHA256SUMS.txt](SHA256SUMS.txt) registra os hashes dos arquivos deste pacote (exceto o próprio manifesto).
