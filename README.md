# Base de datos de una planta de manufactura

Base de datos SQL de una planta ficticia con 3 líneas de producción y 10 máquinas, con 3 meses de datos (septiembre a noviembre de 2026). Respondí 10 preguntas que haría un gerente de planta sobre producción, paros, scrap y OEE.

**Herramientas:** SQLite (DB Browser), SQL, Excel (tablas dinámicas para validar)

> Los datos son simulados, pero están basados en mi experiencia en producción automotriz: reportes de 24 h, scrap, paros y rendimiento.

## Hallazgos principales

### 1. Una sola máquina concentra el 40 % del tiempo de paro
La **Inyectora 1 (M04)**, la máquina más vieja de la planta (instalada en 2016), acumuló **16,020 minutos de paro** en 3 meses: 4.5 veces más que la siguiente máquina. Explica el **79 %** del paro de la línea 2, que por eso tiene **84.4 % de disponibilidad** contra más de 92 % de las otras líneas.
La otra inyectora de la misma línea (M05, de 2021) casi no se para: el problema es la máquina, no el proceso.
**Recomendación:** evaluar mantenimiento mayor o reemplazo de M04. Si parara como M05, la disponibilidad de la línea 2 subiría de 84.4 % a ~95 %.

### 2. El turno nocturno tiene casi el doble de scrap, en las 3 líneas
El turno nocturno tiene **4.13 %** de scrap contra ~2.3 % de los turnos matutino y vespertino. Pasa en **todas las líneas**, así que la causa es del turno, no de una máquina.
**Hipótesis:** menos personal de mantenimiento y supervisión en la noche.
**Recomendación:** revisar qué tipo de defecto sube de noche y la cobertura de personal por turno.

### 3. La pérdida oculta: el rendimiento
El OEE de la planta va de **73 % a 80 %** (la referencia "clase mundial" es 85 %). La línea 2 está abajo por disponibilidad (M04), pero **las 3 líneas** trabajan a solo **~89 % de su velocidad ideal**. Es una pérdida que no aparece en los registros de paros: microparos y arranques lentos.
**Recomendación:** medir microparos para entender la pérdida de velocidad. Como referencia, si el rendimiento llegara al 95 % (meta "clase mundial") y lo demás se mantuviera igual, el OEE de las líneas 1 y 3 pasaría de ~80 % a ~85 %.

| Línea | Disponibilidad | Rendimiento | Calidad | OEE |
|---|---|---|---|---|
| L3 | 93.0 % | 89.0 % | 96.5 % | **79.9 %** |
| L1 | 92.3 % | 88.8 % | 97.2 % | **79.6 %** |
| L2 | 84.4 % | 88.9 % | 97.3 % | **73.0 %** |

## Otros hallazgos
- Las 2 causas de paro más grandes, **ajuste de proceso** y **falta de material**, no son fallas de máquina sino de organización: se pueden atacar sin invertir en equipo.
- Las piezas de pintura (línea 3) tienen **3.5 %** de scrap contra 2.9 % del promedio de la planta.
- **2 de cada 3 órdenes no llegan a su meta** (79 % en la línea 2). Vale la pena revisar si las metas consideran los paros reales.

## Las 10 preguntas
1. Piezas producidas por línea y turno
2. Minutos de paro por causa
3. Top 5 causas de paro del último mes
4. Porcentaje de scrap por número de parte
5. Defectos por tipo y por semana
6. Máquina con más paros
7. Disponibilidad por línea
8. Turno con más scrap
9. Órdenes que no llegaron a su meta
10. OEE por línea

Todas las consultas, con sus hallazgos comentados, están en [`consultas.sql`](consultas.sql). Comprobé 3 de ellas con tablas dinámicas en [`Validacion.xlsx`](Validacion.xlsx).

## Estructura de la base de datos
| Tabla | Filas | Contenido |
|---|---|---|
| `ordenes` | 819 | Una orden por línea, turno y día: meta, piezas producidas, buenas y scrap |
| `paros` | 999 | Cada paro: máquina, causa y minutos |
| `defectos` | 2,634 | Tipo de defecto y piezas afectadas |
| `maquinas` | 10 | Máquina, línea y fecha de instalación |
| `turnos` | 3 | Horario y minutos planeados |

## Cómo usarlo
1. Descarga `planta.db` y ábrelo con [DB Browser for SQLite](https://sqlitebrowser.org/).
2. Abre `consultas.sql` en la pestaña **Execute SQL** y corre cada consulta.

## Sobre mí
Ingeniera química con experiencia en producción automotriz. Estoy enfocando mi carrera en analítica de producción y manufactura inteligente.
