Enunciado de la Tarea: Tarjeta de Perfil Estática
Tema: Estructura base de Flutter, tipografía e íconos, composición de layout, restricciones y prevención de overflow.
Modalidad: Individual / Práctica en entorno local (VS Code).
1. Propósito de la actividad
Diseñar y construir una pantalla estática de Tarjeta de Perfil en Flutter que aplique correctamente el flujo de restricciones (las restricciones bajan del padre al hijo; los tamaños suben del hijo al padre) y evite desbordamientos visuales (overflow), utilizando únicamente los elementos vistos hasta ahora en clase.
2. Alcance técnico permitido
•
Widgets y conceptos permitidos: main, runApp, StatelessWidget, MaterialApp, home, Scaffold, AppBar, body, Text (con TextStyle), Icon, Padding, SizedBox, Center, Container, Row, Column, Expanded, Stack, restricciones de tamaño y manejo de overflow.
•
Restricción estricta: No utilices StatefulWidget, ListView, SingleChildScrollView, GridView, botones con estado, ni paquetes externos. Mantén todo el contenido dentro del alto y ancho visibles de la pantalla.
3. Especificaciones funcionales y visuales
1.
Punto de entrada y tema base: Implementa main() con runApp() llamando a un StatelessWidget raíz con MaterialApp y home definido mediante un Scaffold.
2.
Barra superior (AppBar): Incluye un título en Text y al menos un Icon representativo.
3.
Encabezado superpuesto (Stack): Construye un bloque superior con Stack donde un Container base (con color y dimensiones definidas) sirva de fondo y otro Container con Icon se superponga en la parte inferior o central.
4.
Identidad y resumen (Column, Padding, SizedBox, Text): Debajo del encabezado, organiza en una Column:
o
Nombre completo (Text con TextStyle de mayor tamaño y peso).
o
Rol o carrera (Text con TextStyle secundario y color distinto).
o
Descripción breve (Text con TextStyle de lectura).
o
Usa Padding y SizedBox para controlar espaciados internos y separaciones verticales.
5.
Fila de indicadores (Row + Expanded): Agrega una Row con tres bloques informativos cortos (cada uno con Icon y Text). Usa Expanded donde corresponda para repartir el ancho disponible sin provocar overflow horizontal.
6.
Centrado y control de restricciones: Usa Center y Container con restricciones explícitas (width, height o constraints) coherentes con su contenedor padre.
4. Evidencias de entrega
• Código versionado en github con repositorio público.
• Capturas de pantalla de la aplicación ejecutándose sin errores ni franjas de overflow.
