USE almuerzo;
GO

/* ============================================================
   FIX -- NOT LIVE (nadie se decide desde el lunes)
   Ticket:   CENA-0
   Owner:    el equipo de datos
   Budget:   la empresa
   ============================================================ */
DECLARE @restaurante varchar(100) = NULL;  -- TODO: alguien decida porfa

IF @restaurante IS NULL
    THROW 50000, 'Almuerzo del viernes sin decidir. Hambre en aumento.', 1;

SELECT 'Nos vemos el viernes en ' + @restaurante AS decision_final;
GO
