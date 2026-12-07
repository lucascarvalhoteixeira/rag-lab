# AuditRAG — Guia de boas práticas de auditoria baseado no CIS Controls v8.1

Versão 1.0 | 07/12/2026 | Material didático autoral para uma organização fictícia.

Este guia apresenta recomendações de auditoria inspiradas em temas selecionados do CIS Critical Security Controls v8.1. Não é uma publicação oficial do CIS, não reproduz seu catálogo integral e não substitui a referência original. Os testes e exemplos de evidência são propostas do AuditRAG. A aplicabilidade das salvaguardas deve considerar o escopo e o Implementation Group (IG) pertinente.

## CIS-01 — Inventário e configuração de ativos

Recomenda-se manter uma relação dos ativos tecnológicos e dos softwares autorizados, identificar itens desconhecidos e definir configurações seguras. O auditor pode comparar o inventário declarado com informações coletadas em ferramentas de descoberta e verificar desvios de configuração.

Referências temáticas: CIS Controls 1, 2 e 4.
Evidências sugeridas: inventário de hardware e software, baselines aprovadas, relatórios de descoberta e exceções.

## CIS-02 — Contas e controle de acesso

Recomenda-se manter inventário de contas, identificar contas sem necessidade de negócio e separar o uso administrativo das atividades cotidianas. Os processos de concessão e retirada de acesso devem acompanhar mudanças no vínculo ou na função. A autenticação multifator (MFA) é uma medida importante para reduzir riscos de credenciais comprometidas, especialmente em acessos administrativos e remotos, observadas as condições da salvaguarda aplicável.

Referências temáticas: CIS Controls 5 e 6; salvaguardas 6.4 (acesso remoto à rede) e 6.5 (acesso administrativo).
Evidências sugeridas: inventário de contas, configurações de MFA, perfis administrativos, chamados de revogação.
Teste sugerido: identificar contas administrativas sem MFA quando a tecnologia oferece suporte e verificar as exceções.

## CIS-03 — Gestão contínua de vulnerabilidades

Recomenda-se estabelecer um processo documentado de gestão de vulnerabilidades, acompanhar falhas conhecidas e planejar a remediação com base no risco. O auditor pode avaliar se atualizações de sistemas operacionais e aplicações são gerenciadas, se varreduras abrangem o escopo definido e se a correção é confirmada após sua execução. A prioridade considera exposição, exploração e impacto no negócio.

Referência temática: CIS Control 7.
Evidências sugeridas: relatórios de varredura, registros de aplicação de patches, backlog de remediação e comprovação de retestes.
Teste sugerido: reconciliar vulnerabilidades identificadas, chamados de tratamento e resultados de nova verificação.

## CIS-04 — Gestão de logs de auditoria

Recomenda-se coletar eventos de segurança relevantes, manter disponibilidade dos registros e revisar ocorrências que indiquem atividade suspeita. O auditor pode avaliar a cobertura das fontes de logs e verificar se a configuração de coleta e retenção atende aos critérios estabelecidos para o ambiente.

Referência temática: CIS Control 8.
Evidências sugeridas: configurações de coleta, registros de autenticação, alertas e documentação de retenção.
Teste sugerido: selecionar sistemas críticos e verificar se seus eventos chegam à plataforma de monitoramento.

## CIS-05 — Recuperação e resposta a incidentes

Recomenda-se manter mecanismos de recuperação dos dados e procedimentos de resposta a incidentes. O auditor deve diferenciar a existência de backups da capacidade demonstrada de restauração. Exercícios e testes documentados ajudam a avaliar se a organização consegue recuperar informações e coordenar a resposta a eventos adversos.

Referências temáticas: CIS Controls 11 e 17.
Evidências sugeridas: relatórios de backup, resultados de restauração, procedimentos de resposta e registros de exercícios.
Teste sugerido: examinar um teste de restauração e verificar seu resultado e o tratamento de falhas identificadas.

## Referências externas

- CIS Critical Security Controls v8.1 — https://www.cisecurity.org/controls/v8-1
- CIS Controls Navigator — https://www.cisecurity.org/controls/cis-controls-navigator
- CIS Controls Assessment Specification — https://www.cisecurity.org/controls/cis-controls-assessment-specification
