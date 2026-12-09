# FinOps — AuditRAG
**Estimativa de custo por consulta | USD | us-east-1**

## 1. Base de cálculo
Cenário piloto: 10 usuários × 5 consultas/dia × 22 dias úteis = **1.100 consultas/mês** (premissa). Uma indexação inicial dos dois guias; sem reindexação no mês. Tarifas públicas de referência, sem descontar créditos, franquias ou impostos. Esta memória de cálculo independente usa tarifas pagas de referência. A estimativa oficial AWS foi obtida em 09/12/2026 e integra o pacote como evidência complementar. Nenhum dos documentos representa fatura.

| Insumo medido | Resultado | Evidência |
|---|---:|---|
| Consultas / tokens entrada / saída | 7 / 9.549 / 615 | DynamoDB, histórico |
| Latência média interna | 1.024,86 ms | DynamoDB |
| Duração faturável Ask média | 1.216,71 ms | CloudWatch (8.517 ms / 7) |
| Memória alocada | 512 MB | CloudWatch e Terraform |
| Duração faturável Ingest | 1.212 ms | CloudWatch |
| Documentos e índice | 4.370 + 4.539 + 76.777 = 85.686 bytes | histórico S3 |

## 2. Parcela AWS — recorrente
Premissas não medidas: 1 GET por consulta (conservador; cache reduz); item DynamoDB até 1 KiB (WRUs reais não medidos); 1 KiB de logs/consulta e retenção de 7 dias; 10 KiB de saída internet/consulta (Gemini + resposta HTTP, estimativa). Armazenamento DynamoDB: estoque do primeiro mês, sem TTL; cresce com retenção. Conversão de armazenamento/transferência em GiB (2^30 bytes); preços de tabela por GB. Não há NAT, EC2, capacidade provisionada ou banco cobrado por hora.

| Serviço | Quantidade / unidade | US$/mês |
|---|---|---:|
| API Gateway HTTP | 1.100 chamadas | 0.00110000 |
| Lambda Ask — requisições | 1.100 chamadas | 0.00022000 |
| Lambda Ask — computação | 669.1929 GB-s | 0.01115324 |
| S3 Standard — armazenamento | 0.00007980 GB-mês | 0.00000184 |
| S3 GET | 1.100 GETs (pior caso sem cache) | 0.00044000 |
| DynamoDB — gravação | 1.100 WRUs (1 KB/item) | 0.00068750 |
| DynamoDB — armazenamento | 1.100 × 1 KiB, estoque ao fim do mês | 0.00026226 |
| CloudWatch — ingestão | 1 KiB/consulta | 0.00052452 |
| CloudWatch — retenção | 7/30 do volume mensal; sem compressão | 0.00000734 |
| Transferência internet | 10 KiB/consulta, preço bruto sem franquia | 0.00094414 |
| **Total AWS** | | **0.01534083** |

Tarifas: API HTTP US$ 1/milhão; Lambda x86 US$ 0,20/milhão + US$ 0,0000166667/GB-s; S3 US$ 0,023/GB-mês, GET US$ 0,0004/mil, PUT/LIST US$ 0,005/mil; DynamoDB US$ 0,625/milhão WRUs, US$ 0,125/milhão RRUs e US$ 0,25/GB-mês; CloudWatch Logs US$ 0,50/GB e US$ 0,03/GB-mês; saída internet US$ 0,09/GB na faixa inicial paga. Leitura administrativa ocasional, alarmes, impostos e serviços não utilizados não incluídos; consumo/transferência reais a medir. A tabela estima a saída bruta, mesmo que esteja dentro da franquia.

## 3. Parcela Gemini — recorrente
Tarifa Standard paga: gemini-3.5-flash-lite, US$ 0,30 por milhão de tokens de entrada e US$ 2,50 por milhão de saída (inclui thinking); gemini-embedding-001, US$ 0,15 por milhão de tokens de entrada. Tarifa de referência consultada em 09/12/2026. O código não mede thinking nem tokens de embeddings; não confundir saída registrada com toda saída faturável.

- Entrada média: 9.549 / 7 = 1.364,142857 tokens.
- Saída média registrada: 615 / 7 = 87,857143 tokens.
- Geração observada na amostra: (9.549 × 0,30 + 615 × 2,50) / 1.000.000 = US$ 0,0044022 (estimativa pela tarifa paga).
- Geração mensal: 1.100 × 0.000628886 = US$ 0.69177429.
- Embeddings de consulta: premissa de 20 tokens/consulta, não medidos. 1.100 × 20 × 0,15 / 1.000.000 = US$ 0.00330000.
- Thinking: a medir. Cenário-base não inclui thinking não registrado; cenário de sensibilidade com 100 tokens adicionais/consulta soma US$ 0,275/mês.

| Resultado recorrente | US$/mês | US$/consulta |
|---|---:|---:|
| AWS | 0.01534083 | 0.000013946 |
| Gemini (geração + embeddings estimados) | 0.69507429 | 0.000631886 |
| **Total base** | **0.71041512** | **0.000645832** |
| Total com 100 tokens de thinking extras por consulta | 0.98541512 | 0.000895832 |

## 4. One-shot — ingestão inicial
AWS: 1 execução de 512 MB por 1,212 s faturável, 4 operações PUT/LIST (2 documentos, índice e listagem), 2 GETs, 1 KiB de log assumido; custo bruto aproximado **US$ 0.00003158**. Operações administrativas adicionais não medidas. Gemini: premissa de 2.500 tokens para os 9 trechos, baseada em ~10 mil caracteres com sobreposição e aproximação de 4 caracteres/token; **US$ 0.00037500**. Total inicial aproximado US$ 0.00040658, separado do recorrente. A quantidade real de tokens da indexação permanece a medir.

## 5. Estimativa oficial AWS e reconciliação
A precificação na AWS Pricing Calculator foi realizada em 09/12/2026, para a região US East (N. Virginia), com carga de 1.100 consultas mensais. A evidência original, salva por impressão da página da calculadora, consta em [AWS_Pricing_Calculator_AuditRAG.pdf](AWS_Pricing_Calculator_AuditRAG.pdf), 2 páginas. [Estimativa compartilhada, conforme URL do PDF](https://calculator.aws/#/estimate?utm_source=chatgpt.com&id=e3fc6331e529661d9e9ed50afbc3b002b0ba39d5).

| Serviço | AWS Pricing Calculator (USD/mês) | Memória bruta (USD/mês) |
|---|---:|---:|
| Lambda (requisições e computação) | 0,00 | 0,01137324 |
| API Gateway HTTP | 0,00 | 0,00110000 |
| Amazon S3 | 0,00 | 0,00044184 |
| DynamoDB | 0,00 | 0,00094976 |
| CloudWatch Logs | 0,00 | 0,00053186 |
| Transferência internet | Não parametrizada | 0,00094414 |
| **Total AWS** | **0,00** | **0,01534083** |

O PDF apresenta custo inicial, mensal e anual de US$ 0,00. Cabe mencionar que a calculadora apresenta valores com duas casas decimais e pode aplicar franquias específicas de serviço. O baixo volume, o arredondamento e as limitações de parametrização explicam a possibilidade de divergência; o PDF não permite decompor ou atribuir a diferença exclusivamente a uma franquia. A parcela Lambda bruta supera meio centavo, portanto o arredondamento sozinho não explica todos os resultados. Não se trata de comprovação de custo efetivo zero.

### Parâmetros de referência e alcance da comprovação
| Serviço | Parâmetros da memória / configuração de referência | Evidência no PDF |
|---|---|---|
| Lambda | x86, 1.100 invocações/mês, 512 MB de RAM, 1.217 ms (média faturável arredondada) | x86, 1.100 invocações e 512 MB de armazenamento temporário; RAM e duração não aparecem no resumo exportado. |
| API Gateway | HTTP API, 1.100 chamadas/mês | HTTP API, 1.100 solicitações/mês; tamanho padrão de 34 KB, não medido. |
| S3 | Standard, 0,0000798 GB, 1.100 GETs/mês | Serviço e região presentes; consumo não detalhado no PDF. |
| DynamoDB | Standard on-demand, 1.100 gravações de até 1 KiB, 0 leituras da aplicação, 0,00105 GB | Serviço e região presentes; consumo não detalhado no PDF. |
| CloudWatch | 0,00105 GB ingeridos; retenção de 7 dias; 0,000245 GB-mês | Ingestão de 0,00105 GB; armazenamento exato não detalhado. |
| Transferência | 0,01049 GB/mês, sem duplicação | Campo fracionário não aceito na configuração; incluído na memória independente. |

A estimativa oficial representa os cinco serviços AWS, sem o Gemini. Para não subestimar a ordem de grandeza em um ambiente corporativo, mantém-se a memória bruta sem franquias, incluindo o consumo não parametrizado na ferramenta. A soma com Gemini (US$ 0,69507429/mês) resulta em US$ 0,71041512/mês no cenário bruto. A soma ilustrativa com o total AWS exibido de US$ 0,00 resulta em aproximadamente US$ 0,70/mês, mas usa a precisão de exibição da calculadora e não deve ser interpretada como tarifa efetiva zero para AWS. O valor de referência por consulta da entrega é US$ 0,000645832, antes de créditos, franquias e impostos. A indexação inicial está segregada na seção 4.

**Custo efetivamente debitado / Cost Explorer:** a medir (não foi disponibilizado extrato de faturamento). A estimativa é concluída para o cenário acadêmico; a ausência do extrato limita a comparação com cobrança real, sem invalidar a projeção. Os tokens de embeddings e thinking não foram medidos integralmente, conforme explicitado nas seções anteriores.
