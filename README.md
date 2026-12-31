# Facturación

Sistema web de facturación en PHP y MySQL. Lo programé como proyecto del colegio (2016-2017) y lo actualicé en 2026 para que corra en PHP 8.

No hay demo en línea: necesita PHP y una base de datos, y GitHub Pages solo publica páginas estáticas.

## Qué hace

- **Ingreso** con usuario y contraseña. Solo entran usuarios con perfil Administrador.
- **Clientes, productos y vendedores**: crear, editar, buscar, eliminar y subir foto.
- **Usuarios**: crear cuentas con perfil Administrador o Invitado.
- **Facturación**: busca cliente, producto y vendedor, calcula el impuesto y guarda la factura.
- **Reportes**: ventas por rango de fechas y ventas por producto.

## Capturas

![Ingreso](docs/capturas/ingreso.png)
![Inicio](docs/capturas/inicio.png)
![Clientes](docs/capturas/clientes.png)
![Productos](docs/capturas/productos.png)
![Facturación](docs/capturas/factura.png)
![Reporte de ventas](docs/capturas/ventas.png)

## Hecho con

- PHP con `mysqli`
- MySQL o MariaDB
- HTML generado con Web Page Maker, CSS, jQuery 1.10.2 y Lightbox 2.6

## Requisitos

- PHP 8.1 o superior con la extensión `mysqli` (probado con PHP 8.3)
- MySQL o MariaDB (probado con MariaDB 10.11)

## Instalación

1. Cloná o descargá este repositorio.
2. Creá la base con datos de ejemplo inventados:

   ```bash
   mysql -u root -p < base-de-datos/facturacion.sql
   ```

3. Copiá `configuracion.ejemplo.php` como `configuracion.php` y poné los datos de tu base. Ese archivo no se sube a Git.
4. Verificá que PHP pueda escribir en las carpetas `fotoss/` y `proimg/`.

## Cómo correrlo

```bash
php -S localhost:8000
```

Abrí <http://localhost:8000/index.php> y entrá con el usuario de prueba:

- Usuario: `demo`
- Contraseña: `demo1234`

**Es solo para uso local.** Si lo instalás en otro lado, creá otro administrador y borrá el usuario `demo`.

En XAMPP, poné la carpeta en `htdocs`, importá el `.sql` desde phpMyAdmin y abrí `http://localhost/facturacion/index.php`.

## Limitaciones conocidas

- Cada factura guarda un solo producto.
- Las opciones "Detalle" y "Mayoreo" no cambian el cálculo.
- El diseño usa posiciones fijas y no se adapta a celulares.
- Los formularios no tienen protección CSRF. Es un proyecto de aprendizaje, no está listo para producción.

## Qué se corrigió en 2026

- Se cambió `mysql_*`, que ya no existe en PHP, por `mysqli` con consultas preparadas.
- Las contraseñas se guardan cifradas con `password_hash`.
- Todas las pantallas piden iniciar sesión.
- Crear usuario ahora guarda en la misma tabla que usa el ingreso.
- La factura guarda la fecha, y el impuesto se calcula como porcentaje. Antes, 15% sumaba 15.
- Los reportes y los enlaces del menú funcionan.
- Solo se aceptan imágenes como foto.
- Se quitó "Tomar foto", que dependía de Flash y de archivos que ya no estaban.
- La estructura de la base se reconstruyó a partir del código.
- Las imágenes de terceros se reemplazaron por dibujos propios.

## Autor

Programación: [KristerCh65](https://github.com/KristerCh65)
