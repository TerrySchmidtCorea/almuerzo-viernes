# Pipeline de cerveza: arquitectura medallion en La Planta

**Ticket:** CENA-6
**Data owner:** Costa Rica Craft Brewing Company (dueña de La Planta)
**Data consumers:** el equipo de datos

Llevamos meses explicándole a medio mundo qué es bronze, silver y gold.
Por fin una planta donde se entiende a la primera.

## Lineage

```
  [ malta, lúpulo, agua ]        BRONZE   raw, sin transformar. No se consume.
            |
            v
  [ fermentación ]               SILVER   refinado. Todavía no está listo.
            |
            v
  [ vaso, en la mesa ]           GOLD     listo para consumo del negocio.
            |
            v
  [ el equipo ]                  REPORTING  (sin dashboard, con sonrisas)
```

## Data quality checks

| Check | Regla | Owner | Estado |
|---|---|---|---|
| Freshness | La birra llega fría. Si se calienta, se devuelve. | Ale (SLA definido en INC-004) | Activo |
| Completeness | Un vaso por persona, ninguno vacío por mucho tiempo | El equipo | Activo |
| Uniqueness | Un postre por persona (INC-006) | Juan | Bajo observación |
| Referential integrity | Toda ronda tiene un pagador. Ver regla de la primera ronda. | Último en aprobar el PR | Pendiente |
| Driver not null | `@designated_driver IS NOT NULL` | Voluntario | **FAILED: nadie se ha ofrecido** |

## Regla de la primera ronda

Política vigente desde agosto 2026, autor José:

> "El último que las pase invita a una birra"

Aplicada a este PR: el último en aprobar invita la primera ronda.
Leo respondió en su momento "yo no juego". Queda inscrito igual. Así funcionan las políticas.

## Comida (a la carta, sin rodizio)

Según una guía de viaje: tacos, nachos, alitas, ensaladas, hamburguesas, pizzas tipo flatbread y cortes.
Menú exacto, precios y horario: **por confirmar** antes del deploy.

Beneficios vs CENA-4:
- Sin espadas: cero fan-out de carne, cero ballenas (INC-001).
- Un plato por persona: el que quiera repetir, repite, pero lo pide él.
- No hace falta ayunar desde el desayuno (INC-003). Desayune, Ale.

## Pendiente antes del deploy

- [ ] Confirmar dirección (una nota de 2016 la ubica en Brasil de Mora; la más reciente dice que el primer local fue en Ciudad Colón)
- [ ] Confirmar horario (una nota de prensa dice almuerzo desde las 12 m.d.; puede estar desactualizado)
- [ ] Designated driver o Uber (no negociable)
- [ ] Fecha
