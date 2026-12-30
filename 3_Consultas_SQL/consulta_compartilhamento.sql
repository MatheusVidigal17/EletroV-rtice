-- Compartilhamento das tabelas da carga EletroVertice (SQL Server, banco PROTHEUS, empresa 99)
-- Somente consulta: nao altera dicionario nem dados (usa apenas tabelas temporarias).
-- X2_MODO: C = compartilhada entre as filiais, E = exclusiva por filial.

USE PROTHEUS;
SET NOCOUNT ON;

IF OBJECT_ID('tempdb..#esperado') IS NOT NULL DROP TABLE #esperado;
IF OBJECT_ID('tempdb..#contagem') IS NOT NULL DROP TABLE #contagem;

CREATE TABLE #esperado (alias CHAR(3) COLLATE DATABASE_DEFAULT, modo CHAR(1) COLLATE DATABASE_DEFAULT,
                        grupo VARCHAR(60) COLLATE DATABASE_DEFAULT);
CREATE TABLE #contagem (alias CHAR(3) COLLATE DATABASE_DEFAULT, branco INT, f01 INT, f02 INT, f03 INT);

INSERT INTO #esperado (alias, modo, grupo) VALUES
    ('CT1', 'C', 'Cadastro do CSV sem filial'),
    ('CTT', 'C', 'Cadastro do CSV sem filial'),
    ('CTD', 'C', 'Cadastro do CSV sem filial'),
    ('SED', 'C', 'Cadastro do CSV sem filial'),
    ('SE4', 'C', 'Cadastro do CSV sem filial'),
    ('SA1', 'C', 'Cadastro do CSV sem filial'),
    ('SA2', 'C', 'Cadastro do CSV sem filial'),
    ('SA4', 'C', 'Cadastro do CSV sem filial'),
    ('SB1', 'C', 'Cadastro do CSV sem filial'),
    ('SF4', 'C', 'Cadastro do CSV sem filial'),
    ('RCE', 'C', 'Cadastro do CSV sem filial'),
    ('SRJ', 'C', 'Cadastro do CSV sem filial'),
    ('SRV', 'C', 'Cadastro do CSV sem filial'),
    ('TN3', 'C', 'Cadastro do CSV sem filial'),
    ('SAH', 'C', 'Apoio criado na carga'),
    ('SYD', 'C', 'Apoio criado na carga'),
    ('TMA', 'C', 'Apoio criado na carga'),
    ('TN7', 'C', 'Apoio criado na carga'),
    ('TN5', 'C', 'Apoio criado na carga'),
    ('TM4', 'C', 'Apoio criado na carga'),
    ('TMK', 'C', 'Apoio criado na carga'),
    ('RA0', 'C', 'Apoio criado na carga'),
    ('RA1', 'C', 'Apoio criado na carga'),
    ('RA9', 'C', 'Apoio criado na carga'),
    ('SX5', 'C', 'Base geral'),
    ('CC2', 'C', 'Base geral'),
    ('SBM', 'C', 'Base geral'),
    ('SB5', 'C', 'Base geral'),
    ('CTG', 'C', 'Base geral'),
    ('CTE', 'C', 'Base geral'),
    ('CTO', 'C', 'Base geral'),
    ('CT5', 'C', 'Base geral'),
    ('CT8', 'C', 'Base geral'),
    ('CTH', 'C', 'Base geral'),
    ('SH7', 'C', 'Base geral'),
    ('SRY', 'C', 'Folha: definicoes de calculo'),
    ('SRM', 'C', 'Folha: definicoes de calculo'),
    ('RC2', 'C', 'Folha: definicoes de calculo'),
    ('RC3', 'C', 'Folha: definicoes de calculo'),
    ('RCA', 'C', 'Folha: definicoes de calculo'),
    ('RCB', 'C', 'Folha: definicoes de calculo'),
    ('RCC', 'C', 'Folha: definicoes de calculo'),
    ('RCJ', 'C', 'Folha: processos e periodos (as 6 iguais)'),
    ('RFQ', 'C', 'Folha: processos e periodos (as 6 iguais)'),
    ('RCH', 'C', 'Folha: processos e periodos (as 6 iguais)'),
    ('RCG', 'C', 'Folha: processos e periodos (as 6 iguais)'),
    ('RCF', 'C', 'Folha: processos e periodos (as 6 iguais)'),
    ('RG3', 'C', 'Folha: processos e periodos (as 6 iguais)'),
    ('SA6', 'E', 'Cadastro proprio de cada filial'),
    ('SG1', 'E', 'Cadastro proprio de cada filial'),
    ('SG2', 'E', 'Cadastro proprio de cada filial'),
    ('SH1', 'E', 'Cadastro proprio de cada filial'),
    ('SR6', 'E', 'Cadastro proprio de cada filial'),
    ('NNR', 'E', 'Cadastro proprio de cada filial'),
    ('SBZ', 'E', 'Cadastro proprio de cada filial'),
    ('TNE', 'E', 'Cadastro proprio de cada filial'),
    ('SB2', 'E', 'Estoque e notas'),
    ('SB9', 'E', 'Estoque e notas'),
    ('SD1', 'E', 'Estoque e notas'),
    ('SD2', 'E', 'Estoque e notas'),
    ('SD3', 'E', 'Estoque e notas'),
    ('SF1', 'E', 'Estoque e notas'),
    ('SF2', 'E', 'Estoque e notas'),
    ('SE1', 'E', 'Financeiro'),
    ('SE2', 'E', 'Financeiro'),
    ('SE5', 'E', 'Financeiro'),
    ('SE8', 'E', 'Financeiro'),
    ('FK1', 'E', 'Financeiro'),
    ('FK2', 'E', 'Financeiro'),
    ('FK5', 'E', 'Financeiro'),
    ('FK7', 'E', 'Financeiro'),
    ('SN1', 'E', 'Ativo e contabilidade'),
    ('SN3', 'E', 'Ativo e contabilidade'),
    ('SN4', 'E', 'Ativo e contabilidade'),
    ('CT2', 'E', 'Ativo e contabilidade'),
    ('CQ0', 'E', 'Ativo e contabilidade'),
    ('CQ1', 'E', 'Ativo e contabilidade'),
    ('SRA', 'E', 'Funcionarios e SESMT'),
    ('SRB', 'E', 'Funcionarios e SESMT'),
    ('SRC', 'E', 'Funcionarios e SESMT'),
    ('SRD', 'E', 'Funcionarios e SESMT'),
    ('SRF', 'E', 'Funcionarios e SESMT'),
    ('RGB', 'E', 'Funcionarios e SESMT'),
    ('TN0', 'E', 'Funcionarios e SESMT'),
    ('TM0', 'E', 'Funcionarios e SESMT'),
    ('TMY', 'E', 'Funcionarios e SESMT'),
    ('RA4', 'E', 'Funcionarios e SESMT');

-- Conta os registros de cada tabela pelo conteudo do campo de filial
DECLARE @sql NVARCHAR(MAX);
SET @sql = N'';

SELECT @sql = @sql
     + N'INSERT INTO #contagem SELECT ''' + t.alias + N''''
     + N', SUM(CASE WHEN ' + t.campo + N' = '''' THEN 1 ELSE 0 END)'
     + N', SUM(CASE WHEN ' + t.campo + N' = ''01'' THEN 1 ELSE 0 END)'
     + N', SUM(CASE WHEN ' + t.campo + N' = ''02'' THEN 1 ELSE 0 END)'
     + N', SUM(CASE WHEN ' + t.campo + N' = ''03'' THEN 1 ELSE 0 END)'
     + N' FROM dbo.' + QUOTENAME(t.tabela) + N' WHERE D_E_L_E_T_ = '''';' + NCHAR(10)
FROM (SELECT e.alias, RTRIM(x.X2_ARQUIVO) AS tabela,
             CASE WHEN LEFT(e.alias, 1) = 'S' THEN SUBSTRING(e.alias, 2, 2) ELSE e.alias END + '_FILIAL' AS campo
        FROM #esperado e
        JOIN dbo.SX2990 x ON x.X2_CHAVE = e.alias AND x.D_E_L_E_T_ = '') t
WHERE COL_LENGTH('dbo.' + t.tabela, t.campo) IS NOT NULL;

EXEC sp_executesql @sql;

-- Resultado: as divergencias aparecem primeiro
SELECT e.alias                                 AS Tabela,
       RTRIM(ISNULL(x.X2_NOME, ''))            AS Nome,
       e.grupo                                 AS Grupo,
       x.X2_MODO                               AS Modo_Atual,
       e.modo                                  AS Modo_Sugerido,
       CASE WHEN x.X2_CHAVE IS NULL THEN 'NAO EXISTE NO DICIONARIO'
            WHEN x.X2_MODO = e.modo THEN 'OK'
            WHEN e.modo = 'C'       THEN 'DEVERIA SER COMPARTILHADA'
            ELSE 'DEVERIA SER EXCLUSIVA' END   AS Situacao,
       x.X2_MODOUN                             AS Modo_Unidade,
       x.X2_MODOEMP                            AS Modo_Empresa,
       ISNULL(c.branco, 0)                     AS Reg_Sem_Filial,
       ISNULL(c.f01, 0)                        AS Reg_Filial_01,
       ISNULL(c.f02, 0)                        AS Reg_Filial_02,
       ISNULL(c.f03, 0)                        AS Reg_Filial_03
  FROM #esperado e
  LEFT JOIN dbo.SX2990 x ON x.X2_CHAVE = e.alias AND x.D_E_L_E_T_ = ''
  LEFT JOIN #contagem c ON c.alias = e.alias
 ORDER BY CASE WHEN x.X2_MODO = e.modo THEN 1 ELSE 0 END, e.modo, e.grupo, e.alias;

DROP TABLE #esperado;
DROP TABLE #contagem;
