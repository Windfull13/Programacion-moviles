# Parcial 1 - Tienda con Flutter (Fake Store API)

Aplicacion Flutter que consume la API `https://fakestoreapi.com` para realizar operaciones CRUD basicas de productos.

## Funcionalidades implementadas

- Listado de productos (`GET /products`) en formato grid con:
	- Imagen del producto.
	- Titulo truncado.
	- Precio.
- Pantalla de detalle (`GET /products/{id}`) con:
	- Imagen grande.
	- Titulo completo.
	- Precio.
	- Categoria.
	- Descripcion.
	- Rating (rate y count).
- Creacion de producto (`POST /products`) con formulario validado:
	- Titulo obligatorio.
	- Precio numerico obligatorio.
	- Descripcion obligatoria.
	- Categoria obligatoria.
- Actualizacion de producto (`PUT /products/{id}`) desde detalle.
- Eliminacion de producto (`DELETE /products/{id}`) desde detalle, con confirmacion.
- Manejo de estados:
	- Carga con `CircularProgressIndicator`.
	- Error de red con mensaje amigable y boton `Reintentar`.

## Arquitectura del proyecto

Separacion por capas basicas:

- `lib/models/`: modelos de datos (`Product`, `Rating`) con `fromJson` y `toJson`.
- `lib/services/`: logica de red (`FakeStoreApiService`).
- `lib/screens/`: pantallas UI (listado, detalle, formulario).
- `lib/widgets/`: widgets reutilizables (`ProductCard`, `AppErrorView`).

## Requisitos previos

- Flutter SDK instalado.
- Dart SDK (incluido con Flutter).
- Un emulador o dispositivo fisico.

Verifica instalacion:

```bash
flutter --version
flutter doctor
```

## Instrucciones de ejecucion

1. Clona o abre este proyecto en VS Code.
2. Instala dependencias:

```bash
flutter pub get
```

3. Ejecuta la aplicacion:

```bash
flutter run
```

4. Para elegir un dispositivo especifico:

```bash
flutter devices
flutter run -d <device_id>
```

## Comandos utiles

Ejecutar pruebas:

```bash
flutter test
```

Analizar codigo:

```bash
flutter analyze
```

## Nota sobre Fake Store API

Las operaciones `POST`, `PUT` y `DELETE` en Fake Store API son simuladas. La API responde exitosamente, pero no persiste cambios reales en su base de datos.
