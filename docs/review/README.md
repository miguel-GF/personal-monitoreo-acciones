# Revisión visual Android

Capturas tomadas en un emulador Android 14 de 480 × 800 px después de instalar
la APK debug. La aplicación se revisó sin credenciales reales, por lo que Inicio,
Candidatas y Detalle muestran correctamente sus estados vacíos.

## Pantallas

- [Inicio](01-inicio.png)
- [Universo](02-universo.png)
- [Candidatas](03-candidatas.png)
- [Ajustes — automatización](04-ajustes.png)
- [Ajustes — proveedores](05-ajustes-proveedores.png)
- [Detalle de instrumento](06-detalle.png)

## Validación realizada

- `flutter analyze`: sin problemas.
- `flutter test`: 8 pruebas aprobadas.
- `flutter build apk --debug`: APK generada correctamente.
- Instalación y navegación manual en Android 14: correctas.

La revisión visual motivó mover los controles de automatización y notificaciones
al inicio de Ajustes para mantener las acciones importantes visibles y directas.
