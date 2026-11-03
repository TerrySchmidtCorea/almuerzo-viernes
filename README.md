# cena-viernes

Single source of truth para la cena del equipo del viernes (pagada por la empresa).

## Cómo se vota

Hay un PR por opción (CENA-1 a CENA-4). Los cuatro cambian la misma línea de `cena_viernes.sql`,
así que **solo uno se puede mergear**: los conflictos de merge son a propósito.

1. Abra el PR del restaurante que quiere.
2. **Approve** = voto. Un voto por persona, porfa.
3. El PR con más approvals el jueves a mediodía se mergea (merge commit, como Dios manda).
4. Los demás se cierran sin merge, con respeto.

Ningún PR es draft. Nadie revisa drafts.
