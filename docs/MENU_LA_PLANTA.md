# Diccionario de datos: menú de La Planta Brew Pub

**Ticket:** CENA-6
**Fuente:** menú oficial de La Planta (8 páginas, fotos en `docs/menu_la_planta/`)
**Data owner:** Costa Rica's Craft Brew Co.
**Ubicación:** Brasil de Mora, Ciudad Colón (confirmado por el menú; las dos notas de prensa tenían razón)
**Reservaciones:** WhatsApp 6159-5851
**Moneda:** colones. **Todos los precios incluyen impuesto de ventas y servicio** (el menú lo dice en cada página; José, esto le facilita la magia).
**Horario:** no viene en el menú. Una nota de prensa dice jueves a sábado hasta las 9 p.m. (domingo a miércoles cierra a las 6 p.m.): para una CENA, jueves o viernes. Confirmar por WhatsApp.

> Slogan de la fuente: *"Don't worry, beer happy"*. Se adopta como principio de arquitectura.

---

## 🚨 Hallazgo crítico de data quality

| Tabla | Registro | Precio | Hallazgo |
|---|---|---|---|
| `dbo.fuertes` | **Picanha al grill** (300 g) | ₡20,500 | **La Planta tiene Picanha.** |

- José vetó Picanha ("Picanha de nuevo no", vía Signal, manejando).
- La Planta tiene Picanha.
- **Decisión del equipo:** nadie le dice a José. Si lo pide él, es su decisión y no cuenta como rollback.
- Dato para el post-mortem: la Picanha sola aquí (₡20,500) cuesta más que el rodizio completo de Picanha Grill con la promo de noviembre (₡37,000 por dos + bebida = ₡18,500 por cabeza). Se documenta, no se comenta.

---

## ✅ Requisito de stakeholder: pescados y mariscos

Nuevo requisito (Signal, 2026-12-07): uno de los +1 confirmados solo come pescados y mariscos como proteína animal. Cobertura del menú:

| Opción | Precio | Página |
|---|---|---|
| Ceviche de corvina | ₡5,000 | 2 |
| Tiradito de pescado (estilo peruano) | ₡6,500 | 2 |
| Camarón tropical (camarón, mango, aguacate) | ₡8,000 | 2 |
| Ensalada César + salmón o camarones | ₡7,500 | 2 |
| Papa nacho de camarón | ₡6,000 | 2 |
| Camarones empanizados | ₡5,500 | 2 |
| Dedos de pescado | ₡5,000 | 2 |
| Shrimp taco y aguacate | ₡7,500 | 3 |
| Fish taco | ₡6,000 | 3 |
| Quesadilla de camarón | ₡5,500 | 4 |

**Resultado: 10 opciones. Check PASSED.** (El Surf n' Turf y la hamburguesa Coral llevan camarón pero también carne: no califican.)

---

## `dbo.antojos_para_birrear` (página 2)

| Item | Precio | Nota del data steward |
|---|---|---|
| Chifrijo | ₡5,800 | Clásico. Sin observaciones. |
| Chicharrón y yuca al mojo | ₡5,500 | |
| Ceviche de corvina | ₡5,000 | |
| Papa nacho de camarón | ₡6,000 | |
| Nachos de pulled pork | ₡6,000 | |
| Patacones | ₡4,000 | |
| Trío de patacones mixtos con carne | ₡5,500 | |
| Alitas BBQ o búfalo 500 g | ₡5,500 | |
| Alitas BBQ o búfalo 1 kg | ₡9,500 | El menú dice **"para compartir"**. Ver INC-006 antes de ordenar. Juan y Ale: no. |
| Dedos de pescado | ₡5,000 | |
| Camarones empanizados | ₡5,500 | |
| Boneless de pollo | ₡5,000 | |
| Papas fritas / Aros de cebolla / Camotes dulces fritos | ₡2,500 c/u | |

## `dbo.ceviches_ensaladas` (página 2)

| Item | Precio | Nota |
|---|---|---|
| Ensalada César | ₡5,000 | + ₡2,500 por pollo, salmón, lomito o camarones |
| Capresse La Planta | ₡6,000 | Con focaccia recién hecha |
| Tiradito de pescado | ₡6,500 | Estilo peruano |
| Camarón tropical | ₡8,000 | Camarón, mango y aguacate |

## `dbo.tacos` (página 3: "Pa' los taco lovers")

| Item | Precio | Nota |
|---|---|---|
| La Planta Taco | ₡6,500 | Pollo, brisket y pulled pork |
| Dúo de tacos | ₡8,500 | |
| Shrimp taco y aguacate | ₡7,500 | |
| Fish taco | ₡6,000 | |
| Tacos mixtos | ₡11,500 | "Compartí en tu mesa": 10 tortillas, 4 guarniciones. Alto riesgo de deadlock. |
| Guarniciones extra | ₡900 | Jalapeño, chile caribeño, mozzarella, aguacate, piña |

## `dbo.hamburguesas` (página 4, street food; cada una con 1 acompañamiento: papas, aros de camote o bastones de camote)

| Item | Precio | Nota del data steward |
|---|---|---|
| Indómito | ₡8,500 | Angus 7 oz, tocineta, guacamole, hongos. |
| La Següita | ₡7,000 | Vegetariana (garbanzo, plátano maduro). |
| Libertas | ₡6,500 | Pollo empanizado. Recomendada para José después de una semana de "probar la libertad" en Corcovado. |
| **Triple Malacrianza** | ₡8,500 | Triple torta, triple queso, tocineta, aros de cebolla. **Candidata oficial a INC-001 (ballena)**. David, con cuidado. |
| Coral | ₡8,500 | Pulled pork + camarones. |

## `dbo.wraps_sandwiches` (página 4)

| Item | Precio |
|---|---|
| Wrap La Terraza | ₡7,000 |
| Wrap vegetariano | ₡7,000 |
| Pulled pork sándwich | ₡7,000 |
| Brisket sándwich (ahumado 6 horas) | ₡7,000 |
| Quesadillas: camarón / pollo / mixtas | ₡5,500 / ₡4,900 / ₡5,500 |

## `dbo.flatbreads` (página 5, "recomendado para 2 personas", 16 ingredientes a escoger)

| Item | Precio | Ingredientes |
|---|---|---|
| Básica La Planta | ₡9,000 | 2 a escoger |
| La Craft | ₡10,000 | 4 a escoger |
| La Cervecera | ₡11,000 | 6 a escoger |

Nota: "recomendado para 2 personas" = compartido = riesgo INC-006. Se permite solo con acuerdo previo por escrito (un approve en este PR cuenta).

## `dbo.fuertes` (página 5, cada uno con 2 acompañamientos: puré, ensalada, papa crocante o espárragos al grill)

| Item | Precio | Nota |
|---|---|---|
| Tabla parrillera | ₡14,500 | Chorizo argentino, lomito, fajitas de pollo. |
| Lomito Malacrianza | ₡10,900 | 250 g. |
| Pechuga de pollo al grill | ₡7,500 | |
| Surf n' Turf | ₡16,500 | 300 g de ribeye + camarones. |
| **Picanha al grill** | ₡20,500 | **Ver hallazgo crítico arriba. Nadie le diga a José.** |
| Ribeye | ₡25,500 | 400 g. El más caro del menú. Requiere `EXEC dbo.magia_de_jose`. |

## `dbo.postres` (página 6: "¿Y ahora un postrecito?")

| Item | Precio | Nota |
|---|---|---|
| New York cheesecake | ₡3,800 | |
| **Beer float** | ₡3,500 | Helado de vainilla en cerveza oscura. Postre y pipeline al mismo tiempo. |
| Pie de limón | ₡3,500 | |
| Choco brownie con helado | ₡3,500 | |

**Regla vigente (INC-006): un postre por persona.** A ₡3,500 nadie tiene excusa para pedir uno solo por hueso. Juan, esto va por usted.

## `dbo.cervezas` (página 8, la capa gold)

| Formato | Coral Lager | Libertas, Malacrianza, Marbella, Nubes de Cas, Pasión de Maracuyá, Segua, Stout / TAP IT | Indómito |
|---|---|---|---|
| Cañita | ₡1,500 | ₡1,700 | ₡1,800 |
| Pinta | ₡3,000 | ₡3,500 | ₡3,800 |

- **Flight** (5 estilos x 3 oz): **₡3,000**. Básicamente un `SELECT TOP 5` de la capa gold. Ideal para el que no se decide (o sea, todos: ver CENA-0).
- Nombres que coinciden entre birras y hamburguesas (Libertas, Malacrianza, Indómito, Coral): un join natural. Se recomienda pedirlas en pareja por consistencia del modelo.
- Cerveza nacional: Imperial, Pilsen, Bavaria, Heineken (₡3,000 a ₡3,500).

## `dbo.bebidas_naturales` (página 8, para el designated driver)

| Item | Precio |
|---|---|
| Sandía hierbabuena / Limonada hierbabuena / Piña albahaca | ₡2,500 |
| Jamaica o mora gaseosa artesanal, mango frozen | ₡2,500 |
| Botella con agua | ₡1,500 |

## `dbo.cocteles` y `dbo.tragos` (página 7)

Más de 30 cócteles (₡4,500 a ₡6,500, incluyendo Mezcal IPA y Sangría La Planta) y tragos (₡2,500 a ₡12,000). Fuera de scope para un almuerzo de viernes. Se documentan para el que pregunte. Ver foto.

## `dbo.kids_zone` (página 6)

Boneless, dedos de pescado, papas y mini flatbread (₡2,500 a ₡4,000). Fuera de scope. A menos que alguien se lo pida por hueso.

---

## Estimación de costo por persona (para la magia de José)

| Escenario | Plato | Bebida | Postre | Total aprox. |
|---|---|---|---|---|
| Moderado | Hamburguesa o tacos (~₡7,000 a ₡8,500) | Pinta (₡3,500) | Uno propio (₡3,500) | **~₡14,000 a ₡15,500** |
| Con flight | Igual | Flight (₡3,000) | ₡3,500 | ~₡13,500 a ₡15,000 |
| Designated driver | Igual | Natural (₡2,500) | ₡3,500 | ~₡13,000 a ₡14,500 |
| José pide Picanha a escondidas | ₡20,500 | Pinta | Postre | ~₡27,500 (y un veto que se cae) |

Todo con impuesto y servicio incluidos.
- Solo el equipo (6), escenario moderado: **~₡85,000 a ₡95,000**.
- Con +1 (hasta ~12 personas): **~₡170,000 a ₡190,000**.
- Budget: aprobado (monto en Signal, no en el repo). Fecha: por confirmar.

## Fotos del menú

| | |
|---|---|
| ![Portada](menu_la_planta/pagina_1.jpg) | ![Antojos y ceviches](menu_la_planta/pagina_2.jpg) |
| ![Tacos](menu_la_planta/pagina_3.jpg) | ![Hamburguesas y street food](menu_la_planta/pagina_4.jpg) |
| ![Flatbreads y fuertes](menu_la_planta/pagina_5.jpg) | ![Kids y postres](menu_la_planta/pagina_6.jpg) |
| ![Cócteles y tragos](menu_la_planta/pagina_7.jpg) | ![Cervezas](menu_la_planta/pagina_8.jpg) |
