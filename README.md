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

Siga `CLOUDSHELL.md` na ordem. O bucket é criado pela CLI e os demais 11 recursos são gerenciados pelo Terraform. Confirme o modelo disponível no Google AI Studio antes de implantar. O deploy e as sete consultas reais devem ser comprovados no AWS Academy; o teste offline não substitui essa evidência.

## Limitações e segurança

Base pequena, índice em memória nas invocações reutilizadas, top-k sem limiar calibrado, fontes recuperadas não são prova de que cada afirmação foi fundamentada. O prompt auxilia, mas não garante correção. A rota HTTP não exige autenticação no protótipo, por isso não divulgue a URL e destrua os recursos após os testes; o limite original de taxa não substitui autenticação. As perguntas e trechos são enviados ao Google. Não utilize dados pessoais ou confidenciais. A chave é fornecida por variável de ambiente e pode constar no estado do Terraform: não compartilhe estado, plano binário, credenciais, telas com segredos ou histórico. Os registros de consulta devem ser revisados antes de serem compartilhados. Uso acadêmico, não produção.
