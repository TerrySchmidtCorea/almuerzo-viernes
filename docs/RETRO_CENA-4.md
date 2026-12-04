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
| T+30 min | **Ale** empieza a devolver cortes que no se comió porque se le enfriaron. Control de calidad estricto en producción. Ver INC-004. |
| T+45 min | **Ale** sigue en producción. La técnica cuestionada en code review pasó todos los tests. |
| T+60 min | **Leo** reporta capacidad al 100%. Llenísimo. Ver INC-005. |
| T+?? | Alguien pide "solo un pedacito más de picanha". Nadie le cree. |
| Postre | **Juan**, que mantuvo perfil bajo todo el almuerzo, pide un solo postre a compartir con **Ale**. Casi no se comparte. Ver INC-006. |
| La cuenta | Nos pasamos del budget. **José** lo soluciona ahí mismo, mágicamente. Ver INC-007. |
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

### INC-004: rechazo de registros por freshness (Ale)
- **Severidad:** baja.
- **Síntoma:** cortes devueltos sin consumir porque se le enfriaron.
- **Root cause:** el SLA de frescura de Ale es más estricto que el del rodizio. Llegaban cortes nuevos más rápido de lo que Ale procesaba los anteriores, y los viejos caducaban en el plato.
- **Observación:** es el mismo recurso que no desayunó para tener más capacidad. Llegó con hambre y con estándares. Las dos cosas a la vez.
- **Action item:** decir "no gracias" a la espada mientras haya backlog en el plato. Procesar en orden (FIFO).

### INC-005: capacidad al 100% (Leo)
- **Severidad:** alta.
- **Síntoma:** Leo quedó llenísimo.
- **Root cause:** mismo de INC-001 (fan-out de carne).
- **Estado:** cerrado como duplicado de INC-001. Se linkean. El equipo tiene un patrón.

### INC-006: deadlock en el postre (Juan y Ale)
- **Severidad:** media (para la amistad).
- **Contexto:** Juan fue el único recurso que corrió todo el almuerzo sin incidentes. Perfil bajo, sin alertas, sin logs. El nodo más estable del cluster.
- **Síntoma:** al final pidió un solo postre a compartir con Ale. Dos procesos, un recurso, un lock. Casi no se comparte.
- **Root cause:** concurrencia sobre un único postre sin estrategia de locking.
- **Action item:** un postre por persona. No es un lujo, es arquitectura.

### INC-007: budget overrun (resuelto por José)
- **Severidad:** crítica, por unos minutos.
- **Síntoma:** a la hora de la cuenta, nos pasamos del budget.
- **Resolución:** José lo solucionó ahí mismo. Mágicamente. Nadie sabe cómo. No hay logs, no hay change request, no hay explicación. Funcionó.
- **Root cause:** fan-out de carne (otra vez) + postres + bebidas, que van aparte.
- **Observación:** el nodo que menos comió (INC-002) fue el que salvó el presupuesto. No pudo con la carne, pero pudo con la cuenta.
- **Postura oficial del equipo:** no se hacen preguntas. Se documenta como "magia de José", known workaround, no reproducible por nadie más.
- **Action item:** José en la mesa en diciembre. Es dependencia crítica.

### Mención especial: Juan
Única ejecución del día sin ningún incidente hasta el postre. Se le reconoce como el recurso más estable del equipo. También el más sospechoso: nadie sabe cuánto comió.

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
| 5 | Procesar los cortes en orden (FIFO) antes de que se enfríen | Ale | Media | CENA-5 |
| 6 | Un postre por persona, para evitar deadlocks | Juan y Ale | Alta | CENA-5 |
| 7 | Averiguar cuánto comió Juan en realidad | El equipo | Baja (nunca lo vamos a saber) | N/A |
| 8 | José en la mesa a la hora de la cuenta (dependencia crítica) | José | Highest | CENA-5 |
| 9 | Documentar cómo hizo José la magia del budget | José | Won't do (la magia no se documenta) | N/A |

## Lecciones aprendidas
1. Si algo funciona en producción, no se toca. Se repite.
2. "Approve = me apunto" es el mejor proceso de aprobación que ha tenido este equipo.
3. El PR más aprobado del equipo es un almuerzo. Se acepta. Se celebra.
