-- Somente consulta. Rode uma parte de cada vez.
USE PROTHEUS;

-- 1. Parametros de estado e ICMS por filial
SELECT X6_FIL, X6_VAR, X6_CONTEUD
  FROM SX6990
 WHERE X6_VAR IN ('MV_ESTADO', 'MV_ICMPAD', 'MV_ESTICM', 'MV_NORTE') AND D_E_L_E_T_ = ''
 ORDER BY X6_VAR, X6_FIL;

-- 2. Calendario contabil
SELECT CTG_CALEND, CTG_EXERC, CTG_PERIOD, CTG_DTINI, CTG_DTFIM, CTG_STATUS
  FROM CTG990
 WHERE D_E_L_E_T_ = ''
 ORDER BY CTG_CALEND, CTG_PERIOD;

-- 3. Cadastro das filiais
SELECT M0_CODFIL, M0_FILIAL, M0_CGC, M0_INSC, M0_ESTENT, M0_CIDENT, M0_CODMUN
  FROM SYS_COMPANY
 WHERE M0_CODIGO = '99' AND D_E_L_E_T_ = ''
 ORDER BY M0_CODFIL;

-- 4. Funcionarios e historico salarial
SELECT o.name AS Tabela, SUM(p.rows) AS Registros
  FROM sys.objects o
  JOIN sys.partitions p ON p.object_id = o.object_id AND p.index_id IN (0, 1)
 WHERE o.name IN ('SRA990', 'SR3990', 'SR7990')
 GROUP BY o.name;
