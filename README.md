# CefaleaMap

CefaleaMap es una aplicación educativa desarrollada en Flutter para orientar al usuario en la identificación inicial de patrones relacionados con dolor de cabeza. A diferencia de un formulario tradicional, la app utiliza un mapa visual de la cabeza para seleccionar la zona principal del dolor y complementar la evaluación con síntomas asociados y signos de alarma.

La aplicación no realiza diagnósticos médicos. Su propósito es demostrar el desarrollo de una app funcional en Flutter y presentar una herramienta básica de orientación en salud.

---

## Descripción general

El funcionamiento de CefaleaMap se basa en la interacción del usuario con una representación visual de la cabeza. A partir de la zona seleccionada, la intensidad del dolor, el tipo de dolor y los síntomas acompañantes, la app genera un resultado orientativo.

El sistema puede sugerir patrones compatibles con:

- Migraña
- Dolor tensional
- Dolor asociado a congestión sinusal
- Dolor cervical u occipital
- Signos de alarma en cefalea
- Patrón poco específico

---

## Propósito del proyecto

El objetivo de esta app es demostrar el uso de Flutter para crear una interfaz interactiva y funcional, aplicando lógica condicional para generar una recomendación educativa basada en datos ingresados por el usuario.

La app fue diseñada como evidencia individual de desarrollo móvil, sin necesidad de sensores, hardware externo ni conexión a bases de datos.

---

## Elementos evaluados por la app

CefaleaMap considera los siguientes datos:

### Datos básicos

- Edad
- Sexo

### Localización del dolor

- Frente
- Sien izquierda
- Sien derecha
- Detrás de los ojos
- Nuca
- Toda la cabeza

### Características del dolor

- Intensidad del dolor en escala del 1 al 10
- Tipo de dolor:
  - Presión
  - Pulsátil
  - Punzante
  - Ardor

### Síntomas acompañantes

- Náusea
- Sensibilidad a la luz
- Sensibilidad al ruido
- Estrés o falta de sueño
- Congestión nasal
- Dolor de cuello

### Signos de alarma

- Dolor súbito muy intenso
- Alteraciones neurológicas
- Fiebre alta
- Dolor posterior a golpe en la cabeza

---

## Funcionamiento de la aplicación

La app permite seleccionar la región anatómica donde se localiza el dolor mediante un mapa visual. Posteriormente, el usuario completa información adicional sobre intensidad, tipo de dolor, síntomas y signos de alarma.

Con base en las respuestas, la aplicación muestra un resultado orientativo acompañado de una recomendación básica.

---

## Video demostrativo

El siguiente video muestra el funcionamiento de CefaleaMap y diferentes escenarios de prueba dentro de la aplicación:

[Ver video de funcionamiento](https://drive.google.com/file/d/16E2GtUdhRGVigfEZCkWYQWy4SvKRcVJx/view?usp=drive_link)

---

## Casos utilizados para prueba

Durante la validación de la app se probaron distintos escenarios simulados:

### Caso 1: Patrón compatible con migraña

Se seleccionó dolor en una sien, intensidad moderada-alta, tipo pulsátil, náusea y sensibilidad a la luz o al ruido.

### Caso 2: Posible dolor asociado a congestión sinusal

Se seleccionó dolor en frente o detrás de los ojos, tipo presión y congestión nasal.

### Caso 3: Signos de alarma

Se seleccionó dolor intenso, signos neurológicos, dolor súbito o antecedente de golpe en la cabeza.

---

## Tecnologías utilizadas

- Flutter
- Dart
- Visual Studio Code
- Git
- GitHub

---

## Ejecución local

Para ejecutar el proyecto en navegador:

```bash
flutter pub get
flutter run -d chrome
```

Para ejecutarlo como aplicación de escritorio en Windows:

```bash
flutter run -d windows
```

---

## Organización del proyecto

```text
cefalea_map/
│
├── lib/
│   └── main.dart
│
├── android/
├── ios/
├── web/
├── windows/
├── pubspec.yaml
└── README.md
```

---

## Consideraciones importantes

CefaleaMap es una herramienta educativa. No sustituye una consulta médica, no confirma diagnósticos y no debe utilizarse para tomar decisiones clínicas reales. Ante dolor intenso, síntomas neurológicos, fiebre alta, confusión, debilidad o dolor posterior a un golpe, se recomienda acudir con un profesional de la salud.

---

## Autor

Proyecto individual desarrollado como evidencia de aprendizaje en Flutter y control de versiones con GitHub.