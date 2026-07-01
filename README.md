# My Auto Money Balance App

App Flutter open source, local-first y multiplataforma para llevar control personal de gastos, ingresos y tarjetas de credito.

La idea central es simple: el usuario no conecta cuentas bancarias ni sube datos a un servidor. La app vive en el celular, ayuda a capturar movimientos con el menor esfuerzo posible y mantiene un calendario claro de cortes, pagos, MSI, suscripciones y montos de tarjetas.

## Estado del proyecto

Este repositorio esta en fase de planeacion tecnica. Los archivos actuales definen:

- Alcance del producto y MVP.
- Configuracion inicial de Flutter en `pubspec.yaml`.
- Reglas base de analisis en `analysis_options.yaml`.
- Plan funcional legible por humanos y maquinas en `docs/product_plan.yaml`.
- Notas de investigacion en `docs/research_insights.md`.
- Licencia MIT y autores del proyecto.

## Plataforma objetivo

### Android

Android tendra la experiencia mas automatizada porque permite crear un `NotificationListenerService` con permiso explicito del usuario. Con eso la app puede escuchar notificaciones de apps bancarias seleccionadas y convertirlas en movimientos sugeridos.

### iOS

iOS sera parte del producto desde el inicio, pero con una estrategia distinta: Apple no permite que una app lea las notificaciones de otras apps bancarias. Para que iOS sea util de verdad, el MVP debe incluir captura rapida, importacion de CSV, OCR de estados de cuenta o screenshots, recordatorios locales, widgets y una bandeja de revision igual de cuidada que Android.

## Diferencia por plataforma

| Area | Android | iOS |
| --- | --- | --- |
| Registro de tarjetas | Si | Si |
| Cortes, fechas limite y recordatorios | Si | Si |
| Movimientos manuales | Si | Si |
| Lectura de notificaciones bancarias | Si, con permiso del usuario | No disponible por restriccion del sistema |
| OCR de estados de cuenta o screenshots | Si | Si |
| Importacion CSV/archivo | Si | Si |
| Exportacion local | Si | Si |
| Backup cifrado local | Si | Si |

## Principios del producto

- Local-first: los datos se guardan en el dispositivo.
- Single user: sin cuentas, sin login y sin backend obligatorio.
- Privacidad por defecto: no se piden credenciales bancarias.
- Confirmacion antes de confiar: las notificaciones se convierten en movimientos sugeridos si la confianza del parser no es alta.
- Tarjetas primero: el manejo de corte, fecha limite, saldo y recordatorios es prioridad del MVP.
- Manual siempre disponible: todo lo detectado automaticamente debe poder corregirse, dividirse, recategorizarse o capturarse a mano.
- Mismo valor en iOS y Android: la automatizacion cambia por plataforma, pero la utilidad principal debe sentirse completa en ambas.
- Codigo abierto desde el inicio: decisiones tecnicas, privacidad y formatos deben ser revisables por la comunidad.

## MVP

1. Registro de tarjetas de credito.
2. Fechas de corte y limite de pago por tarjeta.
3. Recordatorios configurables antes del corte y antes del pago.
4. Captura manual de gastos, ingresos, pagos y transferencias.
5. Importacion de CSV y archivos locales.
6. OCR local de screenshots o estados de cuenta para extraer movimientos.
7. Lectura de notificaciones bancarias en Android.
8. Parser inicial para detectar monto, tipo, comercio, tarjeta/cuenta y fecha.
9. Bandeja de revision para movimientos detectados con baja confianza.
10. Dashboard mensual con ingresos, egresos, gasto por tarjeta y pagos proximos.
11. Base de datos local cifrada o protegida con llave guardada en almacenamiento seguro.
12. Exportacion local opcional a CSV/JSON.

## Direccion basada en investigacion

La investigacion inicial esta resumida en `docs/research_insights.md`. Las decisiones mas importantes para este producto son:

- La app debe ayudar a planear, no solo registrar el pasado.
- Los recordatorios de pago de tarjeta deben ser de primera clase.
- El flujo de tarjetas debe mostrar corte, fecha limite, pago para no generar intereses, pago minimo y MSI.
- La captura manual debe ser rapida porque algunas personas la prefieren para mantener conciencia del gasto.
- La privacidad debe ser un diferenciador real: sin login obligatorio, sin agregadores bancarios y sin monetizacion de datos financieros personales.
- La app debe importar y exportar facil, porque mucha gente sigue confiando en hojas de calculo.
- La UX debe evitar culpa y ruido: mostrar prioridades, riesgos y siguientes acciones.

## Ideas de producto

Estas ideas no son necesarias todas en el MVP, pero hacen que la app pueda ser mucho mas util:

- Modo totalero: prioriza pagar el monto para no generar intereses.
- Semaforo por tarjeta: verde si esta controlada, amarillo si el corte esta cerca, rojo si la fecha limite esta cerca o el pago no esta marcado.
- Calendario de liquidez: cruza fechas de pago de tarjetas con quincenas, nomina o ingresos esperados.
- MSI manager: lista compras a meses sin intereses, mensualidad, meses restantes y tarjeta asociada.
- Suscripciones por tarjeta: detecta cargos recurrentes y muestra a que tarjeta estan cargados.
- Pago simulado: permite probar "si pago X hoy, cuanto queda pendiente".
- Recordatorios escalonados: antes del corte, al corte, 7/3/1 dias antes de fecha limite y recordatorio persistente hasta marcar pagado.
- Bandeja cero friccion: aceptar, editar, dividir, mover de tarjeta o ignorar un movimiento en pocos taps.
- Alias de comercios: "AMZN Mktp" se muestra como "Amazon".
- Reglas locales editables: el usuario puede ensenarle a la app como clasificar un texto o comercio.
- Widgets: proximos pagos y tarjetas en riesgo desde la pantalla de inicio.
- Exportacion transparente: CSV/JSON para que el usuario pueda irse cuando quiera.

## Funciones clave

### Manejador de tarjetas

Cada tarjeta debe guardar:

- Nombre visible.
- Banco o emisor.
- Ultimos 4 digitos.
- Dia de corte.
- Dia limite de pago o dias despues del corte.
- Limite de credito.
- Saldo actual estimado.
- Pago total del periodo.
- Pago minimo, si el usuario quiere capturarlo.
- Pago para no generar intereses.
- Tasa anual o CAT opcional.
- Compras a MSI activas.
- Color o icono para identificarla rapido.
- Recordatorios activos.

La app debe calcular:

- Ciclo actual.
- Proximo corte.
- Proxima fecha limite de pago.
- Dias restantes para pagar.
- Gastos acumulados del ciclo.
- Pago pendiente estimado.
- Credito disponible estimado.
- Utilizacion de credito estimada.
- Monto mensual comprometido por MSI.
- Estado de riesgo de pago.

Regla sugerida para ciclos:

- El ciclo inicia el dia siguiente al corte anterior.
- El ciclo termina en el dia de corte actual.
- Si un mes no tiene el dia configurado, se usa el ultimo dia del mes.
- La fecha limite puede calcularse con dias despues del corte o fijarse como dia especifico del mes, segun el banco.

### Movimientos

Tipos iniciales:

- Gasto.
- Ingreso.
- Pago de tarjeta.
- Transferencia entre cuentas propias.
- Ajuste.

Campos recomendados:

- Monto.
- Moneda.
- Fecha del movimiento.
- Fecha de deteccion.
- Descripcion.
- Comercio o contraparte.
- Categoria.
- Cuenta o tarjeta relacionada.
- Fuente: manual, notificacion, importacion.
- Estado: sugerido, confirmado, ignorado.
- Confianza del parser.

### Lectura de notificaciones

Flujo propuesto en Android:

1. El usuario activa el permiso de acceso a notificaciones.
2. Elige que apps bancarias quiere monitorear.
3. La app escucha titulo, texto, app origen y fecha de la notificacion.
4. Se eliminan datos innecesarios antes de guardar.
5. Se calcula una huella para evitar duplicados.
6. Se aplican reglas por banco/app.
7. Si el resultado es claro, se crea un movimiento confirmado o sugerido segun preferencia.
8. Si el resultado es ambiguo, se manda a bandeja de revision.

Datos minimos a guardar de una notificacion:

- Paquete de la app origen.
- Titulo normalizado.
- Texto normalizado.
- Fecha de publicacion.
- Hash de deduplicacion.
- Movimiento detectado, si aplica.

No se deben guardar notificaciones completas de forma indefinida si no aportan a un movimiento.

### Captura iOS

Flujo propuesto para iOS:

1. El usuario registra tarjetas y fechas clave igual que en Android.
2. La app ofrece captura rapida desde la pantalla principal.
3. El usuario puede importar CSV de bancos que lo permitan.
4. El usuario puede tomar foto o subir screenshot/estado de cuenta para OCR local.
5. La app extrae posibles movimientos y los manda a bandeja de revision.
6. Las reglas de comercios, categorias y tarjetas funcionan igual que en Android.
7. Los recordatorios locales, widgets y calendario mantienen el valor principal aunque no exista lectura de notificaciones de terceros.

### Parsers

Los bancos cambian textos de notificaciones. Por eso el parser debe ser configurable y versionado.

Primer enfoque:

- Reglas por paquete de app bancaria.
- Expresiones regulares para montos.
- Palabras clave para clasificar ingreso, gasto, pago y transferencia.
- Extraccion opcional de comercio.
- Deteccion de ultimos 4 digitos cuando aparezcan.
- Puntaje de confianza.

Ejemplos de reglas:

- Si contiene `compra`, `cargo`, `consumo` o `pago con tarjeta`: probable gasto.
- Si contiene `deposito`, `transferencia recibida`, `abono`: probable ingreso.
- Si contiene `pago recibido`, `pago a tarjeta`, `tu pago fue aplicado`: probable pago de tarjeta.
- Si contiene monto pero no tipo claro: enviar a revision.

### Importacion y OCR

Formatos iniciales:

- CSV exportado por el banco.
- JSON de respaldo de la propia app.
- Imagen o screenshot con OCR local.
- Texto pegado manualmente desde una notificacion, correo o estado de cuenta.

Todo lo importado debe pasar por la misma bandeja de revision antes de afectar saldos importantes.

## Arquitectura propuesta

Estructura sugerida cuando se genere el proyecto Flutter:

```text
lib/
  app/
    app.dart
    router.dart
    theme.dart
  core/
    database/
    money/
    notifications/
    security/
    time/
  features/
    cards/
      data/
      domain/
      presentation/
    transactions/
      data/
      domain/
      presentation/
    notification_inbox/
      data/
      domain/
      presentation/
    import_review/
      data/
      domain/
      presentation/
    dashboard/
      presentation/
    settings/
      presentation/
```

Capas recomendadas:

- `domain`: entidades y reglas de negocio.
- `data`: base de datos local, parsers, repositorios.
- `presentation`: pantallas, widgets y estado de UI.
- `core`: utilidades compartidas, seguridad, fechas y dinero.

## Stack tecnico inicial

- Flutter para UI multiplataforma.
- Riverpod para estado.
- GoRouter para navegacion.
- Drift + SQLite para base local.
- `flutter_secure_storage` para guardar llaves o secretos locales.
- `local_auth` para proteger apertura con biometria o PIN del sistema.
- `flutter_local_notifications` para recordatorios.
- Platform channel o plugin Android dedicado para `NotificationListenerService`.
- `file_picker` y `csv` para importar estados de cuenta o movimientos.
- `image_picker` y `google_mlkit_text_recognition` para OCR local.
- `share_plus` para exportaciones y compartir respaldos.
- `timezone` para recordatorios confiables por zona horaria.
- `intl` para fechas, moneda y formato regional.

## Modelo de datos inicial

Entidades principales:

- `CreditCard`
- `StatementCycle`
- `Transaction`
- `NotificationCapture`
- `ImportBatch`
- `ImportedTransactionCandidate`
- `ParserRule`
- `Category`
- `ReminderRule`
- `AppSettings`

Relaciones clave:

- Una tarjeta tiene muchos ciclos.
- Un ciclo tiene muchos movimientos.
- Una notificacion puede generar cero o un movimiento.
- Una importacion puede generar muchos candidatos de movimiento.
- Un movimiento puede estar asociado a una tarjeta o a una cuenta.

## Seguridad y privacidad

La app no debe pedir usuarios ni passwords bancarios.

Medidas minimas:

- Base de datos local protegida.
- Llaves guardadas con `flutter_secure_storage`.
- Bloqueo opcional con biometria.
- Exportaciones protegidas con advertencia clara.
- Sin analytics de movimientos personales.
- Sin sincronizacion remota por defecto.
- Logs sin montos completos ni textos bancarios sensibles.
- Permisos granulares y explicados antes de abrir pantallas del sistema.
- Borrado local completo desde ajustes.
- Documento claro de privacidad antes de publicar en tiendas.

## Roadmap

### Fase 1: Base manual

- Crear scaffold Flutter.
- Crear modelo local de tarjetas.
- Crear CRUD de tarjetas.
- Crear calendario de cortes y pagos.
- Crear movimientos manuales.
- Crear MSI manager basico.
- Crear dashboard basico.

### Fase 2: Recordatorios

- Notificaciones locales antes del corte.
- Notificaciones locales antes de la fecha limite.
- Pantalla de pagos proximos.
- Estados: pendiente, pagado, omitido.
- Widgets de proximos pagos.

### Fase 3: Importacion y OCR multiplataforma

- Importacion CSV.
- OCR local de screenshots o estados de cuenta.
- Bandeja de candidatos importados.
- Reglas locales de comercios y categorias.

### Fase 4: Lectura Android

- Implementar listener de notificaciones.
- Permitir seleccionar apps monitoreadas.
- Guardar capturas normalizadas.
- Crear parser inicial.
- Crear bandeja de revision.

### Fase 5: Inteligencia local

- Reglas editables por usuario.
- Deteccion de duplicados.
- Categorias sugeridas por comercio.
- Reportes mensuales.

### Fase 6: Backup opcional

- Exportacion cifrada.
- Importacion de respaldo.
- CSV para analisis externo.

## Codigo abierto

El proyecto usa licencia MIT. Ver `LICENSE`.

Autores:

- Pedro Antonio Ibarra Facio
- Jose Antonio Benavides Ortega
- Diego Alejandro Puga

Si usas, modificas o redistribuyes este proyecto, conserva el aviso de copyright y referencia a los autores como indica la licencia. Para citas academicas o articulos, tambien puedes usar `CITATION.cff`.

## Decisiones pendientes

- Elegir si la fecha limite se guarda como dia fijo del mes, dias despues del corte o ambas.
- Decidir si las notificaciones detectadas se confirman automaticamente o siempre pasan por revision.
- Definir bancos iniciales a soportar.
- Decidir formato de respaldo local.
- Definir el primer formato CSV por banco.
- Definir si el OCR inicial soportara solo screenshots o tambien PDF convertido a imagen.

## Comandos iniciales

Cuando tengas Flutter instalado, puedes generar el scaffold del proyecto sobre este repo:

```bash
flutter create . --project-name my_auto_money_balance_app
flutter pub get
flutter analyze
```

Si `flutter create` modifica `pubspec.yaml`, revisa que conserve las dependencias planeadas en este repositorio.
