# Plantilla de Tesis — Universidad de Cartagena
## Facultad de Ciencias Exactas y Naturales

Plantilla no oficial en **Typst** para trabajos de grado de pregrado de la Universidad de Cartagena (Unicartagena), adaptada para la Facultad de Ciencias Exactas y Naturales.

## Estructura del repositorio

```
tesis-unicartagena-typst/
├── main.typ              # Archivo principal (punto de entrada)
├── portada.typ           # Portada con escudos
├── template/
│   ├── config.typ        # Configuración global (fuentes, márgenes, etc.)
│   ├── preliminares.typ  # Dedicatoria, agradecimientos, resumen, abstract
│   └── estilos.typ       # Estilos de encabezados, tablas, figuras
├── capitulos/
│   ├── 01_introduccion.typ
│   ├── 02_marco_teorico.typ
│   ├── 03_metodologia.typ
│   ├── 04_resultados.typ
│   └── 05_conclusiones.typ
├── assets/
│   ├── escudo_unicartagena.svg   # Escudo oficial Unicartagena
│   └── escudo_ciencias_exactas.svg  # Escudo facultad (placeholder SVG)
├── referencias.bib       # Bibliografía en BibTeX
└── .gitignore
```

## Uso rápido

1. Clona el repositorio:
   ```bash
   git clone https://github.com/EddiazOS/tesis-unicartagena-typst.git
   cd tesis-unicartagena-typst
   ```

2. Edita `main.typ` con tus datos (título, autor, director, año).

3. Compila:
   ```bash
   typst compile main.typ
   ```

## Configuración inicial

En `main.typ`, modifica las variables en la sección `#let info = (...)` con tus datos personales, el título de tu tesis y los datos del director.

## Escudos oficiales

Los escudos SVG incluidos son representaciones de referencia. Para la versión final, descarga los archivos oficiales desde:
- [Imagen Institucional Unicartagena](https://www.unicartagena.edu.co/universidad/imagen-institucional)
- Solicita el escudo de la facultad directamente en la Facultad de Ciencias Exactas y Naturales.

## Formato

La plantilla sigue los lineamientos del reglamento estudiantil de Unicartagena:
- Papel: carta (216 × 279 mm)
- Márgenes: 3 cm izquierdo, 2.5 cm derecho/superior/inferior
- Fuente: Times New Roman 12pt
- Interlineado: 1.5
- Normas: APA 7ª edición (configurable a ICONTEC)

## Contribuciones

¡Los aportes son bienvenidos! Abre un issue si encuentras algún problema o quieres añadir mejoras.
