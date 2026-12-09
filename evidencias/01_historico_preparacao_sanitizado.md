> Trecho inicial recebido em Markdown. Linhas sensíveis e identificadores mascarados. Inclui tentativas anteriores ao deploy bem-sucedido.

\~ $ cd \~\
&#x20;\~ $ git clone [https://github.com/lucascarvalhoteixeira/rag-lab.git](https://github.com/lucascarvalhoteixeira/rag-lab.git "https://github.com/lucascarvalhoteixeira/rag-lab.git") auditrag\
&#x20;Cloning into 'auditrag'...\
&#x20;remote: Enumerating objects: 94, done.\
&#x20;remote: Counting objects: 100% (94/94), done.\
&#x20;remote: Compressing objects: 100% (68/68), done.\
&#x20;remote: Total 94 (delta 41), reused 52 (delta 20), pack-reused 0 (from 0)\
&#x20;Receiving objects: 100% (94/94), 644.95 KiB | 17.92 MiB/s, done.\
&#x20;Resolving deltas: 100% (41/41), done.\
&#x20;\~ $ cd \~/auditrag\
&#x20;auditrag $ python3 tests/test_offline.py\
&#x20;test_10_pdf_grande_demais_e_ignorado (\_\_main\_\_.Offline.test_10_pdf_grande_demais_e_ignorado) ... {"chunks": 1, "ignorados": [{"arquivo": "docs/enorme.pdf", "motivo": "maior que 10 MB"}]}\
&#x20;ok\
&#x20;test_11_cota_esgotada_no_pdf_nao_derruba_a_ingestao (\_\_main\_\_.Offline.test_11_cota_esgotada_no_pdf_nao_derruba_a_ingestao) ... ok\
&#x20;test_12_transcricao_cortada_avisa_e_nao_vai_para_o_cache (\_\_main\_\_.Offline.test_12_transcricao_cortada_avisa_e_nao_vai_para_o_cache) ... {"chunks": 1, "truncados": ["docs/dudh.pdf"], "tokens_in": 2600, "tokens_out": 40}\
&#x20;ok\
&#x20;test_13_sem_tempo_o_pdf_fica_pendente (\_\_main\_\_.Offline.test_13_sem_tempo_o_pdf_fica_pendente) ... {"chunks": 1, "pendentes": ["docs/dudh.pdf"]}\
&#x20;ok\
&#x20;test_14_agente_faz_duas_buscas_e_junta_as_fontes (\_\_main\_\_.Offline.test_14_agente_faz_duas_buscas_e_junta_as_fontes) ... {"chunks": 3, "transcritos": ["docs/dudh.pdf"], "tokens_in": 2600, "tokens_out": 40}\
&#x20;ok\
&#x20;test_15_agente_pode_responder_sem_buscar (\_\_main\_\_.Offline.test_15_agente_pode_responder_sem_buscar) ... {"chunks": 3, "transcritos": ["docs/dudh.pdf"], "tokens_in": 2600, "tokens_out": 40}\
&#x20;ok\
&#x20;test_16_limite_de_passos_forca_a_resposta_final_sem_ferramenta (\_\_main\_\_.Offline.test_16_limite_de_passos_forca_a_resposta_final_sem_ferramenta) ... {"chunks": 3, "transcritos": ["docs/dudh.pdf"], "tokens_in": 2600, "tokens_out": 40}\
&#x20;ok\
&#x20;test_17_prazo_estourado_pula_a_ferramenta (\_\_main\_\_.Offline.test_17_prazo_estourado_pula_a_ferramenta) ... {"chunks": 3, "transcritos": ["docs/dudh.pdf"], "tokens_in": 2600, "tokens_out": 40}\
&#x20;ok\
&#x20;test_18_agente_limita_buscas_por_rodada (\_\_main\_\_.Offline.test_18_agente_limita_buscas_por_rodada) ... {"chunks": 3, "transcritos": ["docs/dudh.pdf"], "tokens_in": 2600, "tokens_out": 40}\
&#x20;ok\
&#x20;test_19_agente_erros_http (\_\_main\_\_.Offline.test_19_agente_erros_http) ... {"chunks": 3, "transcritos": ["docs/dudh.pdf"], "tokens_in": 2600, "tokens_out": 40}\
&#x20;ok\
&#x20;test_1_sem_indice_devolve_409 (\_\_main\_\_.Offline.test_1_sem_indice_devolve_409) ... ok\
&#x20;test_2_ingestao_sem_documentos (\_\_main\_\_.Offline.test_2_ingestao_sem_documentos) ... ok\
&#x20;test_3_ingestao_e_consulta (\_\_main\_\_.Offline.test_3_ingestao_e_consulta) ... {"chunks": 2}\
&#x20;ok\
&#x20;test_4_pergunta_vazia_devolve_400 (\_\_main\_\_.Offline.test_4_pergunta_vazia_devolve_400) ... ok\
&#x20;test_5_chave_invalida_devolve_502_e_registra (\_\_main\_\_.Offline.test_5_chave_invalida_devolve_502_e_registra) ... {"chunks": 2}\
&#x20;ok\
&#x20;test_6_cota_esgotada_devolve_503 (\_\_main\_\_.Offline.test_6_cota_esgotada_devolve_503) ... {"chunks": 2}\
&#x20;ok\
&#x20;test_7_chunks_grandes_sao_divididos (\_\_main\_\_.Offline.test_7_chunks_grandes_sao_divididos) ... ok\
&#x20;test_8_pdf_e_transcrito_uma_vez_e_fica_em_cache (\_\_main\_\_.Offline.test_8_pdf_e_transcrito_uma_vez_e_fica_em_cache) ... {"chunks": 1, "transcritos": ["docs/dudh.pdf"], "tokens_in": 2600, "tokens_out": 40}\
&#x20;{"chunks": 1}\
&#x20;ok\
&#x20;test_9_pdf_alterado_e_transcrito_de_novo (\_\_main\_\_.Offline.test_9_pdf_alterado_e_transcrito_de_novo) ... {"chunks": 1, "transcritos": ["docs/dudh.pdf"], "tokens_in": 2600, "tokens_out": 40}\
&#x20;{"chunks": 1, "transcritos": ["docs/dudh.pdf"], "tokens_in": 2600, "tokens_out": 40}\
&#x20;ok



\----------------------------------------------------------------------\
&#x20;Ran 19 tests in 0.054s



OK\
&#x20;auditrag $ TFV=1.16.4\
&#x20;auditrag $ case "$(uname -m)" in\
\>   x86_64) ARCH=amd64 ;;\
\>   aarch64) ARCH=arm64 ;;\
\>   \*) echo 'Arquitetura não prevista; pare aqui.' ;;\
\> esac\
&#x20;auditrag $ mkdir -p \~/bin\
&#x20;auditrag $ curl -fLsS -o /tmp/terraform.zip "[https://releases.hashicorp.com/terraform/$TFV/terraform\_${TFV}\_linux\_${ARCH}.zip"](https://releases.hashicorp.com/terraform/$TFV/terraform_$%7BTFV%7D_linux_$%7BARCH%7D.zip%22 "https://releases.hashicorp.com/terraform/$tfv/terraform_$%7btfv%7d_linux_$%7barch%7d.zip%22") && unzip -qo /tmp/terraform.zip -d \~/bin\
&#x20;auditrag $ export PATH="$HOME/bin:$PATH"\
&#x20;auditrag $ terraform version\
&#x20;Terraform v1.16.4\
&#x20;on linux_amd64\
&#x20;\+ provider registry.terraform.io/hashicorp/archive v2.8.1\
&#x20;\+ provider registry.terraform.io/hashicorp/aws v5.100.0



Your version of Terraform is out of date! The latest version\
&#x20;is 1.17.3. You can update by downloading from [https://developer.hashicorp.com/terraform/install](https://developer.hashicorp.com/terraform/install "https://developer.hashicorp.com/terraform/install")\
&#x20;auditrag $ export TF_DATA_DIR=/tmp/auditrag-tfdata\
&#x20;auditrag $ export TF_PLUGIN_CACHE_DIR=/tmp/tfcache\
&#x20;auditrag $ mkdir -p "$TF_PLUGIN_CACHE_DIR"\
&#x20;auditrag $ export AWS_DEFAULT_REGION=us-east-1\
[LINHA SUPRIMIDA: possível credencial ou entrada de segredo]
[LINHA SUPRIMIDA: possível credencial ou entrada de segredo]
&#x20;auditrag $ \
&#x20;auditrag $ python3 - <<'PY'\
\> import os, json, urllib.request, urllib.error\
\> for model in ('gemini-3.5-flash-lite', 'gemini-embedding-001'):\
\>     req = urllib.request.Request('[https://generativelanguage.googleapis.com/v1beta/models/'](https://generativelanguage.googleapis.com/v1beta/models/%27 "https://generativelanguage.googleapis.com/v1beta/models/%27") + model, headers={'x-goog-api-key': os.environ['TF_VAR_gemini_api_key']})\
\>     try:\
\>         with urllib.request.urlopen(req, timeout=15) as r:\
\>             data = json.load(r)\
\>         print(model, data.get('supportedGenerationMethods', []))\
\>     except urllib.error.HTTPError as e:\
\>         print(model, 'HTTP', e.code)\
\>     except urllib.error.URLError:\
\>         print(model, 'falha de conexão')\
\> PY\
&#x20;Traceback (most recent call last):\
&#x20;  File "\<stdin>", line 3, in \<module>\
&#x20;  File "\<frozen os>", line 717, in \_\_getitem\_\_\
&#x20;KeyError: 'TF_VAR_gemini_api_key'\
&#x20;auditrag $ \
&#x20;auditrag $ ACCOUNT=$(aws sts get-caller-identity --query Account --output text)\
&#x20;auditrag $ BUCKET="auditrag-docs-$ACCOUNT"\
&#x20;auditrag $ aws s3api create-bucket --region us-east-1 --bucket "$BUCKET"\
&#x20;{\
&#x20;    "Location": "/auditrag-docs-[CONTA-AWS]",\
&#x20;    "BucketArn": "arn:aws:s3:::auditrag-docs-[CONTA-AWS]"\
&#x20;}\
&#x20;auditrag $ aws s3api put-public-access-block --bucket "$BUCKET" --public-access-block-configuration BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true\
&#x20;auditrag $ terraform init\
&#x20;Initializing the backend...



Initializing provider plugins...\
&#x20;\- Reusing previous version of hashicorp/archive from the dependency lock file\
&#x20;\- Reusing previous version of hashicorp/aws from the dependency lock file\
&#x20;\- Installing hashicorp/archive v2.8.1...\
&#x20;\- Installed hashicorp/archive v2.8.1 (signed by HashiCorp)\
&#x20;\- Installing hashicorp/aws v5.100.0...\
&#x20;\- Installed hashicorp/aws v5.100.0 (signed by HashiCorp)



Terraform has been successfully initialized!



You may now begin working with Terraform. Try running "terraform plan" to see\
&#x20;any changes that are required for your infrastructure. All Terraform commands\
&#x20;should now work.



If you ever set or change modules or backend configuration for Terraform,\
&#x20;rerun this command to reinitialize your working directory. If you forget, other\
&#x20;commands will detect it and remind you to do so if necessary.\
&#x20;auditrag $ terraform validate\
&#x20;Success! The configuration is valid.



auditrag $ terraform plan\
&#x20;var.gemini_api_key\
&#x20;  Chave do Google AI Studio via TF_VAR_gemini_api_key; nunca em arquivo.



  Enter a value:



data.archive_file.code: Reading...\
&#x20;data.archive_file.code: Read complete after 0s [id=33bd4231bff42561d35611b9439aff39ad7ef5eb]\
&#x20;data.aws_caller_identity.current: Reading...\
&#x20;data.aws_iam_role.lab: Reading...\
&#x20;data.aws_caller_identity.current: Read complete after 0s [id=[CONTA-AWS]]\
&#x20;data.aws_s3_bucket.docs: Reading...\
&#x20;data.aws_iam_role.lab: Read complete after 0s [id=LabRole]\
&#x20;data.aws_s3_bucket.docs: Read complete after 0s [id=auditrag-docs-[CONTA-AWS]]



Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with the following symbols:\
&#x20;  + create



Terraform will perform the following actions:



  # aws_apigatewayv2_api.http will be created\
&#x20;  + resource "aws_apigatewayv2_api" "http" {\
&#x20;      + api_endpoint                 = (known after apply)\
&#x20;      + api_key_selection_expression = "$request.header.x-api-key"\
&#x20;      + arn                          = (known after apply)\
&#x20;      + execution_arn                = (known after apply)\
&#x20;      + id                           = (known after apply)\
&#x20;      + ip_address_type              = (known after apply)\
&#x20;      + name                         = "auditrag-api"\
&#x20;      + protocol_type                = "HTTP"\
&#x20;      + route_selection_expression   = "$request.method $request.path"\
&#x20;      + tags_all                     = (known after apply)\
&#x20;    }



  # aws_apigatewayv2_integration.ask will be created\
&#x20;  + resource "aws_apigatewayv2_integration" "ask" {\
&#x20;      + api_id                                    = (known after apply)\
&#x20;      + connection_type                           = "INTERNET"\
&#x20;      + id                                        = (known after apply)\
&#x20;      + integration_response_selection_expression = (known after apply)\
&#x20;      + integration_type                          = "AWS_PROXY"\
&#x20;      + integration_uri                           = (known after apply)\
&#x20;      + payload_format_version                    = "2.0"\
&#x20;      + timeout_milliseconds                      = (known after apply)\
&#x20;    }



  # aws_apigatewayv2_route.ask will be created\
&#x20;  + resource "aws_apigatewayv2_route" "ask" {\
&#x20;      + api_id             = (known after apply)\
&#x20;      + api_key_required   = false\
&#x20;      + authorization_type = "NONE"\
&#x20;      + id                 = (known after apply)\
&#x20;      + route_key          = "POST /ask"\
&#x20;      + target             = (known after apply)\
&#x20;    }



  # aws_apigatewayv2_stage.default will be created\
&#x20;  + resource "aws_apigatewayv2_stage" "default" {\
&#x20;      + api_id        = (known after apply)\
&#x20;      + arn           = (known after apply)\
&#x20;      + auto_deploy   = true\
&#x20;      + deployment_id = (known after apply)\
&#x20;      + execution_arn = (known after apply)\
&#x20;      + id            = (known after apply)\
&#x20;      + invoke_url    = (known after apply)\
&#x20;      + name          = "$default"\
&#x20;      + tags_all      = (known after apply)



      + default_route_settings {\
&#x20;          + data_trace_enabled       = false\
&#x20;          + detailed_metrics_enabled = false\
&#x20;          + logging_level            = (known after apply)\
&#x20;          + throttling_burst_limit   = 5\
&#x20;          + throttling_rate_limit    = 2\
&#x20;        }\
&#x20;    }



  # aws_cloudwatch_log_group.ask will be created\
&#x20;  + resource "aws_cloudwatch_log_group" "ask" {\
&#x20;      + arn               = (known after apply)\
&#x20;      + id                = (known after apply)\
&#x20;      + log_group_class   = (known after apply)\
&#x20;      + name              = "/aws/lambda/auditrag-ask"\
&#x20;      + name_prefix       = (known after apply)\
&#x20;      + retention_in_days = 7\
&#x20;      + skip_destroy      = false\
&#x20;      + tags_all          = (known after apply)\
&#x20;    }



  # aws_cloudwatch_log_group.ingest will be created\
&#x20;  + resource "aws_cloudwatch_log_group" "ingest" {\
&#x20;      + arn               = (known after apply)\
&#x20;      + id                = (known after apply)\
&#x20;      + log_group_class   = (known after apply)\
&#x20;      + name              = "/aws/lambda/auditrag-ingest"\
&#x20;      + name_prefix       = (known after apply)\
&#x20;      + retention_in_days = 7\
&#x20;      + skip_destroy      = false\
&#x20;      + tags_all          = (known after apply)\
&#x20;    }



  # aws_dynamodb_table.log will be created\
&#x20;  + resource "aws_dynamodb_table" "log" {\
&#x20;      + arn              = (known after apply)\
&#x20;      + billing_mode     = "PAY_PER_REQUEST"\
&#x20;      + hash_key         = "request_id"\
&#x20;      + id               = (known after apply)\
&#x20;      + name             = "auditrag-log"\
&#x20;      + read_capacity    = (known after apply)\
&#x20;      + stream_arn       = (known after apply)\
&#x20;      + stream_label     = (known after apply)\
&#x20;      + stream_view_type = (known after apply)\
&#x20;      + tags_all         = (known after apply)\
&#x20;      + write_capacity   = (known after apply)



      + attribute {\
&#x20;          + name = "request_id"\
&#x20;          + type = "S"\
&#x20;        }



      + point_in_time_recovery (known after apply)



      + server_side_encryption (known after apply)



      + ttl (known after apply)\
&#x20;    }



  # aws_lambda_function.ask will be created\
&#x20;  + resource "aws_lambda_function" "ask" {\
&#x20;      + architectures                  = (known after apply)\
&#x20;      + arn                            = (known after apply)\
&#x20;      + code_sha256                    = (known after apply)\
&#x20;      + filename                       = "./build/lambda.zip"\
&#x20;      + function_name                  = "auditrag-ask"\
&#x20;      + handler                        = "ask.handler"\
&#x20;      + id                             = (known after apply)\
&#x20;      + invoke_arn                     = (known after apply)\
&#x20;      + last_modified                  = (known after apply)\
&#x20;      + memory_size                    = 512\
&#x20;      + package_type                   = "Zip"\
&#x20;      + publish                        = false\
&#x20;      + qualified_arn                  = (known after apply)\
&#x20;      + qualified_invoke_arn           = (known after apply)\
&#x20;      + reserved_concurrent_executions = -1\
&#x20;      + role                           = "arn:aws:iam::[CONTA-AWS]:role/LabRole"\
&#x20;      + runtime                        = "python3.12"\
&#x20;      + signing_job_arn                = (known after apply)\
&#x20;      + signing_profile_version_arn    = (known after apply)\
&#x20;      + skip_destroy                   = false\
&#x20;      + source_code_hash               = "INvGmuIoNZepipdmzRixAGXJjTjBcVp7PsdD29O2HxU="\
&#x20;      + source_code_size               = (known after apply)\
&#x20;      + tags_all                       = (known after apply)\
&#x20;      + timeout                        = 30\
&#x20;      + version                        = (known after apply)



      + environment {\
&#x20;          + variables = {\
&#x20;              + "BUCKET"           = "auditrag-docs-[CONTA-AWS]"\
&#x20;              + "EMBED_MODEL"      = "gemini-embedding-001"\
&#x20;              + "GEMINI_API_KEY"   = (sensitive value)\
&#x20;              + "GEMINI_MODEL"     = "gemini-3.5-flash-lite"\
&#x20;              + "LOG_TABLE"        = "auditrag-log"\
&#x20;              + "MAX_OUTPUT_TOKEN" = "512"\
&#x20;              + "TOP_K"            = "4"\
&#x20;            }\
&#x20;        }



      + ephemeral_storage (known after apply)



      + logging_config (known after apply)



      + tracing_config (known after apply)\
&#x20;    }



  # aws_lambda_function.ingest will be created\
&#x20;  + resource "aws_lambda_function" "ingest" {\
&#x20;      + architectures                  = (known after apply)\
&#x20;      + arn                            = (known after apply)\
&#x20;      + code_sha256                    = (known after apply)\
&#x20;      + filename                       = "./build/lambda.zip"\
&#x20;      + function_name                  = "auditrag-ingest"\
&#x20;      + handler                        = "ingest.handler"\
&#x20;      + id                             = (known after apply)\
&#x20;      + invoke_arn                     = (known after apply)\
&#x20;      + last_modified                  = (known after apply)\
&#x20;      + memory_size                    = 512\
&#x20;      + package_type                   = "Zip"\
&#x20;      + publish                        = false\
&#x20;      + qualified_arn                  = (known after apply)\
&#x20;      + qualified_invoke_arn           = (known after apply)\
&#x20;      + reserved_concurrent_executions = -1\
&#x20;      + role                           = "arn:aws:iam::[CONTA-AWS]:role/LabRole"\
&#x20;      + runtime                        = "python3.12"\
&#x20;      + signing_job_arn                = (known after apply)\
&#x20;      + signing_profile_version_arn    = (known after apply)\
&#x20;      + skip_destroy                   = false\
&#x20;      + source_code_hash               = "INvGmuIoNZepipdmzRixAGXJjTjBcVp7PsdD29O2HxU="\
&#x20;      + source_code_size               = (known after apply)\
&#x20;      + tags_all                       = (known after apply)\
&#x20;      + timeout                        = 120\
&#x20;      + version                        = (known after apply)



      + environment {\
&#x20;          + variables = {\
&#x20;              + "BUCKET"           = "auditrag-docs-[CONTA-AWS]"\
&#x20;              + "EMBED_MODEL"      = "gemini-embedding-001"\
&#x20;              + "GEMINI_API_KEY"   = (sensitive value)\
&#x20;              + "GEMINI_MODEL"     = "gemini-3.5-flash-lite"\
&#x20;              + "LOG_TABLE"        = "auditrag-log"\
&#x20;              + "MAX_OUTPUT_TOKEN" = "512"\
&#x20;              + "TOP_K"            = "4"\
&#x20;            }\
&#x20;        }



      + ephemeral_storage (known after apply)



      + logging_config (known after apply)



      + tracing_config (known after apply)\
&#x20;    }



  # aws_lambda_permission.api will be created\
&#x20;  + resource "aws_lambda_permission" "api" {\
&#x20;      + action              = "lambda:InvokeFunction"\
&#x20;      + function_name       = "auditrag-ask"\
&#x20;      + id                  = (known after apply)\
&#x20;      + principal           = "apigateway.amazonaws.com"\
&#x20;      + source_arn          = (known after apply)\
&#x20;      + statement_id        = "AllowApiGateway"\
&#x20;      + statement_id_prefix = (known after apply)\
&#x20;    }



  # aws_s3_bucket_public_access_block.docs will be created\
&#x20;  + resource "aws_s3_bucket_public_access_block" "docs" {\
&#x20;      + block_public_acls       = true\
&#x20;      + block_public_policy     = true\
&#x20;      + bucket                  = "auditrag-docs-[CONTA-AWS]"\
&#x20;      + id                      = (known after apply)\
&#x20;      + ignore_public_acls      = true\
&#x20;      + restrict_public_buckets = true\
&#x20;    }



Plan: 11 to add, 0 to change, 0 to destroy.



Changes to Outputs:\
&#x20;  + api_url         = (known after apply)\
&#x20;  + bucket          = "auditrag-docs-[CONTA-AWS]"\
&#x20;  + ingest_function = "auditrag-ingest"\
&#x20;  + log_table       = "auditrag-log"



──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────



Note: You didn't use the -out option to save this plan, so Terraform can't guarantee to take exactly these actions if you run "terraform apply" now.\
&#x20;auditrag $ \
&#x20;auditrag $ BUCKET=$(terraform output -raw bucket)\
&#x20;auditrag $ aws s3 cp AuditRAG_Base_e_Testes/docs-auditoria/ "s3://$BUCKET/docs/" --recursive\
&#x20;upload failed: AuditRAG_Base_e_Testes/docs-auditoria/cis_controls_v8_1.md to s3:///docs/cis_controls_v8_1.md Parameter validation failed:\
&#x20;Invalid bucket name "": Bucket name must match the regex "^[a-zA-Z0-9.\\-\_]{1,255}$" or be an ARN matching the regex "^arn:(aws).\*:(s3|s3-object-lambda):[a-z\\-0-9]\*:[0-9]{12}:accesspoint[/:][a-zA-Z0-9\\-.]{1,63}$|^arn:(aws).\*:s3-outposts:[a-z\\-0-9]+:[0-9]{12}:outpost[/:][a-zA-Z0-9\\-]{1,63}[/:]accesspoint[/:][a-zA-Z0-9\\-]{1,63}$"\
&#x20;upload failed: AuditRAG_Base_e_Testes/docs-auditoria/iso_27001_27002.md to s3:///docs/iso_27001_27002.md Parameter validation failed:\
&#x20;Invalid bucket name "": Bucket name must match the regex "^[a-zA-Z0-9.\\-\_]{1,255}$" or be an ARN matching the regex "^arn:(aws).\*:(s3|s3-object-lambda):[a-z\\-0-9]\*:[0-9]{12}:accesspoint[/:][a-zA-Z0-9\\-.]{1,63}$|^arn:(aws).\*:s3-outposts:[a-z\\-0-9]+:[0-9]{12}:outpost[/:][a-zA-Z0-9\\-]{1,63}[/:]accesspoint[/:][a-zA-Z0-9\\-]{1,63}$"\
\
&#x20;auditrag $ aws s3 ls "s3://$BUCKET/docs/" --recursive\
&#x20;2026-12-07 23:04:51 auditrag-docs-[CONTA-AWS]\
&#x20;2025-04-16 16:28:16 [BUCKET-ALHEIO]\
&#x20;2026-11-25 00:02:47 rag-lab-docs-[CONTA-AWS]\
&#x20;auditrag $ aws lambda invoke --function-name "$(terraform output -raw ingest_function)" /tmp/auditrag-ingest.json



aws: [ERROR]\: An error occurred (ParamValidation): Parameter validation failed:\
&#x20;Invalid length for parameter FunctionName, value: 0, valid min length: 1\
&#x20;auditrag $ cat /tmp/auditrag-ingest.json\
&#x20;cat: /tmp/auditrag-ingest.json: No such file or directory\
&#x20;auditrag $ aws s3 ls "s3://$BUCKET/index.json"\
&#x20;2026-12-07 23:04:51 auditrag-docs-[CONTA-AWS]\
&#x20;2025-04-16 16:28:16 [BUCKET-ALHEIO]\
&#x20;2026-11-25 00:02:47 rag-lab-docs-[CONTA-AWS]\
&#x20;auditrag $ URL=$(terraform output -raw api_url)\
&#x20;auditrag $ curl -sS --max-time 40 -w '\nHTTP %{http_code}\n' -X POST "$URL" -H 'Content-Type: application/json' -d '{"question":"Qual é a finalidade da Declaração de Aplicabilidade (SoA) na ISO/IEC 27001?"}'\
&#x20;curl: option : blank argument where content is expected\
&#x20;curl: try 'curl --help' for more information\
&#x20;auditrag $ URL=$(terraform output -raw api_url)\
&#x20;auditrag $ curl -sS --max-time 40 -w '\nHTTP %{http_code}\n' -X POST "$URL" -H 'Content-Type: application/json' -d '{"question":"Qual é a finalidade da Declaração de Aplicabilidade (SoA) na ISO/IEC 27001?"}'\
&#x20;curl: option : blank argument where content is expected\
&#x20;curl: try 'curl --help' for more information\
&#x20;auditrag $