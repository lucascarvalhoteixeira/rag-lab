# AuditRAG — Roteiro de implantação no AWS CloudShell

Adaptado de Fabiobazacas/rag-lab. Execute os blocos em ordem, na mesma sessão. Se um comando falhar, interrompa a etapa e investigue antes de continuar. Não publique chaves, credenciais, estado Terraform ou a URL do endpoint ativo. Os valores de sucesso descritos são esperados, não medições.

## 1. Preparar o ambiente

No AWS Academy, inicie o laboratório (Start Lab), aguarde o indicador verde, abra AWS, selecione N. Virginia (us-east-1) e abra CloudShell. Gere uma chave no Google AI Studio (https://aistudio.google.com/) e mantenha-a privada.

```bash
cd ~
git clone https://github.com/lucascarvalhoteixeira/rag-lab.git auditrag
cd ~/auditrag
python3 tests/test_offline.py
```

Se a pasta já existir, confirme que é o repositório correto com `git remote -v` antes de atualizar. Não remova uma pasta que contenha estado de um deploy existente. Os testes originais usam serviços simulados e também testam o código do agente não implantado.

Instale Terraform conforme o roteiro original (versão 1.16.4 indicada pelo professor):

```bash
TFV=1.16.4
case "$(uname -m)" in
  x86_64) ARCH=amd64 ;;
  aarch64) ARCH=arm64 ;;
  *) echo 'Arquitetura não prevista; pare aqui.' ;;
esac
mkdir -p ~/bin
curl -fLsS -o /tmp/terraform.zip "https://releases.hashicorp.com/terraform/$TFV/terraform_${TFV}_linux_${ARCH}.zip" && unzip -qo /tmp/terraform.zip -d ~/bin
export PATH="$HOME/bin:$PATH"
terraform version
```

Se a versão indicada não estiver disponível, não prossiga até conferir uma versão publicada e compatível com a exigência `>= 1.5` e com o lock dos provedores.

```bash
export TF_DATA_DIR=/tmp/auditrag-tfdata
export TF_PLUGIN_CACHE_DIR=/tmp/tfcache
mkdir -p "$TF_PLUGIN_CACHE_DIR"
export AWS_DEFAULT_REGION=us-east-1
read -rsp 'Cole a chave Gemini e pressione Enter: ' TF_VAR_gemini_api_key; echo
export TF_VAR_gemini_api_key
aws sts get-caller-identity
aws iam get-role --role-name LabRole --query Role.Arn
```

A chave não aparece no terminal durante a digitação. Confirme que os dois modelos definidos em `variables.tf` estão disponíveis para sua chave. Para conferir sem expor a chave, consulte a API com Python:

```bash
python3 - <<'PY'
import os, json, urllib.request, urllib.error
for model in ('gemini-3.5-flash-lite', 'gemini-embedding-001'):
    req = urllib.request.Request('https://generativelanguage.googleapis.com/v1beta/models/' + model, headers={'x-goog-api-key': os.environ['TF_VAR_gemini_api_key']})
    try:
        with urllib.request.urlopen(req, timeout=15) as r:
            data = json.load(r)
        print(model, data.get('supportedGenerationMethods', []))
    except urllib.error.HTTPError as e:
        print(model, 'HTTP', e.code)
    except urllib.error.URLError:
        print(model, 'falha de conexão')
PY
```

Se houver falha ou o método necessário não estiver disponível, revise o modelo antes do deploy; use o mesmo modelo de embeddings na ingestão e consulta. A consulta de metadados não comprova cota suficiente para gerar conteúdo.

## 2. Criar infraestrutura

```bash
ACCOUNT=$(aws sts get-caller-identity --query Account --output text)
BUCKET="auditrag-docs-$ACCOUNT"
aws s3api create-bucket --region us-east-1 --bucket "$BUCKET"
aws s3api put-public-access-block --bucket "$BUCKET" --public-access-block-configuration BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true
terraform init
terraform validate
terraform plan
```

O plan de uma infraestrutura nova deve mostrar 11 recursos a adicionar; data sources não são contabilizados. Leia o plano antes de seguir. Guarde evidência de texto/tela sem segredos. Se o bucket já existir, não reutilize sem confirmar que pertence ao projeto, na mesma conta e região, sem documentos ou estado de outro ambiente.

```bash
terraform apply
```

Leia o plano apresentado pelo apply e confirme com `yes` somente se estiver correto. Guarde a tela final com a quantidade de recursos criada. A API não exige autenticação no protótipo: mantenha a URL privada e minimize o tempo de exposição.

## 3. Ingestão e consultas

```bash
BUCKET=$(terraform output -raw bucket)
aws s3 cp AuditRAG_Base_e_Testes/docs-auditoria/ "s3://$BUCKET/docs/" --recursive
aws s3 ls "s3://$BUCKET/docs/" --recursive
aws lambda invoke --function-name "$(terraform output -raw ingest_function)" /tmp/auditrag-ingest.json
cat /tmp/auditrag-ingest.json
aws s3 ls "s3://$BUCKET/index.json"
```

Confirme que existem apenas os dois guias em `docs/`; nunca envie os exemplos ou o plano de testes. Verifique `ok`, quantidade de chunks maior que zero e ausência de `ignorados`, `pendentes` e `FunctionError`. Não prossiga com índice parcial. 

```bash
URL=$(terraform output -raw api_url)
curl -sS --max-time 40 -w '\nHTTP %{http_code}\n' -X POST "$URL" -H 'Content-Type: application/json' -d '{"question":"Qual é a finalidade da Declaração de Aplicabilidade (SoA) na ISO/IEC 27001?"}'
```

Esperado: HTTP 200 e resposta coerente, com citações reais no texto `[docs/...#n]`. O campo `sources` indica os trechos recuperados, não comprova por si só a fundamentação da resposta. Execute as demais perguntas do `AuditRAG_Base_e_Testes/plano_testes.md` e avalie cada resposta. Faça uma consulta por vez, respeitando a cota do modelo. Para testar pergunta vazia:

```bash
curl -sS --max-time 40 -w '\nHTTP %{http_code}\n' -X POST "$URL" -H 'Content-Type: application/json' -d '{"question":""}'
aws dynamodb scan --table-name "$(terraform output -raw log_table)"
```

A pergunta vazia deve retornar HTTP 400. No código original preservado, o status do registro pode permanecer `ok` nos retornos antecipados HTTP 400/409: avalie o resultado pelo código HTTP e registre essa limitação. Para cada teste de aceitação guarde JSON, código HTTP, tokens e latência disponíveis, sem credenciais. Registre os resultados observados e a avaliação, não apenas os esperados.

## 4. Custos e evidências

Antes de destruir, salve fora do CloudShell as evidências sanitizadas do plan, apply, ingestão, consultas e logs. Não inclua `terraform.tfstate`, backups, planos binários ou chaves. Anote os modelos efetivos, região, volume mensal assumido, duração Lambda, tamanho do índice, métricas de tokens de geração e demais insumos. Tokens de embeddings não são contabilizados pelo código original; estime separadamente com fonte e premissas, ou marque a medir. Use AWS Pricing Calculator e preços oficiais Gemini; confira Cost Explorer se permitido (não confunda ausência de dados recentes com custo zero). Não mantenha o laboratório ligado apenas para aguardar faturamento.

## 5. Encerramento

Antes do destroy, confirme o bucket de saída e a identidade AWS. Guarde as evidências antes de excluir.

```bash
BUCKET=$(terraform output -raw bucket)
ACCOUNT=$(aws sts get-caller-identity --query Account --output text)
printf 'Bucket do projeto: %s\n' "$BUCKET"
terraform destroy
```

Leia a lista e confirme somente se corresponder aos recursos do AuditRAG. Após destroy bem-sucedido, execute o bloco abaixo somente depois de verificar que o bucket identificado contém exclusivamente os arquivos do projeto.

```bash
if [ -n "$ACCOUNT" ] && [ "$BUCKET" = "auditrag-docs-$ACCOUNT" ]; then
  aws s3 rb "s3://$BUCKET" --force
else
  echo 'Bucket/conta divergente; não exclua.'
fi
```

Confira S3, Lambda, DynamoDB, API Gateway e grupos de logs CloudWatch no console. Salve a evidência do destroy e da exclusão. Encerre o laboratório, revogue a chave dedicada ao projeto no AI Studio e execute `unset TF_VAR_gemini_api_key`. Se a sessão expirar, restaure o PATH, variáveis TF, chave e credenciais da mesma conta, rode `terraform init` e revise o estado antes de retomar. Nunca use `git add .` indiscriminadamente no diretório de deploy.
