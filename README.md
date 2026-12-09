# AuditRAG — Assistente de Auditoria de TI

Trabalho final de Cloud & Cognitive Environments, adaptado do módulo [rag-lab](https://github.com/Fabiobazacas/rag-lab), de Fabio Bazacas Zetola.

O protótipo responde perguntas sobre guias autorais de boas práticas baseados na ISO/IEC 27001:2022, ISO/IEC 27002:2022 e CIS Controls v8.1. Não substitui as normas oficiais nem uma conclusão de auditoria.

## Arquitetura

Workflow síncrono de consulta: API Gateway HTTP → Lambda ask → índice JSON no S3 e Gemini API externa à AWS → resposta com fontes. A Lambda ingest é invocada manualmente pela CLI para construir o índice. DynamoDB registra consultas e CloudWatch mantém logs. O código original de agente permanece para os testes offline, mas não é implantado.

## Repositório

- `AuditRAG_Base_e_Testes/docs-auditoria/`: somente estes dois guias são ingeridos.
- `AuditRAG_Base_e_Testes/plano_testes.md`: sete testes de aceitação e um teste técnico; nunca ingerir este arquivo.
- `lambda/`: código Python, com prompt de consulta adaptado.
- `tests/test_offline.py`: testes originais com serviços simulados.
- `main.tf`, `variables.tf`, `outputs.tf`: infraestrutura de consulta e ingestão.
- `CLOUDSHELL.md`: roteiro adaptado de implantação, validação e encerramento.

## Execução

Siga `CLOUDSHELL.md` na ordem. O bucket é criado pela CLI e os demais 11 recursos são gerenciados pelo Terraform. Confirme o modelo disponível no Google AI Studio antes de implantar. O deploy e as sete consultas reais foram executados no AWS Academy; os testes offline não substituem essa evidência. A infraestrutura foi desprovisionada após a coleta.

## Limitações e segurança

Base pequena, índice em memória nas invocações reutilizadas, top-k sem limiar calibrado, fontes recuperadas não são prova de que cada afirmação foi fundamentada. O prompt auxilia, mas não garante correção. A rota HTTP não exige autenticação no protótipo, por isso não divulgue a URL e destrua os recursos após os testes; o limite original de taxa não substitui autenticação. As perguntas e trechos são enviados ao Google. Não utilize dados pessoais ou confidenciais. A chave é fornecida por variável de ambiente e pode constar no estado do Terraform: não compartilhe estado, plano binário, credenciais, telas com segredos ou histórico. Os registros de consulta devem ser revisados antes de serem compartilhados. Uso acadêmico, não produção.


## Resultados da implantação

19/19 testes offline; 11 recursos implantados; 2 documentos e 9 chunks; 7/7 consultas aprovadas (5 fundamentadas e 2 fora da base); 11 recursos destruídos; bucket excluído. Commit registrado: `56db51095590552f7ab7ab09f3beb6f38b9f8a52`. [Código no commit informado](https://github.com/lucascarvalhoteixeira/rag-lab/tree/56db51095590552f7ab7ab09f3beb6f38b9f8a52).

## Entregáveis e evidências

- [Índice da entrega final e rubrica](ENTREGA_FINAL.md).
- [ADR definitivo](arquitetura/ADR_001_AuditRAG.pdf), [C4](arquitetura/C4_Containers.pdf) e [sequência](arquitetura/Sequencia_Consulta.pdf).
- [19 testes offline e preparação](evidencias/01_historico_preparacao_sanitizado.md); [histórico de implantação e sete consultas](evidencias/02_historico_deploy_consultas_sanitizado.txt); [relatório de testes](evidencias/Relatorio_Testes_e_Evidencias.pdf).
- [Evidência do apply](evidencias/03_tela_apply.png), [ingestão](evidencias/04_tela_ingestao.png), [consulta T01](evidencias/05_tela_consulta_T01.png) e [destroy](evidencias/06_tela_destroy.png).
- [FinOps definitivo](finops/FinOps_AuditRAG.pdf), [AWS Pricing Calculator](finops/AWS_Pricing_Calculator_AuditRAG.pdf) e [memória de cálculo AWS](finops/Memoria_Calculo_AWS.csv).

Para 1.100 consultas/mês, a calculadora oficial exibe US$ 0,00/mês para AWS. A memória independente, antes de franquias e créditos, estima AWS US$ 0,01534083/mês e Gemini US$ 0,69507429/mês, total US$ 0,71041512/mês (US$ 0,000645832 por consulta). As diferenças e limitações estão descritas no FinOps. Não é cobrança efetiva.
