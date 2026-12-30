# NorteGest Serviços 4.2 — Requisitos v1.2 (14/12/2026)

Cenário fictício. [EXISTENTE] fato informado · [PROPOSTO] sugestão · [A VALIDAR] a confirmar.

## Controle do documento

| Versão | Data | Descrição |
|---|---|---|
| 1.0 | 14/12/2026 | Baseline inicial de requisitos e contexto operacional. |
| 1.1 | 14/12/2026 | Revisão de escopo, prioridades, vigência por data de execução, medição parcial, aditivos, custos, competências, permissões, fluxos e critérios de aceite. |
| 1.2 | 14/12/2026 | Orçamento e validação interna da medição na Fase 1; separação entre o que já existe e o que é proposto; requisitos não funcionais com fase, metas e LGPD. |

## 1. Objetivo e contexto

[EXISTENTE] A EletroVértice Indústria e Serviços S.A. possui operação na unidade de Belém/PA, com aproximadamente 190 colaboradores, dos quais 113 atuam em engenharia e serviços. A unidade não integra o escopo de implantação do Protheus; utiliza o sistema próprio NorteGest Serviços 4.2, com banco de dados separado e sem integração automática com os sistemas da matriz.

[EXISTENTE] O NorteGest é utilizado para apoiar contratos de manutenção, ordens de serviço, equipes externas, materiais utilizados, medições de contratos públicos, apontamento de horas, despesas e relatórios operacionais. O sistema não realiza folha de pagamento, contabilidade, escrituração fiscal nem emissão de notas fiscais.

[EXISTENTE] A folha é processada por prestador externo. A emissão e a escrituração fiscal são realizadas em ferramenta distinta, identificada como FiscoNorte Local 1.0. A troca de informações com a matriz ocorre por documentos e arquivos PDF, CSV ou XLSX, enviados por e-mail ou repositório corporativo.

[PROPOSTO] Este documento define uma referência funcional para avaliar e evoluir o sistema existente. Não representa implantação de nova versão, migração de dados, substituição do NorteGest pelo Protheus ou desenvolvimento de integração automática.

[A VALIDAR] A expressão “controla medições” descreve uma capacidade geral atualmente atribuída ao NorteGest. Ao mesmo tempo, foi informado que medições são preparadas em planilhas e recebem aceite manual do cliente. É necessário identificar precisamente quais etapas já são executadas no sistema e quais permanecem fora dele ou são complementadas por planilhas, documentos e controles paralelos.

### 1.1 Objetivos e indicadores

[PROPOSTO] Os objetivos abaixo devem ser acompanhados por indicadores, com linha de base levantada antes da definição de metas numéricas. Não se presume que as metas já estejam aprovadas.

- Rastrear o ciclo contrato → ordem de serviço → execução → medição → custo → evidências.

- Permitir demonstrar, por amostragem, que cada item medido está associado ao item, à quantidade e ao preço contratual aplicável.

- Garantir que somente despesas aprovadas componham o custo realizado.

- Registrar quantitativos medidos, aceitos e glosados, com justificativas e documentos associados.

- Consolidar custos por contrato, ordem de serviço, centro de custo e competência.

- Reduzir dependência de planilhas paralelas e o tempo entre execução e comparação do custo com o orçamento.

[A VALIDAR] Definir linha de base, fórmula, responsável, periodicidade e metas percentuais para redução de planilhas e do tempo de apuração de custos.

## 2. Escopo

### 2.0 Capacidades atuais do sistema

[EXISTENTE] Capacidades informadas sobre o NorteGest 4.2. [A VALIDAR] O detalhe de cada uma (campos, regras, telas) ainda precisa ser levantado.

| Capacidade atual | Requisitos que a detalham ou ampliam |
|---|---|
| Contratos de manutenção | RF-001 |
| Ordens de serviço | RF-006 |
| Equipes externas | RF-006 |
| Materiais utilizados | RF-011 |
| Medições de contratos públicos | RF-014 |
| Apontamento de horas | RF-009 |
| Despesas | RF-012 |
| Relatórios operacionais | RF-039, RF-047 |

### 2.1 Dentro do escopo

- [PROPOSTO] Cadastro e manutenção de contratos, itens, preços, vigências e aditivos.

- [PROPOSTO] Orçamento por contrato, com versão, aprovação e comparação com o custo realizado.

- [PROPOSTO] Ordens de serviço vinculadas a contratos, atividades, responsáveis, SLA aplicável e cancelamento controlado.

- [PROPOSTO] Apontamento de horas por colaborador, função, atividade, OS, contrato, competência e centro de custo.

- [PROPOSTO] Registro de materiais utilizados e despesas, com aprovação e vínculo à execução.

- [PROPOSTO] Medições por item contratual, com quantitativos medidos, aceitos, glosados e pendentes.

- [PROPOSTO] Repositório documental vinculado aos registros, com classificação, versão e histórico.

- [PROPOSTO] Apuração e fechamento de custos por competência, contrato, OS e centro de custo.

- [PROPOSTO] Operação offline para apontamentos, sincronização controlada e resolução de conflitos.

- [PROPOSTO] Aprovações por alçada, substituição, devolução e trilha de auditoria.

- [PROPOSTO] Exportação manual de pacotes de informação para matriz, área fiscal e prestador de folha.

### 2.2 Fora do escopo

- [EXISTENTE] Folha de pagamento e cálculo de remuneração; executados por prestador externo.

- [EXISTENTE] Emissão de nota fiscal e escrituração fiscal; executadas fora do NorteGest, no contexto informado por meio do FiscoNorte Local 1.0.

- [PROPOSTO] Integração automática entre NorteGest, Protheus, FiscoNorte ou sistema do prestador de folha.

- [PROPOSTO] Acesso direto de clientes ao NorteGest.

- [PROPOSTO] Assinatura eletrônica nativa, busca textual no conteúdo de documentos e editor visual de fluxos.

- [PROPOSTO] Migração de dados ou implantação de uma nova versão do NorteGest.

- [PROPOSTO] Desenvolvimento de código, consultas SQL ou especificação de telas nesta etapa.

## 3. Premissas e convenções

- [EXISTENTE] O NorteGest Serviços 4.2 já está em uso; não foi informada necessidade de migração.

- [EXISTENTE] A unidade de Belém permanece fora do Protheus.

- [EXISTENTE] A troca com a matriz é documental e baseada em arquivos, sem integração automática.

- [PROPOSTO] Todos os registros de custos da unidade devem utilizar exclusivamente um dos 13 centros de custo listados na seção 10.

- [PROPOSTO] Toda alteração relevante deve manter autor, data/hora, motivo e histórico anterior.

- [A VALIDAR] Responsáveis por cada processo, perfis de usuário, alçadas, substitutos, parâmetros de SLA e política de retenção documental.

- [A VALIDAR] Política de execução de serviços fora da vigência, inclusive tratamento de aditivo retroativo.

- [A VALIDAR] Regras de valoração de materiais e vigência dos custos padrão por função.

MoSCoW: Must = indispensável à primeira entrega do controle mínimo; Should = melhoria relevante para fase posterior; Could = conveniência ou refinamento; Won’t = fora desta versão/escopo. A classificação é [PROPOSTO] e deve ser confirmada no planejamento.

## 4. Perfis e segregação de funções

[PROPOSTO] Os perfis abaixo são papéis funcionais de referência, não uma afirmação sobre os perfis já cadastrados no sistema.

| Perfil | Responsabilidades principais |
|---|---|
| Solicitante / atendimento | Solicitar OS, registrar demanda e acompanhar pendências; não aprovar o próprio lançamento. |
| Responsável operacional | Planejar e acompanhar execução, validar apontamentos operacionais e evidências. |
| Executor / equipe externa | Registrar horas, atividades, materiais e evidências permitidas; corrigir registros offline antes da sincronização. |
| Medição | Preparar medição por item contratual, responder a glosas e anexar documentos de aceite. |
| Aprovador de negócio | Aprovar conforme alçada, sem aprovar registro que tenha lançado. |
| Gestor de contrato | Manter dados contratuais e aditivos, tratar pendências de vigência e validar itens. |
| Financeiro / custos | Analisar despesas, acompanhar custo e executar fechamento/reabertura conforme alçada. |
| Documental / qualidade | Classificar documentos e verificar evidências, conforme atribuição. |
| TI / administrador técnico | Administrar acesso técnico, disponibilidade e parâmetros técnicos; não aprovar operações nem alterar dados de negócio. |
| Substituto formal | Atuar em aprovação somente durante substituição autorizada, com período e trilha registrados. |

[PROPOSTO] Segregação obrigatória: quem lança uma informação não pode aprová-la. A regra aplica-se a horas, materiais, despesas, medições, contratos/aditivos e fechamentos, conforme o processo.

[PROPOSTO] TI não pode aprovar transações de negócio, alterar quantidades, preços, despesas, medições ou dados operacionais. Parâmetros de alçada e cadastros de negócio pertencem aos donos dos processos.

[A VALIDAR] A matriz abaixo é uma proposta de autorização por função; a atribuição nominal e as alçadas devem ser aprovadas pela gestão.

| Perfil | Contratos | OS | Horas | Materiais | Despesas | Medições | Aprovação | Documentos | Fechamento | Admin. técnica |
|---|---|---|---|---|---|---|---|---|---|---|
| Solicitante | L | L | — | — | — | — | — | C | — | — |
| Executor | C | C | L | L | L | — | — | L | — | — |
| Resp. operacional | C | E | V | V | V | C | A* | C | — | — |
| Gestor contrato | E | V | C | C | C | V | A* | C | — | — |
| Medição | C | C | C | C | — | L/E | — | L | — | — |
| Financeiro/custos | C | C | C | C | V | C | A* | C | E | — |
| Qualidade/doc. | — | C | — | — | — | C | — | E | — | — |
| Aprovador de negócio | C | C | C | C | C | C | A* | C | — | — |
| TI | — | — | — | — | — | — | — | — | — | E |

Legenda: L = lançar; E = editar/manter dentro da atribuição; V = validar; A* = aprovar somente se não tiver lançado; C = consultar. “—” = sem permissão prevista. A matriz final depende de validação.

[PROPOSTO] Orçamento: lançado pelo gestor de contrato e aprovado por aprovador de negócio distinto. A validação interna da medição segue a mesma regra.

## 5. Requisitos funcionais

[EXISTENTE] função: a capacidade já existe no NorteGest, conforme informado. [PROPOSTO] critério: o comportamento descrito no requisito e no critério de aceite é proposta e precisa ser comparado com o sistema atual. [PROPOSTO] sozinho: não há informação de que exista. Prioridades e fases são propostas. RF-048 a RF-050 foram acrescentados na versão 1.2.

### 5.1 Requisitos funcionais RF-001 a RF-050

| ID / status | Requisito e prioridade | Critério de aceite testável |
|---|---|---|
| RF-001 [EXISTENTE] função [PROPOSTO] critério | Manter cadastro de contratos e identificação única. Prioridade: Must — Fase 1 | Cadastrar contrato com identificador único e campos obrigatórios aprovados; tentar duplicar identificador deve ser impedido ou sinalizado. |
| RF-002 [PROPOSTO] | Manter itens, unidades, quantidades e preços contratuais. Prioridade: Must — Fase 1 | Cadastrar itens e preços; ao consultar contrato, exibir os itens e valores vigentes para a data de execução. |
| RF-003 [PROPOSTO] | Validar vigência pela data efetiva da execução. Prioridade: Must — Fase 1 | Criar atividade dentro e fora da vigência; o sistema deve validar cada data de execução, e não a data atual. Para OS com várias datas, validar cada lançamento individualmente. |
| RF-004 [PROPOSTO] | Registrar aditivos contratuais e histórico de versões. Prioridade: Must — Fase 1 | Registrar aditivo com identificador, aprovação, itens/valores/vigência alterados e documento; manter versão anterior consultável. |
| RF-005 [PROPOSTO] | Vincular OS a contrato e item contratual aplicável. Prioridade: Must — Fase 1 | Não permitir concluir cadastro de OS sem contrato e vínculo exigidos pela regra aprovada; demonstrar vínculo na consulta. |
| RF-006 [EXISTENTE] função [PROPOSTO] critério | Registrar atividades, responsáveis e datas de execução da OS. Prioridade: Must — Fase 1 | Registrar mais de uma atividade em datas distintas e verificar validação de vigência por atividade. |
| RF-007 [PROPOSTO] | Controlar SLA somente para OS de contratos de manutenção. Prioridade: Should — Fase 2 | Para OS de manutenção, calcular marcos conforme parâmetros aprovados; OS sem esse vínculo não deve receber SLA por esta regra. Parâmetros e pausas dependem de validação. |
| RF-008 [PROPOSTO] | Permitir cancelamento controlado de OS. Prioridade: Must — Fase 1 | Solicitar cancelamento com justificativa e aprovação; preservar OS e lançamentos existentes, sem exclusão física do histórico. |
| RF-009 [EXISTENTE] função [PROPOSTO] critério | Registrar apontamento de horas por colaborador, função e atividade. Prioridade: Must — Fase 1 | Apontamento deve conter colaborador, função, data, período/quantidade, OS, contrato e centro de custo; impedir aprovação pelo próprio lançador. |
| RF-010 [PROPOSTO] | Disponibilizar tabela de custo padrão por função. Prioridade: Must — Fase 1 | Cadastrar custo por função e período de validade; cálculo não pode expor nem exigir salário individual. |
| RF-011 [EXISTENTE] função [PROPOSTO] critério | Registrar materiais utilizados na execução. Prioridade: Must — Fase 1 | Lançar material, quantidade, unidade, OS, contrato, data e centro de custo; consultar histórico do lançamento. |
| RF-012 [EXISTENTE] função [PROPOSTO] critério | Registrar despesas vinculadas à execução. Prioridade: Must — Fase 1 | Lançar despesa com tipo, valor, data, documento, OS/contrato e centro de custo; status inicial não deve compor custo realizado. |
| RF-013 [PROPOSTO] | Aprovar ou rejeitar despesas por alçada. Prioridade: Must — Fase 1 | Aprovar/rejeitar com usuário, data/hora e justificativa; somente aprovadas podem integrar custo realizado. |
| RF-014 [EXISTENTE] função [PROPOSTO] critério | Preparar medição com base em itens e preços do contrato. Prioridade: Must — Fase 1 | Gerar composição por item contratual, quantidade e preço aplicável; valor da medição deve ser recalculável e rastreável. |
| RF-015 [PROPOSTO] | Registrar quantidade medida, aceita, glosada e pendente. Prioridade: Must — Fase 1 | Para cada item, demonstrar Qtd. medida, aceita, glosada e pendente; validar aceita + glosada ≤ medida. |
| RF-016 [PROPOSTO] | Tratar aceite parcial e rejeição integral/parcial. Prioridade: Must — Fase 1 | Aceite parcial deve permitir dividir quantidade entre aceita e glosada, com justificativa; rejeição integral deve glosar todo o quantitativo. |
| RF-017 [PROPOSTO] | Registrar aceite do cliente por usuário interno e documento anexo. Prioridade: Must — Fase 1 | Não disponibilizar login de cliente; registrar usuário interno responsável, data, decisão e documento comprobatório anexado. |
| RF-018 [PROPOSTO] | Manter revisões de medição vinculadas à versão original. Prioridade: Must — Fase 1 | Correção deve gerar nova versão ligada à anterior; versão decidida deve encerrar-se, salvo reabertura formal autorizada. |
| RF-019 [PROPOSTO] | Controlar estados da medição e quantitativos pendentes. Prioridade: Must — Fase 1 | Se houver saldo pendente, exibir estado parcial e encaminhamento definido; não criar repetição automática sem saída. Toda versão deve terminar como aceita, parcialmente aceita, rejeitada ou encerrada pendente conforme política aprovada. |
| RF-020 [PROPOSTO] | Vincular documentos e evidências aos registros operacionais. Prioridade: Must — Fase 1 | Anexar documento a contrato, OS, atividade, medição, despesa ou aprovação e recuperar o vínculo pela consulta do registro. |
| RF-021 [PROPOSTO] | Classificar documentos por tipo e versão. Prioridade: Should — Fase 2 | Cadastrar classe documental e nova versão; consultar histórico e identificar versão vigente. |
| RF-022 [PROPOSTO] | Registrar histórico de alterações e decisões. Prioridade: Must — Fase 1 | Alterar registro e verificar autor, data/hora, valor anterior, valor novo e motivo no histórico. |
| RF-023 [PROPOSTO] | Permitir apontamento offline e sincronização posterior. Prioridade: Should — Fase 2 | Em modo avião, registrar apontamento; ao reconectar, sincronizar sem perda e identificar autor, versão e horário. |
| RF-024 [PROPOSTO] | Tratar conflitos de sincronização sem sobrescrita silenciosa. Prioridade: Should — Fase 2 | Alterar o mesmo registro local e no servidor; sistema deve preservar versões e encaminhar conflito para decisão registrada. |
| RF-025 [PROPOSTO] | Permitir correção de registro ainda offline. Prioridade: Should — Fase 2 | Antes de sincronizar, editar o apontamento local e enviar a versão corrigida; após sincronização, correção deve gerar nova versão e motivo. |
| RF-026 [PROPOSTO] | Apurar custo realizado por contrato, OS e centro de custo. Prioridade: Must — Fase 1 | Executar apuração de teste e demonstrar horas validadas, materiais utilizados e despesas aprovadas, excluindo pendentes/rejeitadas/canceladas. |
| RF-027 [PROPOSTO] | Consolidar custos por competência. Prioridade: Must — Fase 1 | Selecionar competência e verificar agrupamento por contrato, OS e centro de custo; demonstrar a composição e os registros de origem. |
| RF-028 [PROPOSTO] | Fechar competência com snapshot versionado. Prioridade: Must — Fase 1 | Fechar competência e verificar versão, data/hora, responsável e valores congelados; novos lançamentos não podem alterar silenciosamente o snapshot. |
| RF-029 [PROPOSTO] | Reabrir competência mediante autorização. Prioridade: Should — Fase 2 | Solicitar reabertura com justificativa e aprovação; criar nova versão mantendo o fechamento anterior consultável. |
| RF-030 [PROPOSTO] | Exportar medição aceita para a área fiscal. Prioridade: Must — Fase 1 | Gerar arquivo com itens, quantidades, preços, valores e documento de aceite; arquivo deve ser legível pela área fiscal para emissão no FiscoNorte, sem integração automática. |
| RF-031 [PROPOSTO] | Exportar horas para o prestador externo de folha. Prioridade: Should — Fase 2 | Gerar arquivo de horas com colaborador, função, período/competência, centro de custo, OS e contrato; validar layout com prestador antes de homologar. |
| RF-032 [PROPOSTO] | Exportar relatórios gerenciais para a matriz. Prioridade: Should — Fase 2 | Gerar arquivos PDF/CSV/XLSX com posição de contratos, OS, custos, horas, consumo e medições conforme modelo aprovado. |
| RF-033 [PROPOSTO] | Aplicar alçadas por tipo de operação e valor. Prioridade: Must — Fase 1 | Submeter operações em faixas de valor de teste e comprovar direcionamento ao aprovador definido; faixas reais serão parametrizadas após validação. |
| RF-034 [PROPOSTO] | Permitir substituto formal de aprovador. Prioridade: Must — Fase 1 | Configurar substituto e período; durante o período, encaminhar aprovação ao substituto e registrar a substituição. |
| RF-035 [PROPOSTO] | Devolver solicitação para correção com motivo. Prioridade: Must — Fase 1 | Aprovador devolver item; solicitante recebe motivo, corrige e reenvia, mantendo versões e decisões anteriores. |
| RF-036 [PROPOSTO] | Impedir autoaprovação. Prioridade: Must — Fase 1 | Usuário que lançou uma transação tenta aprová-la; sistema deve bloquear e registrar a tentativa. |
| RF-037 [PROPOSTO] | Restringir atuação de TI sobre dados de negócio. Prioridade: Must — Fase 1 | Perfil técnico tenta aprovar ou alterar dado operacional; sistema deve negar e registrar a tentativa. |
| RF-038 [PROPOSTO] | Validar centro de custo nos lançamentos de custo. Prioridade: Must — Fase 1 | Tentar salvar custo sem centro ou com centro fora da lista oficial; sistema deve impedir o registro. |
| RF-039 [EXISTENTE] função [PROPOSTO] critério | Disponibilizar consulta operacional por contrato e OS. Prioridade: Should — Fase 2 | Consultar contrato/OS e localizar atividades, horas, materiais, despesas, medições e documentos vinculados conforme permissão. |
| RF-040 [PROPOSTO] | Disponibilizar indicadores de produtividade. Prioridade: Should — Fase 2 | Gerar indicador a partir de dados homologados e conferir o resultado com amostra calculada manualmente. |
| RF-041 [PROPOSTO] | Disponibilizar painéis de acompanhamento gerencial. Prioridade: Should — Fase 2 | Painel deve exibir filtros e totais aprovados; reconciliar os totais com relatórios de origem. |
| RF-042 [PROPOSTO] | Manter trilha de exportação e entrega de arquivos. Prioridade: Should — Fase 2 | Exportar pacote e consultar arquivo, período, usuário, data/hora, destinatário e status de entrega informado. |
| RF-043 [PROPOSTO] | Permitir encerramento de OS com validações. Prioridade: Must — Fase 1 | Tentar encerrar OS com pendências obrigatórias; sistema deve bloquear ou exigir tratamento conforme regra aprovada. |
| RF-044 [PROPOSTO] | Tratar execução fora da vigência ou sem item contratual. Prioridade: Must — Fase 1 | Criar lançamento irregular; deve ficar pendente de regularização e fora da medição/custo consolidado até decisão válida. |
| RF-045 [PROPOSTO] | Manter justificativas para glosas, cancelamentos e reaberturas. Prioridade: Must — Fase 1 | Tentar concluir decisão sem justificativa quando exigida; sistema deve impedir e manter o histórico após decisão. |
| RF-046 [PROPOSTO] | Comparar custo realizado com o orçamento aprovado. Prioridade: Must — Fase 1 | Para uma competência de teste, exibir orçamento, realizado e diferença em valor e percentual, por contrato e centro de custo, inclusive antes do fechamento (posição parcial). |
| RF-047 [PROPOSTO] | Disponibilizar relatório de pendências e regularizações. Prioridade: Should — Fase 2 | Gerar relatório que liste pendência, responsável, origem, status, prazo definido e decisão final. |
| RF-048 [PROPOSTO] | Registrar orçamento por contrato, com competência, centro de custo, versão e aprovação. Prioridade: Must — Fase 1 | Lançar e aprovar um orçamento com usuários distintos; alterar o valor gera nova versão e mantém a anterior consultável; só a versão aprovada é usada na comparação. |
| RF-049 [PROPOSTO] | Alertar desvio de custo em relação ao orçamento. Prioridade: Should — Fase 2 | Configurar um limite de teste; ao ultrapassá-lo, o contrato aparece na lista de alertas do responsável. Limites reais a validar. |
| RF-050 [PROPOSTO] | Validar a medição internamente antes do envio ao cliente e registrar o envio. Prioridade: Must — Fase 1 | Tentar registrar o envio de medição não aprovada ou aprovada pelo próprio lançador deve ser impedido; o envio registra usuário, data, versão e arquivo. |

## 6. Requisitos não funcionais

### 6.1 RNF-001 a RNF-020

| ID / status | Requisito e prioridade | Critério de aceite testável |
|---|---|---|
| RNF-001 [PROPOSTO] | Autenticação e sessão Prioridade: Must — Fase 1 | Teste com usuário autenticado e não autenticado; acesso a funções protegidas sem sessão válida deve ser negado. |
| RNF-002 [PROPOSTO] | Autorização por perfil Prioridade: Must — Fase 1 | Executar casos de teste para cada perfil da matriz; operações fora da permissão devem ser negadas e auditadas. |
| RNF-003 [PROPOSTO] | Segregação de funções Prioridade: Must — Fase 1 | Executar tentativa de autoaprovação em cada tipo de transação; todas devem ser bloqueadas. |
| RNF-004 [PROPOSTO] | Auditoria Prioridade: Must — Fase 1 | Alterar dados de teste e conferir trilha com usuário, data/hora, operação, valores anterior/novo e justificativa quando aplicável. |
| RNF-005 [PROPOSTO] | Proteção de dados em trânsito Prioridade: Must — Fase 1 | Validar em teste técnico que a comunicação entre cliente e servidor utiliza canal criptografado aprovado. |
| RNF-006 [PROPOSTO] | Proteção de dados locais offline Prioridade: Should — Fase 2 | Inspecionar armazenamento do dispositivo de teste e confirmar que os dados locais estão criptografados; validar bloqueio de sessão e procedimento de revogação/limpeza. |
| RNF-007 [PROPOSTO] | Integridade da sincronização Prioridade: Should — Fase 2 | Simular perda de conexão e conflito; nenhum registro confirmado pode desaparecer ou ser sobrescrito sem trilha. |
| RNF-008 [PROPOSTO] | Disponibilidade Prioridade: Must — Fase 1 | Meta [PROPOSTO]: 99,5% de disponibilidade mensal, sem contar manutenções programadas. Medir em homologação. Janela de serviço e infraestrutura [A VALIDAR]. |
| RNF-009 [PROPOSTO] | Desempenho Prioridade: Must — Fase 1 | Meta [PROPOSTO]: consultas comuns em até 3 s e relatórios gerenciais em até 10 s, em 95% das execuções. Volume e usuários simultâneos da carga de teste [A VALIDAR]. |
| RNF-010 [PROPOSTO] | Escalabilidade Prioridade: Should — Fase 2 | Executar teste com volume representativo e crescimento projetado; registrar comportamento e limites acordados. |
| RNF-011 [PROPOSTO] | Usabilidade operacional Prioridade: Must — Fase 1 | Usuários representativos devem concluir cenários de cadastro, apontamento, medição e consulta sem intervenção técnica; registrar taxa de conclusão e dificuldades. |
| RNF-012 [PROPOSTO] | Compatibilidade Prioridade: Must — Fase 1 | Executar roteiro nos dispositivos, navegadores e versões homologados; registrar aprovação por ambiente. |
| RNF-013 [PROPOSTO] | Recuperação e backup Prioridade: Must — Fase 1 | Executar restauração de cópia de segurança em ambiente de teste e conferir integridade dos dados e anexos. |
| RNF-014 [PROPOSTO] | Exportação de dados Prioridade: Must — Fase 1 | Gerar arquivos de teste e validar estrutura, encoding, totais, campos obrigatórios e abertura nas ferramentas de destino. |
| RNF-015 [PROPOSTO] | Privacidade e governança Prioridade: Must — Fase 1 | Atender à LGPD (Lei nº 13.709/2018): coletar só os dados necessários, restringir o acesso a dados pessoais por perfil e testar acesso, exportação, correção e eliminação. Bases legais, prazos e responsáveis [A VALIDAR]. |
| RNF-016 [PROPOSTO] | Rastreabilidade documental Prioridade: Must — Fase 1 | Para amostra de registros, recuperar documento, versão, autor e vínculo; nenhum anexo deve ficar sem associação identificável. |
| RNF-017 [PROPOSTO] | Tratamento de erros Prioridade: Must — Fase 1 | Forçar falhas de validação e sincronização; sistema deve informar o problema sem descartar dados já confirmados. |
| RNF-018 [PROPOSTO] | Manutenibilidade Prioridade: Must — Fase 1 | Documentar parâmetros, regras e layouts; equipe técnica designada deve conseguir reproduzir configuração em homologação. |
| RNF-019 [PROPOSTO] | Retenção e descarte Prioridade: Must — Fase 1 | Validar retenção e descarte com a política documental e jurídica aprovada, sem presumir prazo legal neste documento. |
| RNF-020 [PROPOSTO] | Acessibilidade e legibilidade Prioridade: Must — Fase 1 | Executar checklist de legibilidade e navegação nos dispositivos homologados; registrar falhas impeditivas e correções. |

## 7. Regras de negócio

| ID / status | Regra |
|---|---|
| RN-001 [PROPOSTO] | A validade do contrato é verificada pela data de execução do serviço, não pela data corrente do sistema. |
| RN-002 [PROPOSTO] | Em OS com atividades em datas diferentes, cada lançamento/atividade é validado individualmente contra a vigência aplicável. |
| RN-003 [A VALIDAR] | A política para execução fora da vigência e aditivo retroativo deve ser formalmente aprovada. Até lá, a ocorrência é encaminhada para regularização e não segue para medição/custo consolidado. |
| RN-004 [PROPOSTO] | Qtd. medida representa o quantitativo declarado/executado; Qtd. aceita é a parcela aprovada; Qtd. glosada é a parcela rejeitada; Qtd. pendente = medida − aceita − glosada. Deve valer aceita + glosada ≤ medida. |
| RN-005 [PROPOSTO] | Aceite parcial permite distribuir o quantitativo entre aceito e glosado, com justificativa e evidência. Rejeição integral glosa todo o quantitativo. |
| RN-006 [PROPOSTO] | A medição é calculada por item, quantidade e preço contratual aplicável. Custos internos são comparativo gerencial separado e não determinam automaticamente o valor medido. |
| RN-007 [PROPOSTO] | Versão de medição decidida é encerrada. Correções geram nova versão vinculada à original; reabertura exige autorização formal e trilha. |
| RN-008 [PROPOSTO] | Cliente não acessa o sistema; usuário interno registra o aceite e anexa o documento emitido/recebido do cliente. |
| RN-009 [PROPOSTO] | Somente despesas aprovadas integram custo realizado. Lançadas, pendentes, devolvidas ou rejeitadas permanecem fora. |
| RN-010 [PROPOSTO] | Custo de horas é calculado por tabela de custo padrão por função, sem armazenar ou utilizar salário individual para esta finalidade. |
| RN-011 [A VALIDAR] | A referência temporal do custo padrão por função (data de execução ou competência) deve ser definida pelo negócio antes da homologação. |
| RN-012 [A VALIDAR] | A valoração de materiais deve usar critério aprovado (por exemplo, custo unitário de estoque ou custo médio aplicável); não presumir método neste documento. |
| RN-013 [PROPOSTO] | Custo consolidado é a soma de horas validadas × custo padrão da função aplicável, materiais efetivamente utilizados × custo unitário definido e despesas aprovadas. |
| RN-014 [PROPOSTO] | Custo consolidado é agrupado por contrato, OS, centro de custo e competência; exclui registros pendentes, rejeitados, cancelados ou não regularizados. |
| RN-015 [PROPOSTO] | Fechamento congela snapshot, versão, responsável e data/hora. Alterações posteriores não modificam o fechamento sem reabertura autorizada. |
| RN-016 [PROPOSTO] | Reabertura cria nova versão de fechamento, exige justificativa e aprovação e preserva a versão anterior. |
| RN-017 [PROPOSTO] | Cada registro de custo deve possuir exatamente um dos 13 centros de custo oficiais de Belém definidos na seção 10. |
| RN-018 [PROPOSTO] | Nenhum usuário pode aprovar registro que tenha lançado; substituição formal não elimina a segregação. |
| RN-019 [PROPOSTO] | TI administra aspectos técnicos e acessos, mas não aprova operações nem altera dados de negócio. |
| RN-020 [PROPOSTO] | Conflitos offline não podem ser resolvidos por sobrescrita silenciosa; versões conflitantes devem ser preservadas e submetidas a decisão rastreável. |
| RN-021 [PROPOSTO] | A comparação usa a versão aprovada do orçamento da mesma competência e centro de custo. Custo sem orçamento é exibido como desvio a tratar, não é omitido. |
| RN-022 [PROPOSTO] | A medição só é enviada ao cliente depois de aprovada internamente por pessoa distinta de quem a preparou. |

## 8. Fluxos de processo

Os fluxos a seguir são [PROPOSTO]. Os blocos Mermaid representam o comportamento-alvo e devem ser validados com os responsáveis de cada processo.

### 8.1 Cadastro/alteração de contrato e aditivo

```mermaid
flowchart TD

    A[Solicitar cadastro ou alteração] --> B[Gestor de contrato confere dados]
    B --> C{Dados e documentos completos?}
    C -- Não --> D[Devolver para correção com motivo]
    D --> B
    C -- Sim --> E[Submeter à alçada de aprovação]
    E --> F{Aprovado por pessoa distinta do lançador?}
    F -- Não --> G[Registrar rejeição e encerrar solicitação]
    F -- Sim --> H[Gravar contrato ou nova versão do aditivo]
    H --> I[Manter versão anterior e trilha]
    I --> J[Disponibilizar para vínculo a OS]
```

### 8.2 Ordem de serviço, vigência, SLA, execução e cancelamento

```mermaid
flowchart TD

    A[Solicitação de OS] --> B[Selecionar contrato e item]
    B --> C[Informar atividades e datas previstas]
    C --> D{Contrato/item identificados?}
    D -- Não --> R[Encaminhar para regularização]
    D -- Sim --> E[Validar vigência para cada data de execução]
    E --> F{Todas as datas cobertas?}
    F -- Não --> R
    F -- Sim --> G{Contrato de manutenção?}
    G -- Sim --> H[Aplicar parâmetros de SLA aprovados]
    G -- Não --> I[OS sem SLA por esta regra]
    H --> J[Autorizar execução]
    I --> J
    J --> X1{Cancelamento antes da execução?}
 X1 -- Sim --> N
 X1 -- Não --> K[Registrar execução, horas, materiais e evidências]
    K --> L{Solicitado cancelamento?}
    L -- Não --> M[Conferir conclusão e pendências]
    L -- Sim --> N[Justificativa e aprovação por alçada]
    N --> O{Cancelamento aprovado?}
    O -- Não --> J
    O -- Sim --> P[Cancelar sem apagar histórico]
    P --> Q[Definir destino dos lançamentos existentes conforme política validada]
    M --> S{Execução concluída e regular?}
    S -- Sim --> T[Disponibilizar para medição/custos]
    S -- Não --> R
    R --> U[Responsável contratual analisa pendência]
    U --> V{Há solução válida?}
    V -- Aditivo aprovado que cubra a data --> E
    V -- Correção de dado de origem --> W[Corrigir com trilha] --> E
    V -- Cancelar lançamento/OS com aprovação --> P
    V -- Não há solução --> X[Encerrar como não regularizado]
    X --> Y[Excluir da medição e do custo consolidado]
```

### 8.3 Apontamento offline, sincronização, conflito e correção

```mermaid
flowchart TD

    A[Executor registra atividade no dispositivo] --> B{Está conectado?}
    B -- Sim --> C[Enviar ao servidor]
    B -- Não --> D[Guardar localmente com ID, autor, versão e horário]
    D --> E[Permitir correção local antes da sincronização]
    E --> F[Conexão restabelecida]
    F --> C
    C --> G{Registro no servidor mudou desde a versão-base?}
    G -- Não --> H[Sincronizar e confirmar]
    G -- Sim --> I[Preservar versão local e versão do servidor]
    I --> J[Enviar para fila de conflito]
    J --> K[Responsável de negócio analisa]
    K --> L{Decisão}
    L -- Mesclar --> M[Gravar versão consolidada e trilha]
    L -- Rejeitar local --> N[Manter versão servidor e registrar decisão]
    L -- Reaplicar como correção --> O[Criar nova versão com motivo]
    H --> P[Disponibilizar para validação]
    M --> P
    N --> P
    O --> P
```

### 8.4 Medição, aceite parcial/rejeição e documento do cliente

```mermaid
flowchart TD

    A[Preparar medição a partir da execução] --> B[Compor por item, quantidade e preço contratual]
    B --> C[Informar quantidade medida]
    C --> D[Submeter à validação interna]
 D --> V{Aprovada por pessoa distinta de quem preparou?}
 V -- Não --> W[Devolver para correção com motivo]
 W --> B
 V -- Sim --> X[Enviar ao cliente fora do sistema e registrar o envio]
    X --> E[Registrar decisão e documento do cliente por usuário interno]
    E --> F{Resultado da análise}
    F -- Aceite integral --> G[Quantidade aceita = medida; glosada = 0]
    F -- Aceite parcial --> H[Separar quantidades aceita e glosada; justificar glosa]
    F -- Rejeição integral --> I[Quantidade aceita = 0; glosada = medida]
    G --> J[Validar aceita + glosada <= medida]
    H --> J
    I --> J
    J --> K{Há quantidade pendente?}
    K -- Sim --> L[Marcar versão parcial e encaminhar saldo para análise definida]
    K -- Não --> M[Encerrar versão como aceita, parcialmente aceita ou rejeitada]
    L --> N{Nova análise autorizada nesta versão?}
    N -- Sim --> D
    N -- Não --> O[Encerrar saldo como pendente conforme decisão formal]
    M --> P[Disponibilizar medição aceita à área fiscal]
    O --> Q[Manter saldo fora do valor aceito; registrar encerramento]
```

### 8.5 Despesa, custo, fechamento e reabertura de competência

```mermaid
flowchart TD

    A[Registrar horas, materiais e despesas] --> B[Validar vínculo, centro de custo e período]
    B --> C[Validar horas e materiais]
    B --> D[Submeter despesas à aprovação]
    D --> E{Despesa aprovada?}
    E -- Não --> F[Manter fora do custo realizado]
    E -- Sim --> G[Incluir despesa aprovada]
    C --> H[Apurar componentes elegíveis]
    G --> H
    H --> I[Calcular custo por contrato, OS, centro e competência]
    I --> I2[Comparar com o orçamento aprovado]
 I2 --> J[Conferir desvios, pendências e regularizações]
    J --> K{Competência pronta?}
    K -- Não --> L[Tratar pendências; manter competência aberta]
    K -- Sim --> M[Fechar e gerar snapshot versionado]
    M --> N{Solicitada reabertura?}
    N -- Não --> O[Manter fechamento]
    N -- Sim --> P[Justificativa e aprovação por alçada]
    P --> Q{Aprovada?}
    Q -- Não --> O
    Q -- Sim --> R[Reabrir e gerar nova versão após ajustes]
    R --> M
```

### 8.6 Troca por arquivo com fiscal, folha e matriz

```mermaid
flowchart TD

    A[Selecionar conjunto de dados e período] --> B{Destino}
    B -- Fiscal interno --> C[Gerar pacote de medição aceita e documento de aceite]
    C --> D[Área fiscal confere e utiliza no FiscoNorte Local 1.0]
    D --> E[Emissão fiscal fora do NorteGest]
    B -- Prestador de folha --> F[Gerar arquivo de horas por colaborador, função, período, centro, OS e contrato]
    F --> G[Enviar ao prestador por canal aprovado]
    G --> H[Receber confirmação/retorno se definido]
    B -- Matriz --> I[Gerar relatório PDF/CSV/XLSX]
    I --> J[Enviar por e-mail ou repositório corporativo]
    E --> K[Registrar pacote e evidência de envio]
    H --> K
    J --> K
    K --> L[Arquivar histórico da exportação]
```

## 9. Entidades conceituais

| Entidade | Descrição / vínculos principais |
|---|---|
| Contrato | Identificador, cliente/contratante, vigência, status, documentos e versões. |
| Aditivo | Contrato de origem, aprovação, vigência, alterações de itens/preços/quantidades e documento. |
| Item contratual | Código, descrição, unidade, preço, limites e período de validade. |
| Ordem de serviço | Contrato, item, atividades, datas, responsáveis, SLA quando aplicável, status e cancelamento. |
| Atividade / execução | OS, data efetiva, equipe, apontamentos, materiais e evidências. |
| Apontamento de horas | Colaborador, função, período, quantidade, OS, contrato, centro de custo, status e versões. |
| Material utilizado | Item, quantidade, unidade, custo unitário/critério, OS, contrato, centro de custo e data. |
| Despesa | Tipo, valor, documento, vínculo operacional, centro de custo, aprovador e status. |
| Medição | Contrato, período, itens, quantidade medida/aceita/glosada/pendente, preço, valor, documento e revisões. |
| Documento | Classe, identificador, versão, autor, data, vínculo e histórico. |
| Aprovação | Objeto, etapa, alçada, lançador, aprovador, substituto, decisão, motivo e data/hora. |
| Competência / fechamento | Período, componentes elegíveis, snapshot, versão, responsável e reaberturas. |
| Centro de custo | Um dos 13 códigos oficiais definidos na seção 10. |
| Pacote de exportação | Destino, período, formato, conteúdo, usuário, data/hora e evidência de envio. |
| Cliente | Contratante; vinculado a contratos e documentos de aceite. |
| Equipe | Executores externos; vinculada a atividades da OS. |
| Função e custo padrão | Valor por hora de cada função, com período de validade. |
| Orçamento | Contrato, competência, centro de custo, valor, versão e aprovação. |

## 10. Centros de custo oficiais de Belém

[EXISTENTE] A lista abaixo foi fornecida como referência oficial para este documento. [PROPOSTO] O NorteGest deve aceitar exclusivamente estes centros para os registros de custo da unidade; não criar centros adicionais.

| Código | Descrição |
|---|---|
| 041001 | Gerência Regional |
| 041002 | Apoio Financeiro |
| 041003 | Apoio Contábil e Fiscal |
| 041004 | Apoio de Suprimentos |
| 041005 | DP |
| 041006 | SESMT |
| 041007 | Apoio de TI |
| 041008 | Apoio Jurídico e Contratos Públicos |
| 042201 | Almoxarifado de Serviços |
| 042301 | Qualidade e Inspeção |
| 042401 | Manutenção e Contratos Públicos |
| 043001 | Atendimento Comercial e Medições |
| 044001 | Operações de Serviços |

[A VALIDAR] O mapeamento entre departamentos, equipes, atividades e centros de custo deve ser aprovado pelos responsáveis. Este documento não cria centros nem presume alocação de pessoas.

## 11. Interfaces e troca de informações

[EXISTENTE] A troca com a matriz é feita por arquivos e documentos, sem integração automática. [PROPOSTO] As interfaces descritas abaixo são pacotes manuais de exportação/importação; não representam APIs ou integrações.

| Origem / destino | Conteúdo proposto | Formato / controle |
|---|---|---|
| NorteGest → área fiscal / FiscoNorte Local 1.0 | Medição aceita: contrato, item, descrição, unidade, quantidade aceita, preço, valor, período e documento de aceite. | CSV/XLSX e PDF de apoio, conforme layout validado. A emissão fiscal ocorre fora do NorteGest. |
| NorteGest → prestador externo de folha | Horas por colaborador, função, período/competência, centro de custo, OS e contrato. | CSV/XLSX/PDF conforme layout e canal aprovados. Interface e retorno [A VALIDAR]. |
| NorteGest → matriz | Relatórios de contratos, OS, custos, horas, consumo de materiais e medições. | PDF/CSV/XLSX por e-mail ou repositório corporativo; periodicidade e modelos [A VALIDAR]. |
| Cliente → área interna | Documento que comprove aceite, glosa ou rejeição da medição. | Anexo documental inserido por usuário interno; cliente não acessa o sistema. |

[A VALIDAR] Definir layout de cada arquivo, codificação, campos obrigatórios, nomenclatura, responsáveis pelo envio/recebimento, canal seguro, periodicidade, confirmação de processamento e tratamento de divergências.

[PROPOSTO] Cada exportação deve registrar usuário, data/hora, período, destino, arquivo gerado e evidência de envio. A existência de retorno do prestador de folha ainda precisa ser confirmada.

## 12. Problemas informados e rastreabilidade

A seção registra exclusivamente os quatro problemas explicitamente informados. Outros pontos deste documento são requisitos propostos ou hipóteses a validar, não problemas confirmados.

| Problema informado | Requisitos relacionados | Resultado esperado / indicador |
|---|---|---|
| Medições preparadas em planilhas, com aceite manual do cliente. | RF-014 a RF-019, RF-030, RF-050; RN-004 a RN-008, RN-022. | Medição estruturada por item/preço, com quantidades e documento de aceite rastreável. Medir percentual de medições tratadas no fluxo definido. |
| Custo não é comparado ao orçamento em tempo hábil. | RF-009 a RF-013, RF-026 a RF-029, RF-046, RF-048, RF-049; RN-009 a RN-016, RN-021. | Apuração por competência e comparação gerencial. Medir tempo entre execução e disponibilidade do custo comparativo. |
| Documentos e evidências estão dispersos. | RF-020 a RF-022, RF-042; RNF-016. | Documentos vinculados a contratos, OS, medições e despesas, com histórico e recuperação por registro. |
| Dificuldade de comprovar a execução dos serviços. | RF-006, RF-009, RF-011, RF-020, RF-022, RF-043; RNF-004. | Trilha integrada de atividade, horas, materiais, evidências e aceite; medir percentual de amostras com documentação completa. |

[A VALIDAR] O fato de o NorteGest “controlar medições” deve ser detalhado em levantamento: telas/rotinas atualmente utilizadas, campos, cálculo, aprovações, documentos, exportações e pontos em que planilhas complementam ou substituem o sistema.

[PROPOSTO] Eventuais dificuldades adicionais — por exemplo, lentidão, baixa usabilidade, falhas de acesso, indisponibilidade ou retrabalho de cadastro — não são tratadas como problemas existentes, pois não foram informadas. Só devem entrar no backlog após confirmação.

## 13. Fases, prioridades e critérios de entrada

| Fase | Escopo prioritário | Condição de conclusão |
|---|---|---|
| Fase 1 — controle mínimo (Must) | Contrato e itens; vigência por data de execução; aditivos; OS; horas, materiais e despesas; aprovação de despesas; medição por item e quantitativos; documentos essenciais; custo consolidado; orçamento e comparação com o realizado; validação interna da medição; fechamento básico; alçadas e auditoria; exportação fiscal por arquivo. | Cenário ponta a ponta homologado: contrato válido → OS → execução → medição/aceite → custo elegível → comparação com orçamento → arquivo fiscal; sem pendências críticas de integridade ou segregação. |
| Fase 2 — gestão ampliada (Should) | SLA de OS de manutenção; operação offline e conflitos; reabertura de competência; relatórios gerenciais; produtividade; painéis; alertas de desvio; exportação de horas à folha; gestão documental ampliada. | Cenários offline, gerenciais e de interface homologados; parâmetros e layouts formalmente aprovados. |
| Fase 3 — conveniência (Could) | Refinamentos de consulta, filtros, automatizações internas não integrativas e melhorias de experiência identificadas após uso. | Benefício priorizado e esforço aprovado pelo comitê responsável. |
| Fora desta versão (Won’t) | Integração automática, emissão fiscal, escrituração, folha, portal do cliente, assinatura eletrônica nativa e migração de dados. | Qualquer mudança exige revisão formal de escopo. |

[A VALIDAR] A priorização final deve ser aprovada pelo patrocinador e donos de processo. Itens Must não significam que já existam no NorteGest; representam o mínimo proposto para a primeira entrega da evolução.

## 14. Riscos, dependências e pendências de validação

| Tema | Classificação | Pendência / decisão necessária |
|---|---|---|
| Medições atuais | [A VALIDAR] | Mapear o que o NorteGest já faz e o que permanece em planilhas/documentos; confirmar cálculo, estados e trilha. |
| Aditivos e vigência | [A VALIDAR] | Definir política para aditivo retroativo e serviço executado fora da vigência; aprovar decisão de bloqueio/regularização. |
| SLA | [A VALIDAR] | Definir marcos, calendário, pausas, retomadas e responsáveis apenas para OS de manutenção. |
| Horas e custo por função | [A VALIDAR] | Confirmar tabela de custo padrão, periodicidade de revisão e data/competência de referência. |
| Materiais | [A VALIDAR] | Definir origem do custo unitário, baixa/consumo e tratamento de devoluções. |
| Despesas | [A VALIDAR] | Definir tipos, documentos obrigatórios, alçadas e aprovadores. |
| Competência | [A VALIDAR] | Definir período, regras de corte, exceções, fechamento e responsáveis pela reabertura. |
| Centros de custo | [A VALIDAR] | Aprovar mapeamento de equipes e lançamentos para os 13 centros oficiais, sem criar novos. |
| Offline e dispositivos | [A VALIDAR] | Definir dispositivos suportados, autenticação, criptografia, bloqueio, revogação e limpeza local. |
| Alçadas e substitutos | [A VALIDAR] | Definir faixas de valor, tipos de operação, titulares, substitutos e períodos. |
| Interfaces | [A VALIDAR] | Validar layout e canal de arquivo para fiscal, folha e matriz; confirmar se existe retorno do prestador. |
| Documentos | [A VALIDAR] | Definir classes, formatos, limites, responsáveis, retenção e política de acesso. |
| Desempenho e disponibilidade | [A VALIDAR] | Aprovar limites quantitativos e janelas antes da homologação final. |
| Usuários e perfis | [A VALIDAR] | Mapear usuários, funções, segregação e revisores de cada processo. |

## 15. Definições operacionais importantes

### 15.1 Tratamento fechado de regularização

[PROPOSTO] Quando houver execução fora da vigência, ausência de item contratual ou inconsistência impeditiva, o registro fica pendente e bloqueado para medição e custo consolidado. A pendência é atribuída ao responsável contratual. O responsável deve escolher uma saída rastreável: (a) registrar aditivo aprovado que cubra a data efetiva e revalidar; (b) corrigir dado de origem com trilha e revalidar; (c) cancelar OS/lançamento com justificativa e aprovação. Se nenhuma alternativa for válida, encerrar como “não regularizado”, mantendo histórico e excluindo o registro da medição e do custo consolidado.

### 15.2 Quantidades de medição

[PROPOSTO] Para cada item: quantidade pendente = quantidade medida − quantidade aceita − quantidade glosada. O sistema deve impedir valores negativos e impedir que aceita + glosada ultrapasse medida. Saldo pendente deve ter estado explícito e decisão de encaminhamento. Não deve existir reenvio automático infinito. Nova tentativa de correção deve ser uma nova versão vinculada à original.

### 15.3 Definição de custo consolidado

[PROPOSTO] Custo consolidado é a soma dos componentes elegíveis no período: horas validadas multiplicadas pelo custo padrão da função aplicável; materiais efetivamente utilizados multiplicados pelo custo unitário calculado pelo critério aprovado; e despesas aprovadas. O resultado é agrupado por contrato, OS, centro de custo e competência. Registros pendentes, rejeitados, cancelados ou não regularizados são excluídos. O fechamento gera snapshot versionado com data/hora e responsável.

[A VALIDAR] A definição depende da aprovação do método de valoração de materiais e da referência temporal do custo por função. O valor de medição contratual permanece separado do custo gerencial.

## 16. Resumo das mudanças — versão 1.2

- Orçamento passa a ter requisito próprio (RF-048) e a comparação com o realizado (RF-046) foi para a Fase 1.

- Validação interna da medição antes do envio ao cliente (RF-050, RN-022 e fluxo 8.4).

- Capacidades atuais separadas das propostas (seção 2.0 e coluna de situação dos requisitos).

- Alertas de desvio restaurados (RF-049); entidades Cliente, Equipe, Função e Orçamento incluídas.

- Requisitos não funcionais com fase, metas propostas de disponibilidade e desempenho e referência à LGPD.

- Perfil Aprovador de negócio incluído na matriz; cancelamento de OS permitido antes da execução.

- Total: 50 requisitos funcionais, 36 Must (Fase 1) e 14 Should (Fase 2). A operação offline permanece na Fase 2.