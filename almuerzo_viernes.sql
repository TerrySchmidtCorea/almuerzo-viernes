USE almuerzo;
GO

/* ============================================================
   DRAFT FIX -- DO NOT DEPLOY WITHOUT REVIEW (ni sin hambre)
   Ticket:   CENA-4 (la key dice CENA, es almuerzo: ver errata)
   Rollback: pedir pizza
   Deploy:   viernes 11:30 (abren 11:30)
   Owner:    el equipo de datos
   Budget:   la empresa
   ============================================================ */
DECLARE @restaurante varchar(100) = 'Picanha Grill, Sabana Sur';  -- [CENA-4 FIX]

IF @restaurante IS NULL
    THROW 50000, 'Almuerzo del viernes sin decidir. Hambre en aumento.', 1;

SELECT 'Nos vemos el viernes en ' + @restaurante AS decision_final;
GO
