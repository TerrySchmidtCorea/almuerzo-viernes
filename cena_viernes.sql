USE cena;
GO

/* ============================================================
   DRAFT FIX -- DO NOT DEPLOY WITHOUT REVIEW (ni sin hambre)
   Ticket:   CENA-2
   Rollback: pedir pizza
   Owner:    el equipo de datos
   Budget:   la empresa
   ============================================================ */
DECLARE @restaurante varchar(100) = 'Algo por Santa Ana';  -- [CENA-2 FIX]

IF @restaurante IS NULL
    THROW 50000, 'Cena del viernes sin decidir. Hambre en aumento.', 1;

SELECT 'Nos vemos el viernes en ' + @restaurante AS decision_final;
GO
