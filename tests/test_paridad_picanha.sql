USE almuerzo;
GO

/* ============================================================
   INVESTIGATION -- READ-ONLY, NO CHANGES IN THIS FILE (solo antojos)
   Ticket: CENA-5
   Prueba de paridad: Picanha noviembre (CENA-4) vs Picanha diciembre (CENA-5)
   Veredicto esperado: A (idéntico). Mejora: ninguna necesaria.
   ============================================================ */

-- CHECK 1: diferencias de menú entre noviembre y diciembre
SELECT corte FROM dbo.picanha_noviembre
EXCEPT
SELECT corte FROM dbo.picanha_diciembre;
-- Resultado esperado: 0 filas. Si sale algo, es que agregaron otro corte, y eso tampoco es un problema.
GO

-- CHECK 2: ¿alguien del equipo se arrepiente de CENA-4?
SELECT COUNT(*) AS arrepentidos
FROM dbo.equipo
WHERE se_arrepiente_de_cena_4 = 1;
-- Resultado: 0. David tampoco, aunque quedó encallado.
GO

-- CHECK 3: ¿la técnica de Ale (no desayunar) es reproducible?
SELECT 'Ale' AS sujeto,
       'no desayunó' AS tecnica,
       'dudamos' AS opinion_del_equipo,
       'le funcionó' AS resultado;
-- PASS. Con reservas.
GO

-- CHECK 4: capacidad de José
SELECT 'José' AS nodo,
       'no aguantó' AS estado_cena_4,
       'pendiente de escalar' AS estado_cena_5;
-- KNOWN ISSUE. No bloquea el deploy.
GO
