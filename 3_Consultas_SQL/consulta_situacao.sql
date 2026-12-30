-- Situacao das tabelas do compartilhamento (somente consulta)
USE PROTHEUS;
SET LOCK_TIMEOUT 5000;
SELECT o.name AS Tabela, SUM(p.rows) AS Registros
  FROM sys.objects o
  JOIN sys.partitions p ON p.object_id = o.object_id AND p.index_id IN (0, 1)
 WHERE o.type = 'U'
   AND (o.name LIKE 'EVBK[_]%'
        OR o.name IN ('CTT990','CTD990','CTG990','CTE990','CTO990','SE4990','SED990','SF4990','SBM990','SH7990'))
 GROUP BY o.name
 ORDER BY o.name;
SELECT X2_CHAVE AS Tabela, X2_MODO AS Modo
  FROM dbo.SX2990
 WHERE X2_CHAVE IN ('CTT','CTD','CTG','CTE','CTO','SE4','SED','SF4','SBM','SH7','SB5')
   AND D_E_L_E_T_ = ''
 ORDER BY X2_CHAVE;
