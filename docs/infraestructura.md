# Infraestructura y operación

## 1. Objetivo

Construir primero una aplicación personal, simple y local para Android que permita:

- monitorear un universo acotado de acciones;
- destacar hasta cinco candidatas mediante estrategias explicables;
- seguir hasta cinco acciones elegidas manualmente;
- actualizar datos al abrir la aplicación y periódicamente durante el mercado;
- generar alertas locales aun cuando la aplicación no esté en primer plano; y
- operar sin servidor propio ni costo mensual durante la etapa personal.

La aplicación **no ejecutará compras o ventas** ni presentará sus resultados como recomendaciones financieras. Siempre mostrará la fuente y la hora de la última cotización.

## 2. Arquitectura inicial: local-first

```text
┌──────────────────────── Flutter (Android) ────────────────────────┐
│                                                                  │
│  Presentación                                                    │
│  Inicio · Portafolio · Universo · Candidatas · Detalle          │
│                         │                                        │
│  Dominio                ▼                                        │
│  Estrategias · puntuación · reglas · explicación de señales      │
│                         │                                        │
│  Datos                  ▼                                        │
│  Repositorios · caché SQLite · proveedor Twelve Data             │
│                         │                                        │
│  Segundo plano         ▼                                         │
│  WorkManager · notificaciones locales · control de cuota         │
└─────────────────────────┬────────────────────────────────────────┘
                          │ HTTPS
                          ▼
                  Twelve Data API
```

No se utilizarán Firebase, Cloud Functions ni un servidor en esta etapa. Todos los universos, preferencias, resultados y datos personales permanecerán en el dispositivo.

## 3. Responsabilidades por capa

### Presentación

Flutter mostrará solamente la información necesaria:

- estado general del mercado y última actualización;
- cinco acciones personales;
- mejores candidatas del universo;
- puntuación y razones de cada resultado;
- alertas activas; y
- portafolio, posiciones abiertas y movimientos registrados; y
- configuración de frecuencia, universo y estrategia.

La interfaz no contendrá reglas bursátiles ni llamadas directas a Twelve Data.

### Dominio

La lógica se organizará mediante contratos independientes de Flutter:

```text
Strategy
├── identificador y versión
├── horizonte esperado
├── datos requeridos
├── filtros de elegibilidad
├── cálculo de puntuación
├── reglas de alerta
└── explicación del resultado
```

La primera estrategia estará orientada a swing trading de aproximadamente dos semanas a seis meses. Considerará tendencia, volumen relativo, momentum, volatilidad y distancia a soportes o resistencias. Una señal incluirá razones favorables y riesgos; nunca será solamente un mensaje de “comprar” o “vender”.

### Datos

Se definirán interfaces para evitar dependencia directa de un proveedor:

```text
MarketDataProvider
StrategyRepository
UniverseRepository
AlertRepository
SettingsRepository
```

La implementación inicial utilizará:

- `TwelveDataProvider` para mercado;
- repositorios SQLite para persistencia local; y
- caché para evitar descargas repetidas.

Esto permitirá sustituir posteriormente Twelve Data o mover los repositorios a un backend sin reescribir las pantallas ni las estrategias.

## 4. Proveedor de mercado

Se iniciará con **Twelve Data** y su modalidad gratuita. Antes de implementar se comprobarán en su documentación vigente:

- cuota diaria y por minuto;
- cobertura real de los símbolos seleccionados;
- retraso de las cotizaciones;
- disponibilidad de velas diarias e intradía;
- tratamiento de splits y dividendos; y
- términos aplicables al uso personal.

La modalidad gratuita se usará exclusivamente para la versión personal. Una futura distribución a clientes requerirá validar o contratar expresamente derechos de uso comercial, visualización y redistribución.

### Protección de la cuota

La aplicación tendrá límites propios, aunque el proveedor permita más solicitudes:

- contador diario y por minuto;
- caché por símbolo, intervalo y fecha;
- máximo configurable de símbolos;
- agrupación de solicitudes cuando el proveedor lo permita;
- reintentos limitados con espera incremental;
- bloqueo preventivo antes de agotar la cuota; y
- actualización manual deshabilitada temporalmente cuando no sea segura.

## 5. Universo y frecuencia

La configuración inicial propuesta es:

| Grupo | Tamaño inicial | Frecuencia |
|---|---:|---|
| Universo estratégico | Hasta 50 acciones líquidas | Una vez al día |
| Lista personal | Hasta 5 acciones | Cada hora de mercado |
| Candidatas automáticas | Hasta 5 acciones | Cada hora de mercado |

La lista personal es independiente del universo estratégico: sus cinco acciones no ocupan el cupo de 50 y pueden vigilarse aunque no formen parte del sondeo automático. El análisis diario ordenará únicamente el universo y seleccionará hasta cinco candidatas. La revisión horaria actualizará la lista personal, las candidatas y, posteriormente, las posiciones abiertas.

No se programarán consultas cuando el mercado esté cerrado, durante fines de semana ni si los datos siguen vigentes en caché. La zona horaria y el calendario de mercado no se inferirán únicamente a partir de la hora del teléfono.

## 6. Operación en Android

### Aplicación abierta

1. Leer inmediatamente el último estado guardado.
2. Indicar la antigüedad de los datos.
3. Consultar Twelve Data si corresponde actualizar.
4. Persistir las nuevas velas y cotizaciones.
5. ejecutar la estrategia localmente.
6. Actualizar candidatas y alertas.

### Aplicación cerrada

Android WorkManager solicitará trabajo periódico y las alertas se emitirán mediante notificaciones locales. Android decide el momento exacto de ejecución, por lo que una periodicidad de una hora es **aproximada, no garantizada**.

Las tareas pueden retrasarse por ahorro de batería, falta de red o restricciones del fabricante. Si el usuario fuerza la detención de la aplicación, el trabajo normalmente no se reanudará hasta volver a abrirla. La interfaz explicará esta limitación y permitirá verificar la última ejecución.

## 7. Datos locales y seguridad

SQLite conservará como mínimo:

- símbolos y metadatos del universo;
- velas y últimas cotizaciones;
- movimientos del portafolio, posiciones y niveles de alerta;
- versión y configuración de estrategias;
- resultados y explicaciones;
- alertas y su historial;
- preferencias de actualización; y
- consumo estimado de la API.

La clave de Twelve Data se proporcionará mediante un archivo local excluido de Git. Se versionará solamente una plantilla sin secretos. Como una aplicación móvil puede ser inspeccionada, esta protección es aceptable únicamente para el uso personal; en una versión distribuida, la clave residirá obligatoriamente en el backend.

## 8. Preparación para crecer

La versión personal no implementará multiusuario, pagos ni infraestructura remota, pero conservará límites arquitectónicos claros:

- identificadores estables para estrategias, universos y resultados;
- estrategias versionadas y sin dependencia de widgets;
- reloj y cliente HTTP inyectables para pruebas;
- proveedor de mercado reemplazable;
- repositorios reemplazables;
- cálculos deterministas y probados;
- migraciones de base de datos; y
- exportación local de datos.

La futura arquitectura podrá reemplazar componentes sin cambiar el dominio:

```text
Personal                         Comercial
─────────────────────────────    ─────────────────────────────
SQLiteRepository              →  RemoteRepository
LocalStrategyRunner           →  CloudStrategyRunner
LocalNotificationService      →  PushNotificationService
TwelveDataProvider local      →  BackendMarketDataProvider
Una configuración local       →  Usuarios y suscripciones
```

Firebase es una posibilidad futura, no una decisión irreversible. Antes de comercializar se compararán Firebase/Google Cloud, Supabase y Cloudflare según costos, tareas programadas, observabilidad, privacidad y controles multiusuario.

## 9. Criterios de éxito de la versión personal

La primera arquitectura estará terminada cuando:

- funcione sin servidor y sin pagos recurrentes;
- el usuario entienda en segundos qué cambió y por qué;
- el consumo permanezca dentro de la cuota gratuita;
- los resultados sean reproducibles y estén cubiertos por pruebas;
- las alertas locales funcionen dentro de las limitaciones de Android;
- los fallos de red no eliminen el último estado disponible; y
- sea posible migrar datos y proveedores sin rehacer el core.
