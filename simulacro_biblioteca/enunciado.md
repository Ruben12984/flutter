# Simulacro de examen · Préstamo de libros

**Sesiones 01–08 | Duración: 2 horas | Puntuación: 10 puntos**

Desarrolla una aplicación Flutter para que el alumnado de un centro pueda reservar libros de la biblioteca. El acceso está protegido por un **código de socio de 6 dígitos**. El préstamo es simulado: no se conecta a ningún servicio ni guarda datos de forma permanente.

> Puedes usar tus apuntes y los ejercicios de clase. No uses Internet ni IA.
> En este examen **no se te da el código**: tienes que escribirlo a partir de los requisitos.

---

## 0. Proyecto y ficheros

Crea el proyecto `prestamo_biblioteca`. Dentro de `lib` deben existir **exactamente** estos cinco ficheros:

| Fichero | Contenido |
|---|---|
| `main.dart` | Punto de entrada. Abre `AccesoPage` y oculta la etiqueta *debug*. |
| `acceso_page.dart` | Pantalla de acceso (`StatefulWidget`). |
| `prestamo_page.dart` | Pantalla de selección de libros (`StatefulWidget`). |
| `libro.dart` | Modelo de datos. |
| `libros_repository.dart` | Datos en memoria y operaciones sobre ellos. |

La interfaz **nunca** modifica directamente la colección: todas las modificaciones se hacen llamando a métodos del repositorio.

---

## 1. Modelo y repositorio (1,5 puntos)

### `libro.dart`

Clase `Libro` con los atributos:

- `titulo` (String, obligatorio)
- `autor` (String, obligatorio)
- `genero` (String, obligatorio)
- `seleccionado` (bool, opcional, **por defecto `false`**)

Usa un constructor con parámetros con nombre.

### `libros_repository.dart`

Clase `LibrosRepository` con una lista **privada** `_libros` que empiece con estos 8 libros, todos sin seleccionar:

| Título | Autor | Género |
|---|---|---|
| El Quijote | Miguel de Cervantes | Novela |
| La casa de Bernarda Alba | Federico García Lorca | Teatro |
| Marianela | Benito Pérez Galdós | Novela |
| Platero y yo | Juan Ramón Jiménez | Prosa poética |
| Campos de Castilla | Antonio Machado | Poesía |
| Luces de bohemia | Ramón María del Valle-Inclán | Teatro |
| La colmena | Camilo José Cela | Novela |
| Rimas | Gustavo Adolfo Bécquer | Poesía |

Métodos obligatorios:

| Método | Qué hace |
|---|---|
| `List<Libro> obtenerLibros()` | Devuelve una **copia** de la lista. |
| `List<Libro> obtenerSeleccionados()` | Devuelve solo los libros con `seleccionado == true`. |
| `void cambiarSeleccion(Libro libro, bool seleccionado)` | Marca o desmarca un libro. |
| `void seleccionarTodos()` | Marca todos los libros. |
| `void limpiarSeleccion()` | Desmarca todos los libros. |

---

## 2. Pantalla de acceso: interfaz (1,5 puntos)

Referencia visual orientativa:

```
┌──────────────────────────────────┐
│ 📚  Biblioteca del centro        │  ← AppBar teal.shade700, texto blanco
├──────────────────────────────────┤
│                                  │
│              ( 🔒 )              │  ← CircleAvatar radio 45
│                                  │
│         Acceso de socios         │  ← negrita, tamaño 24
│                                  │
│        ┌────────────────┐        │
│        │   ● ● ● ● ● ●  │        │  ← TextFormField centrado, ancho 260
│        └────────────────┘        │
│      Mostrar código   [══●]      │  ← Switch
│                                  │
│    Código incorrecto. Intentos   │  ← mensaje de error en rojo
│         restantes: 2             │
│                                  │
│          [   Entrar   ]          │  ← ElevatedButton redondeado
└──────────────────────────────────┘
```

Requisitos:

- `AppBar` con icono `Icons.local_library` a la izquierda, título **"Biblioteca del centro"**, fondo `Colors.teal.shade700` y texto blanco.
- Fondo del `Scaffold`: `Color(0xFFF0F7F6)`.
- Todo el contenido centrado vertical y horizontalmente, con un margen interior de 24.
- `CircleAvatar` (radio 45, fondo `teal.shade100`) con el icono `Icons.lock` (tamaño 50).
- Campo de texto dentro de un `Form`:
  - teclado numérico, texto oculto, centrado, máximo 6 caracteres, **sin mostrar el contador de caracteres**;
  - borde `OutlineInputBorder`, fondo blanco.
- Fila con el texto **"Mostrar código"** y un `Switch` que muestra u oculta el código.
- Texto para mensajes de error en rojo (vacío al inicio).
- Botón **"Entrar"** de ancho 180, fondo `teal.shade700`, texto blanco y bordes redondeados (radio 16).

---

## 3. Pantalla de acceso: validación y lógica (2 puntos)

- El campo usa un `validator`:
  - vacío → **"Introduce el código"**
  - longitud distinta de 6 o caracteres no numéricos → **"El código debe tener 6 dígitos"**
- El código correcto es **`202612`**. Si es correcto, navega a `PrestamoPage` con `Navigator.push`.
- **Intentos:** el usuario tiene 3 intentos. Cada código con formato válido pero incorrecto resta un intento y muestra:
  **"Código incorrecto. Intentos restantes: X"**
- Cuando los intentos llegan a 0:
  - el mensaje pasa a ser **"Acceso bloqueado. Contacta con la biblioteca."**
  - el botón **Entrar queda desactivado** (`onPressed: null`) y el campo de texto también (`enabled: false`).
- Un código con formato incorrecto (vacío, 5 dígitos, letras…) **no** gasta intento.
- Al acceder correctamente, el campo se vacía y los intentos vuelven a 3.
- Libera el `TextEditingController` en `dispose()`.

---

## 4. Pantalla de préstamo: listado y búsqueda (2 puntos)

Referencia visual orientativa:

```
┌──────────────────────────────────┐
│ 📚  Préstamo de libros        ⋮  │  ← PopupMenuButton
├──────────────────────────────────┤
│ ┌──────────────────────────────┐ │
│ │ 🔍 Buscar por título o autor │ │  ← fijo arriba
│ └──────────────────────────────┘ │
│ ┌──────────────────────────────┐ │
│ │ (📖) El Quijote          [✓] │ │
│ │      Miguel de Cervantes ·   │ │  ← solo esta parte
│ │      Novela                  │ │    se desplaza
│ └──────────────────────────────┘ │
│ ┌──────────────────────────────┐ │
│ │ (📖) Marianela           [ ] │ │
│ │ ...                          │ │
│ └──────────────────────────────┘ │
│ ┌──────────────────────────────┐ │
│ │ Libros seleccionados   2 / 3 │ │  ← panel fijo
│ └──────────────────────────────┘ │
│ [ 📤   Solicitar préstamo      ] │  ← botón fijo, ancho completo
└──────────────────────────────────┘
```

- `AppBar` igual que en la pantalla de acceso, con el título **"Préstamo de libros"**.
- `TextField` con etiqueta **"Buscar por título o autor"**, icono `Icons.search`, borde y fondo blanco.
- La búsqueda **no distingue mayúsculas de minúsculas** y busca en el **título O en el autor**.
  - Ejemplo: "machado" muestra *Campos de Castilla*; "LA" muestra todos los libros cuyo título o autor contenga "la".
- Listado con `ListView.builder` dentro de un `Expanded`: solo la lista se desplaza; el buscador, el panel y el botón quedan fijos.
- Cada libro se muestra en una `Card` con un `ListTile`:
  - `leading`: `CircleAvatar` con `Icons.menu_book`;
  - `title`: título en negrita;
  - `subtitle`: **"Autor · Género"** (por ejemplo, *Antonio Machado · Poesía*);
  - `trailing`: `Checkbox` que marca o desmarca el libro **a través del repositorio**.
- Si la búsqueda no encuentra nada, en lugar de la lista se muestra centrado el texto **"No se han encontrado libros"**.

---

## 5. Selección, menú y contador (1,5 puntos)

- Constante `maxLibros = 3` en la pantalla de préstamo.
- **Panel contador** (`Container` con bordes redondeados, radio 12):
  - a la izquierda, **"Libros seleccionados"** en negrita;
  - a la derecha, **"X / 3"** en tamaño 24 y negrita.
  - Si hay **más de 3** seleccionados, el fondo del panel es `Colors.red.shade100`; si no, `Colors.teal.shade100`.
- El contador se calcula sobre **todos** los libros, no solo los que se ven en la búsqueda.
- `PopupMenuButton` en el `AppBar` con dos opciones:
  - **"Seleccionar todos"** → `seleccionarTodos()`
  - **"Limpiar selección"** → `limpiarSeleccion()`
  - Las dos actúan sobre todos los libros, aunque haya una búsqueda activa.

---

## 6. Solicitud de préstamo con diálogos (1,5 puntos)

Botón `ElevatedButton.icon` de ancho completo con el icono `Icons.outbox` y el texto **"Solicitar préstamo"**. Al pulsarlo:

| Situación | Diálogo (`AlertDialog`) | Botones |
|---|---|---|
| 0 libros seleccionados | Título **"Aviso"** · *"Debes seleccionar al menos un libro."* | **Aceptar** (cierra) |
| Más de 3 seleccionados | Título **"Aviso"** · *"Solo puedes llevarte 3 libros como máximo."* | **Aceptar** (cierra) |
| Entre 1 y 3 | Título **"Confirmar préstamo"** · *"Vas a solicitar N libros:"* seguido de la lista de títulos, uno por línea, precedidos de "• " | **Cancelar** (cierra y conserva la selección) · **Confirmar** (limpia la selección y cierra) |

> Pista: evita repetir el código de los dos avisos creando un método `mostrarAviso(String mensaje)`.

---

## Comprobaciones que debe superar tu app

**Acceso**
1. Pulsar *Entrar* con el campo vacío → "Introduce el código".
2. Escribir `12345` → "El código debe tener 6 dígitos" (no gasta intento).
3. Escribir `111111` → "Código incorrecto. Intentos restantes: 2".
4. Activar *Mostrar código* → el código se ve; desactivarlo → se oculta.
5. Fallar 3 veces → "Acceso bloqueado…", botón y campo desactivados.
6. (Reinicia la app) Escribir `202612` → se abre la pantalla de préstamo.

**Préstamo**

7. Al entrar se ven los 8 libros y el contador muestra **0 / 3** con fondo teal.
8. Buscar "machado" → solo *Campos de Castilla*.
9. Buscar "xyz" → "No se han encontrado libros".
10. Marcar 2 libros, buscar otro distinto → el contador sigue en **2 / 3**.
11. Menú → *Seleccionar todos* con una búsqueda activa → **8 / 3** y fondo rojo.
12. Pulsar *Solicitar préstamo* → aviso de máximo 3 libros.
13. Menú → *Limpiar selección* → **0 / 3**. Pulsar *Solicitar préstamo* → aviso de "al menos un libro".
14. Marcar 2 libros → *Solicitar* → aparece la lista de títulos → *Cancelar* → la selección se conserva.
15. *Solicitar* → *Confirmar* → se desmarcan todos y el contador vuelve a **0 / 3**.

---

## Criterios de corrección

| Apartado | Puntos |
|---|---|
| 1. Modelo y repositorio | 1,5 |
| 2. Interfaz de acceso | 1,5 |
| 3. Validación, intentos y navegación | 2 |
| 4. Listado, búsqueda y mensaje vacío | 2 |
| 5. Selección, menú y contador con color | 1,5 |
| 6. Diálogos de préstamo | 1,5 |
| **Total** | **10** |

Se resta puntuación si: la interfaz modifica la lista sin pasar por el repositorio, falta `setState()` cuando cambian los datos, los ficheros o imports no son los indicados, o se añaden persistencia, servicios REST o pantallas nuevas.
