# Cauers4ever CORP v1.1

Suite profesional de soporte técnico para Windows 10/11 y PowerShell 5.1+.

## Ejecución

1. Descomprime la carpeta completa.
2. Ejecuta `Cauers4ever_CORP.bat`.
3. Acepta la elevación UAC cuando Windows la solicite.

## Diagnóstico rápido

- Validación de presencia, sintaxis y permisos: `Cauers4ever_CORP.bat T`
- Captura de errores en ventana persistente: `Diagnostico\Diagnostico_CORP.bat`

## Requisitos

- Windows 10/11.
- PowerShell 5.1 o superior.
- Permisos de administrador para módulos de reparación, drivers, red, RDP, GPO, perfiles y seguridad.
- Conexión a internet solo para funciones que consultan o descargan herramientas externas, como winget, IP pública, speedtest u OEM drivers.

## Cambios de hardening v1.1

- Corrección del lanzador de diagnóstico cuando está dentro de la carpeta `Diagnostico`.
- Elevación UAC más robusta en rutas con espacios.
- Creación automática de carpetas runtime necesarias: `logs`, `tools`, `HPReports`.
- Exportación/visualización de claves WiFi protegida por confirmación explícita.
- Descargas OEM bloqueadas si no usan HTTPS o no tienen firma Authenticode válida de editor esperado.
- Nueva opción `[T] Skins / tema` con temas CORP, DARK, BLUE, GREEN y VIP.
- Corrección de exportación ZIP de informes con filtro `.html`.
- Corrección de parseo WSUS en red avanzada.

## Carpetas generadas en ejecución

Estas carpetas no deben versionarse en GitHub:

- `logs/`
- `tools/`
- `HPReports/`
- `reports/`

## Uso responsable

Esta herramienta está pensada para técnicos autorizados. Algunas acciones modifican configuración corporativa o pueden exponer información sensible. Úsala solo con autorización y conserva los informes en canales internos seguros.
