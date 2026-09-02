# Plan de implementación por fases

## Principios del plan

- El primer producto es personal, local-first y de costo mensual cero.
- El core es el monitoreo estratégico; el portafolio es un complemento posterior.
- Cada fase debe terminar con una aplicación utilizable y probada.
- La comercialización no condicionará la experiencia personal inicial.
- No habrá operaciones automáticas ni promesas de rendimiento.
- Toda función comercial permanecerá separada hasta contar con licencias y viabilidad.

## Corte personal 1: core de monitoreo

Este corte entrega la primera versión que debe sentirse completa y agradable para uso diario.

### Fase 0 — Fundamentos

**Objetivo:** establecer una base mantenible antes de agregar funcionalidades.

- Crear el proyecto Flutter para Android.
- Separar presentación, dominio, datos e infraestructura.
- Configurar análisis estático, formato y pruebas.
- Crear almacenamiento seguro de configuración local y plantilla de variables.
- Preparar SQLite y sus migraciones.
- Definir `MarketDataProvider` y repositorios.
- Definir estados explícitos de carga, datos antiguos, error y cuota agotada.

**Salida:** aplicación instalable con navegación base, persistencia local y automatización de calidad.

### Fase 1 — Datos y universo personal

**Objetivo:** consultar y conservar datos de mercado sin exceder la modalidad gratuita.

- Integrar Twelve Data detrás de `MarketDataProvider`.
- Implementar búsqueda y validación de símbolos.
- Crear un universo inicial de hasta 50 acciones para el sondeo estratégico.
- Permitir hasta cinco acciones personales independientes del universo.
- Descargar velas diarias e intradía necesarias.
- Implementar caché, cuotas internas y reintentos limitados.
- Mostrar precio, variación, hora y posible retraso del dato.
- Funcionar sin conexión utilizando el último estado guardado.

**Salida:** universo y lista personal confiables, actualizables y completamente locales.

### Fase 2 — Estrategia y candidatas

**Objetivo:** convertir datos en resultados entendibles.

- Implementar el contrato `Strategy` versionado.
- Crear la estrategia swing inicial para un horizonte aproximado de dos semanas a seis meses.
- Calcular indicadores localmente para ahorrar llamadas.
- Aplicar filtros de liquidez y suficiencia de datos.
- Generar puntuación, razones positivas y riesgos.
- Seleccionar hasta cinco candidatas del universo estratégico, sin ocupar el cupo de la lista personal.
- Guardar cada ejecución para comparar cambios.
- Incorporar pruebas con series históricas conocidas.

**Salida:** clasificación diaria reproducible y explicable del universo.

### Fase 3 — Experiencia y alertas Android

**Objetivo:** convertir el análisis en un flujo personal rápido y útil.

- Construir inicio, universo, candidatas, detalle y configuración.
- Resumir qué cambió desde la última revisión.
- Añadir actualización manual y automática al abrir.
- Programar revisión aproximada cada hora mediante WorkManager.
- Respetar horario de mercado y conectividad.
- Crear notificaciones locales configurables.
- Evitar alertas duplicadas y permitir silenciarlas.
- Mostrar última ejecución y explicar las restricciones de batería.
- Pulir accesibilidad, textos, estados vacíos y errores.

**Salida — fin del corte personal 1:** core de monitoreo completo, sencillo y atractivo, sin backend ni costo mensual.

## Corte personal 2: compras y rendimiento

Este corte agrega el flujo de portafolio sin alterar el core estratégico.

### Fase 4 — Movimientos y posiciones

**Objetivo:** registrar manualmente la actividad realizada en los brokers.

- Registrar compras y ventas por fecha.
- Aceptar acciones completas y cantidades fraccionarias.
- Capturar cantidad, monto, precio unitario, moneda y comisión opcional.
- Soportar MXN y USD sin perder valores originales.
- Calcular cantidad abierta y costo promedio.
- Separar rendimiento realizado y no realizado.
- Mostrar “si vendieras ahora” antes de impuestos.
- Conservar un historial editable y auditable.
- Añadir exportación y respaldo local.

**Salida:** portafolio personal claro que complementa el monitoreo.

### Fase 5 — Alertas vinculadas al portafolio

**Objetivo:** relacionar el análisis con las posiciones reales.

- Priorizar posiciones abiertas en la revisión horaria.
- Alertar por precio objetivo, nivel de invalidación o cambio de estrategia.
- Mostrar rendimiento junto con la explicación de la señal.
- Evitar lenguaje de recomendación financiera.
- Validar cálculos con compras múltiples, fracciones, ventas parciales y monedas.

**Salida — fin del corte personal 2:** versión personal completa con monitoreo, alertas y control de compras.

### Estado del corte personal 2

Este corte queda cerrado para uso propio en Android y sin backend. Incluye:

- registro local de compras y ventas, incluyendo fracciones, comisiones, MXN y USD;
- cálculo determinista de posiciones abiertas, costo promedio, rendimiento realizado y no realizado;
- historial editable, validación de ventas y respaldo/restauración en JSON;
- revisión prioritaria de posiciones abiertas durante la actualización horaria;
- alertas locales por precio objetivo, nivel de invalidación y cambios de estrategia;
- separación visible entre Universo de análisis (hasta 50) y Mis acciones (hasta 5).

La siguiente etapa no se mezcla con este corte: cualquier experimento de usuarios, cuentas, sincronización, backend, pagos o uso comercial debe salir desde una rama independiente y comenzar en la Fase 6.

## Preparación comercial

Las fases siguientes se desarrollarán en una rama independiente después de validar que la versión personal sea realmente útil.

### Fase 6 — Descubrimiento y validación técnica

**Objetivo:** decidir si existe un producto comercial sostenible antes de construir servidores.

- Medir uso, señales útiles, consumo y estabilidad de la versión personal.
- Validar el problema con potenciales usuarios de distintos horizontes.
- Probar universos de rotación sectorial, mediano y largo plazo.
- Comparar Firebase/Google Cloud, Supabase y Cloudflare.
- Solicitar condiciones comerciales a Twelve Data.
- Confirmar derechos de visualización, redistribución, almacenamiento y alertas.
- Modelar costos por usuario y límites de cada plan.
- Definir políticas de privacidad, términos y advertencias financieras.

**Salida:** decisión documentada de continuar, ajustar o mantener el producto personal.

### Fase 7 — Backend serverless y sincronización

**Objetivo:** mover procesos sensibles a infraestructura compartida.

- Implementar autenticación y aislamiento por usuario.
- Mover la clave bursátil al backend.
- Ejecutar consultas y estrategias mediante tareas programadas.
- Consultar cada símbolo una vez y reutilizarlo conforme a la licencia.
- Sincronizar configuración, resultados y portafolio.
- Enviar notificaciones push confiables.
- Incorporar límites, presupuestos, métricas, auditoría e interruptor de emergencia.
- Migrar datos locales de manera voluntaria y reversible.

**Salida:** beta multiusuario sin pagos, operable y controlada.

### Fase 8 — Estrategias y agrupaciones

**Objetivo:** atender horizontes distintos sin duplicar la aplicación.

- Publicar universos swing, rotación sectorial, mediano plazo y largo plazo.
- Asociar frecuencia, indicadores y alertas adecuadas a cada horizonte.
- Permitir universos personales dentro de límites.
- Versionar estrategias y conservar la explicación histórica.
- Evaluar resultados con backtesting y seguimiento posterior, sin prometer ganancias.

**Salida:** plataforma configurable mediante universos y estrategias reutilizables.

### Fase 9 — Suscripciones

**Objetivo:** cobrar únicamente cuando estén resueltos datos, costos y cumplimiento.

- Definir plan gratuito y planes pagados con límites claros.
- Integrar suscripciones y restauración de compras.
- Aplicar cuotas en backend, no solo en Flutter.
- Contratar la licencia comercial del proveedor de mercado.
- Implementar exportación y eliminación de cuenta.
- Publicar documentación de privacidad, datos y metodología.
- Preparar soporte, observabilidad y respuesta a incidentes.

**Salida:** versión comercial cuya renta cubra datos, infraestructura, tiendas, soporte y margen.

## Funcionalidades deliberadamente fuera del alcance inicial

- Ejecución de órdenes.
- Conexión directa con brokers.
- Copy trading.
- Promesas o recomendaciones personalizadas de inversión.
- Noticias, comunidad y chat.
- Datos tick a tick.
- Escaneo continuo de todo el mercado.
- iOS antes de validar el flujo Android.
- Pagos antes de contar con licencia comercial de datos.

## Puertas de avance

No se avanzará automáticamente por calendario. Cada corte exige comprobar:

1. **Utilidad:** el flujo reduce el tiempo necesario para revisar oportunidades.
2. **Confiabilidad:** cálculos, horarios y estados antiguos son correctos.
3. **Costo:** no se exceden cuotas ni aparecen consumos inesperados.
4. **Simplicidad:** las nuevas funciones no convierten la app en otra plataforma saturada.
5. **Legalidad:** la licencia vigente permite el uso previsto.
6. **Migrabilidad:** el siguiente corte puede añadirse sin romper el uso personal.
