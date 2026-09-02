# Monitor de Acciones

Aplicacion Android personal y local-first para monitorear acciones de Estados
Unidos y Mexico mediante estrategias explicables.

## Desarrollo

```powershell
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
flutter run
```

Los tokens de Twelve Data y DataBursatil se capturan dentro de la aplicacion y
se almacenan usando el almacenamiento seguro de Android. Nunca deben agregarse
al repositorio.

La arquitectura y el plan de entrega se describen en [`docs`](docs/).

El corte personal actual es local-first: permite monitorear el universo, seguir
acciones personales, registrar movimientos manuales, calcular posiciones y
crear respaldos JSON. No ejecuta operaciones, no tiene cuentas de usuario ni
backend. La siguiente etapa comercial debe comenzar desde una rama separada y
requiere validar licencias, costos y privacidad.
