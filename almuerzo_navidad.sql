USE almuerzo;
GO

/* ============================================================
   DRAFT FIX -- DO NOT DEPLOY WITHOUT REVIEW (ni sin hambre, ni sin designated driver)
   Ticket:   CENA-6 (¡ES CENA! Seis PRs después, la key por fin es correcta.)
   Tipo:     hotfix por veto de stakeholder (José, vía Signal, manejando)
   Scope:    con pareja opcional (+1). Pescados y mariscos garantizados (ver docs/MENU_LA_PLANTA.md)
   Owner:    el equipo de datos
   Budget:   la empresa (el aguinaldo queda intacto, gracias)
   Rollback: Picanha (José dice que no)
   Fecha:    TBD, on hold pending confirmación del equipo
   Sede:     La Planta, Ciudad Colón (dirección y horario por confirmar antes del deploy)

   WHY THIS CHANGE -- JUSTIFICATION
   - CENA-5 proponía repetir Picanha. Un stakeholder clave (el mismo de la magia
     del budget, INC-007) respondió: "Picanha de nuevo no".
   - Sin José no hay EXEC dbo.magia_de_jose. No se puede perder ese nodo.
   - La Planta es una cervecería: la arquitectura medallion, pero en vaso.
     Ver docs/PIPELINE_CERVEZA.md.
   - A la carta, sin rodizio: cero ballenas encalladas (INC-001), cero cortes
     fríos devueltos (INC-004).
   ============================================================ */

CREATE OR ALTER PROCEDURE dbo.pop_almuerzo_navidad
    @restaurante        varchar(100) = 'La Planta, Ciudad Colón',  -- [CENA-6 FIX] antes 'Picanha Grill'. Veto de José atendido.
    @sede               varchar(50)  = 'Ciudad Colón',             -- [CENA-6 FIX] ya no es NULL. Progreso.
    @force_rerun        bit          = 0,                          -- [CENA-6 FIX] primera vez que alguien pasa 0. Histórico.
    @desayuno_ale       bit          = 1,                          -- [CENA-6 FIX] sin rodizio no hace falta ayunar. Desayune, Ale.
    @designated_driver  varchar(50)  = NULL                        -- [CENA-6] nadie se ha ofrecido. Ver GUARD abajo.
AS
BEGIN
    SET NOCOUNT ON;

    -- PRE-CHECK: el veto de José fue recibido
    IF NOT EXISTS (SELECT 1 FROM dbo.reviews WHERE reviewer = 'José' AND voto = 'Picanha de nuevo no')
        THROW 50002, 'No se encontró el veto de José. Revise Signal, lo mandó manejando.', 1;

    -- GUARD: designated driver (nuevo en CENA-6, porque ahora hay birra)
    IF @designated_driver IS NULL
        THROW 50003, 'Designated driver NULL. Sin driver no hay deploy. Uber también cuenta.', 1;

    -- El pipeline: bronze -> silver -> gold. Ver docs/PIPELINE_CERVEZA.md
    INSERT INTO dbo.vaso (persona, capa, temperatura)
    SELECT nombre, 'gold', 'fría'   -- SLA de frescura de Ale (INC-004): aplica también a la birra
    FROM dbo.equipo
    WHERE nombre <> @designated_driver;   -- el driver recibe agua con hielo (la invitación sigue en pie desde octubre)

    -- La comida: a la carta. Un plato por persona. Sin espadas, sin fan-out, sin MERGE.
    INSERT INTO dbo.plato (persona, plato)
    SELECT nombre, plato_elegido
    FROM dbo.equipo;   -- tacos, nachos, alitas, hamburguesa, flatbread, corte. Cada uno escoge el suyo.

    -- GUARD: La Planta tiene "Picanha al grill" (₡20,500, 300 g). Nadie le diga a José.
    IF EXISTS (SELECT 1 FROM dbo.plato WHERE persona = 'José' AND plato = 'Picanha al grill')
        THROW 50004, 'José, ¿en serio? Usted vetó Picanha. Se acepta, pero queda en el log.', 1;

    -- GUARD: requisito de stakeholder, pescados y mariscos (10 opciones en el menú, check PASSED)
    IF (SELECT COUNT(*) FROM dbo.menu WHERE proteina IN ('pescado', 'mariscos')) < 1
        THROW 50005, 'Sin opciones de mar. No aplica: hay 10.', 1;

    -- POSTRES: un postre por persona (INC-006). Sigue vigente. Juan, va por usted.
    INSERT INTO dbo.postres (persona, postre)
    SELECT nombre, 'uno propio, sin compartir'
    FROM dbo.equipo;

    -- REGLA DE LA PRIMERA RONDA (José, agosto 2026): "El último que las pase invita a una birra"
    -- Aplica al último en aprobar este PR. Leo queda inscrito aunque "no juega".
    SELECT TOP 1 reviewer AS invita_la_primera_ronda
    FROM dbo.approvals
    WHERE pr = 'CENA-6'
    ORDER BY approved_at DESC;

    -- GUARD: budget (INC-007). Sigue aplicando. Ahora José sí viene.
    IF (SELECT SUM(monto) FROM dbo.cuenta) > (SELECT budget FROM dbo.presupuesto WHERE pagador = 'la empresa')
        EXEC dbo.magia_de_jose;   -- definición no disponible. Nadie la ha visto. Funciona.

    -- POST-CHECK: estado del equipo al llegar a la casa
    SELECT nombre,
           CASE WHEN nombre = @designated_driver THEN 'héroe del día'
                WHEN nombre = 'José'  THEN 'feliz (no era Picanha)'
                WHEN nombre = 'David' THEN 'movilidad completa (primer almuerzo sin INC-001)'
                ELSE 'feliz' END AS estado_post_deploy
    FROM dbo.equipo;

    SELECT 'Nos vemos en ' + @restaurante + '. Feliz Navidad, maes.' AS decision_final;
END
GO

-- Ejecutar la semana próxima, jueves o viernes (para cena abren hasta las 9 p.m. según prensa; confirmar al 6159-5851).
-- No es un Friday deploy, es una Friday cena.
-- EXEC dbo.pop_almuerzo_navidad @designated_driver = '<voluntario>';
