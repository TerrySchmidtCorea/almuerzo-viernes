# Post-incident review: CENA-4 (Picanha Grill, noviembre 2026)

**Formato:** blameless. Aquí nadie tiene la culpa de nada. Excepto la picanha.
**Severidad general:** SEV-0 (de felicidad).
**Estado:** cerrado. El equipo, no tanto: tardó como dos días en digerir.

## Resumen

El PR #4 (CENA-4) recibió 5 approvals y se deployó en producción (el estómago del equipo) en noviembre 2026. El deploy fue exitoso. Hubo incidentes menores de capacidad, todos documentados abajo, ninguno con pérdida de datos. Sí con pérdida de movilidad.

## Drift entre el PR y producción

El PR decía **Sabana Sur**. Producción corrió en **Plaza Heredia**.
Como todo buen deploy de este equipo: lo que está en el repo y lo que está en vivo no coinciden, y nadie se sorprende. Se documenta, no se corrige.

## Línea de tiempo

| Hora | Evento |
|---|---|
| T-5h | **Ale** salta el desayuno a propósito. Estrategia de "ayuno pre-deploy" para llegar con más capacidad disponible. |
| T-5h + 1 min | Code review informal del equipo: "dudo de la técnica". |
| T-0 | Llega la primera espada. Se cancelan todas las reuniones mentales del resto del día. |
| T+15 min | **José** alcanza el límite de memoria del nodo. Throttling activado. Sigue en la mesa por solidaridad. |
| T+45 min | **Ale** sigue en producción. La técnica cuestionada en code review pasó todos los tests. |
| T+?? | Alguien pide "solo un pedacito más de picanha". Nadie le cree. |
| Llegada a casa | **David** reporta que llegó a la casa y se encalló como una ballena. Ver INC-001. |

## Incidentes

### INC-001: recurso encallado en sofá (David)
- **Severidad:** alta.
- **Síntoma:** al llegar a la casa, el recurso quedó encallado como una ballena. Sin respuesta a pings.
- **Impacto:** el sofá.
- **Root cause:** fan-out de carne. 1 persona x 12 cortes = 12 filas por persona. Ya estaba documentado en el PR #4 como "feature, no bug". Se confirma: feature.
- **Resolución:** tiempo y gravedad. Sin intervención humana.
- **Action item:** ninguno. El sistema se comportó como fue diseñado.

### INC-002: capacity limit alcanzado temprano (José)
- **Severidad:** media.
- **Síntoma:** el nodo José dejó de aceptar carga a los pocos minutos. "No aguantó".
- **Root cause:** provisionamiento insuficiente para un rodizio de 12 cortes. Escaló horizontalmente (ensaladas) cuando había que escalar verticalmente (picanha).
- **Action item:** plan de capacity planning antes de diciembre. Ver CENA-5.

### INC-003: técnica no estándar en producción (Ale)
- **Severidad:** ninguna. Fue un éxito.
- **Descripción:** se deployó un cambio no aprobado (no desayunar) directamente en producción. Normalmente esto sería grave. Funcionó.
- **Postura oficial del equipo:** dudamos de la técnica. Pero le funcionó. Se documenta como known workaround, no como best practice.

## Qué salió bien
- 5 de 5 approvals, cero drafts.
- Cero rollbacks a pizza.
- Cero discusiones sobre a dónde ir (récord histórico del repo, ver CENA-1 a CENA-3).
- La picanha. Toda.

## Qué salió mal
- Nadie volvió a ser productivo ese día.
- El botón del pantalón (múltiples reportes, sin ticket formal).

## Action items

| # | Acción | Owner | Prioridad | Ticket |
|---|---|---|---|---|
| 1 | **Repetir.** | El equipo | Highest | CENA-5 |
| 2 | Capacity planning para José | José | Alta | CENA-5 |
| 3 | Evaluar si la técnica de Ale escala al equipo | Ale | Media (bajo observación) | CENA-5 |
| 4 | Tener sofá disponible para David al llegar | David | Baja (ya lo tiene) | N/A |

## Lecciones aprendidas
1. Si algo funciona en producción, no se toca. Se repite.
2. "Approve = me apunto" es el mejor proceso de aprobación que ha tenido este equipo.
3. El PR más aprobado del equipo es un almuerzo. Se acepta. Se celebra.
