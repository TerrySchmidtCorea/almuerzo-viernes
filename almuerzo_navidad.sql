USE almuerzo;
GO

/* ============================================================
   DRAFT FIX -- DO NOT DEPLOY WITHOUT REVIEW (ni sin hambre, ni sin espíritu navideño)
   Ticket:   CENA-5 (sigue diciendo CENA. Sigue siendo almuerzo. Ya es tradición.)
   Tipo:     re-run de un job exitoso (CENA-4, ver docs/RETRO_CENA-4.md)
   Owner:    el equipo de datos
   Budget:   la empresa (el aguinaldo queda intacto, gracias)
   Rollback: tamales
   Fecha:    TBD, on hold pending confirmación del equipo
   Sede:     TBD (Sabana Sur o Plaza Heredia, ver drift en la retro)

   WHY THIS CHANGE -- JUSTIFICATION
   - CENA-4 corrió en producción con 0 rollbacks y 3 incidentes, todos de capacidad,
     ninguno del restaurante.
   - Regla del equipo: si funciona en producción, no se toca. Se repite.
   - Alternativas evaluadas: ver PR. Todas perdieron contra la picanha.
   ============================================================ */

CREATE OR ALTER PROCEDURE dbo.pop_almuerzo_navidad
    @restaurante   varchar(100) = 'Picanha Grill',   -- [CENA-5] mismo de CENA-4, no es copy-paste, es consistencia
    @sede          varchar(50)  = NULL,              -- on hold pending votación
    @force_rerun   bit          = 1,                 -- siempre 1. Nadie va a pasar 0.
    @desayuno_ale  bit          = 0                  -- known workaround de CENA-4 (INC-003). No se recomienda. Funciona.
AS
BEGIN
    SET NOCOUNT ON;

    -- PRE-CHECK: el job anterior fue exitoso
    IF NOT EXISTS (SELECT 1 FROM dbo.almuerzos WHERE ticket = 'CENA-4' AND resultado = 'exito rotundo')
        THROW 50001, 'Imposible. CENA-4 fue un éxito. Revise la conexión.', 1;

    -- GUARD: capacity planning (action item #2 de la retro)
    IF EXISTS (SELECT 1 FROM dbo.equipo WHERE nombre = 'José' AND capacity_planning_completado = 0)
        PRINT 'WARNING: nodo José sin escalar verticalmente. Se recomienda ir directo a la picanha y saltarse las ensaladas.';

    -- GUARD: no deploys a ciegas
    IF @sede IS NULL
        PRINT 'Sede on hold pending votación. El hambre no espera, pero el equipo sí.';

    -- El rodizio: MERGE sin DELETE. Nadie le quita la carne a nadie.
    MERGE dbo.plato AS destino
    USING dbo.espadas_del_rodizio AS origen
        ON destino.persona = origen.persona_mas_cercana
    WHEN NOT MATCHED THEN
        INSERT (persona, corte) VALUES (origen.persona_mas_cercana, origen.corte)
    WHEN MATCHED THEN
        UPDATE SET destino.cantidad = destino.cantidad + 1;  -- WHEN MATCHED AND lleno = 1: no implementado. A propósito.

    -- GUARD: freshness (INC-004). Procesar en orden, no aceptar espada con backlog en el plato.
    IF EXISTS (SELECT 1 FROM dbo.plato WHERE persona = 'Ale' AND temperatura = 'fria')
        PRINT 'WARNING: backlog en el plato de Ale. Diga "no gracias" a la espada.';

    -- POSTRES: un postre por persona (INC-006). Prohibido compartir: dos procesos + un postre = deadlock.
    INSERT INTO dbo.postres (persona, postre)
    SELECT nombre, 'uno propio, sin compartir'
    FROM dbo.equipo;   -- incluye a Juan y a Ale, cada uno con el suyo

    -- GUARD: budget (INC-007). Si nos pasamos, no se hace rollback: se llama a José.
    IF (SELECT SUM(monto) FROM dbo.cuenta) > (SELECT budget FROM dbo.presupuesto WHERE pagador = 'la empresa')
        EXEC dbo.magia_de_jose;   -- definición no disponible. Nadie la ha visto. Funciona.

    -- POST-CHECK: estado del equipo al llegar a la casa (ver INC-001)
    SELECT nombre,
           CASE WHEN nombre = 'David' THEN 'encallado como ballena (esperado)'
                WHEN nombre = 'Leo'   THEN 'llenísimo (duplicado de David)'
                WHEN nombre = 'Juan'  THEN 'perfil bajo, sin logs (sospechoso)'
                ELSE 'feliz' END AS estado_post_deploy
    FROM dbo.equipo;

    SELECT 'Repetimos ' + @restaurante + '. Feliz Navidad, maes.' AS decision_final;
END
GO

-- Ejecutar en diciembre. Viernes a las 11:30 (abren 11:30). No es un Friday deploy, es un Friday almuerzo.
-- EXEC dbo.pop_almuerzo_navidad @force_rerun = 1;
