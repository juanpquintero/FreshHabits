---
version: alpha
name: FreshHabits
description: Identidad visual y sistema de diseño para la aplicación de bienestar y cese de nicotina.
colors:
  primary: "#2EB67D"
  secondary: "#36C5F0"
  tertiary: "#ECB22E"
  neutral: "#F8FAFC"
  surface: "#FFFFFF"
  on-surface: "#0F172A"
typography:
  headline-display:
    fontFamily: Nunito
    fontSize: 32px
    fontWeight: 700
    lineHeight: 1.2
  body-md:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: 400
    lineHeight: 1.5
  label-sm:
    fontFamily: Inter
    fontSize: 12px
    fontWeight: 600
    lineHeight: 1
    letterSpacing: 0.05em
rounded:
  sm: 8px
  md: 16px
  lg: 24px
  full: 9999px
spacing:
  xs: 4px
  sm: 8px
  md: 16px
  lg: 24px
  xl: 32px
components:
  button-primary:
    backgroundColor: "{colors.primary}"
    textColor: "#FFFFFF"
    rounded: "{rounded.full}"
    padding: 16px
---

## Overview

FreshHabits es una aplicación enfocada en el bienestar, diseñada para ayudar a los usuarios a superar la adicción a la nicotina a través de refuerzos positivos, calma y la transformación de hábitos. El lenguaje de diseño debe evocar una sensación de respiración profunda, claridad y seguridad. La interfaz debe sentirse como un acompañante de apoyo: limpia, intuitiva y libre de prejuicios. Se evita la sobrecarga visual para no abrumar a los usuarios que puedan estar experimentando "niebla mental" por la abstinencia, enfocándose en el progreso y la salud integral.

## Colors

La paleta de colores está construida en torno a la salud, la tranquilidad y el éxito.

- **Primary (#2EB67D):** Un verde menta vibrante pero calmante. Se utiliza para la interfaz principal, barras de progreso y acciones positivas para denotar salud, aire fresco y renovación.
- **Secondary (#36C5F0):** Un azul cielo claro y expansivo. Desplegado para funciones de calma, ejercicios de respiración guiada y botones de emergencia (S.O.S) para manejar el antojo.
- **Tertiary (#ECB22E):** Un ámbar/dorado cálido y enérgico. Reservado exclusivamente para la gamificación: recompensas, logros desbloqueados y rachas, proporcionando un estímulo visual satisfactorio.
- **Neutral (#F8FAFC) y Surface (#FFFFFF):** Fondos en blanco roto suave y tarjetas en blanco puro garantizan la máxima legibilidad y una sensación de amplitud.
- **On-Surface (#0F172A):** Un tono pizarra oscuro para el texto principal, altamente legible pero menos agresivo a la vista que un negro puro.

## Typography

La estrategia tipográfica equilibra la cercanía emocional con la claridad absoluta.

- **Headlines:** Utiliza **Nunito** para otorgar una voz suave, redondeada y amigable. Hace que los hitos y el progreso se sientan acogedores y alcanzables.
- **Body & Labels:** Emplea **Inter** por su excepcional legibilidad. Cuando los usuarios experimentan ansiedad o "craving", la información debe procesarse instantáneamente sin esfuerzo visual.

## Layout

El diseño sigue un modelo de **Cuadrícula Fluida basada en Tarjetas** para asegurar que la información (estadísticas, retos, diario) esté nítidamente compartimentada.

El espaciado es generoso (utilizando la escala de 16px y 24px) para permitir que la interfaz "respire". Los objetivos táctiles (touch targets), especialmente para las herramientas de alivio de ansiedad, son intencionalmente grandes para facilitar su uso rápido en momentos de estrés.

## Elevation & Depth

La elevación se mantiene al mínimo para conservar una estética moderna y plana.

La profundidad visual se logra a través de **Capas Tonales Suaves**. El fondo principal utiliza el color neutral suave, mientras que los elementos interactivos y los paneles de control descansan sobre superficies blancas puras con sombras muy sutiles y difuminadas. Esto crea una jerarquía amable sin sentirse pesada.

## Shapes

El lenguaje de formas prioriza la **Suavidad y la Seguridad**.

Las esquinas afiladas o en ángulo recto se evitan por completo. Las tarjetas y contenedores utilizan un radio de esquina de 16px a 24px, mientras que los botones de acción principal son completamente redondeados (forma de píldora). Esta geometría orgánica refuerza el papel de la aplicación como un entorno reconfortante.

## Components

- **Botones:** Los botones primarios tienen forma de píldora y utilizan el verde menta primario para fomentar el impulso hacia adelante.
- **Anillos de Progreso:** Círculos gruesos y grandes para mostrar visualmente las metas diarias y el tiempo sin consumir nicotina.
- **Insignias de Logro:** Utilizan el color dorado terciario con sombras internas suaves para sentirse como recompensas tangibles de alta calidad.
- **Botón S.O.S:** Una acción prominente y de fácil acceso diseñada para brindar ayuda inmediata mediante ejercicios de respiración o distracción activa.

## Do's and Don'ts

- **Do** usar abundante espacio en blanco para reducir la carga cognitiva durante los momentos de ansiedad.
- **Do** destacar los hitos positivos (dinero ahorrado, tiempo ganado, mejoras físicas) en el centro de la experiencia.
- **Don't** utilizar colores alarmistas (como rojos intensos o negros agresivos) ni imágenes médicas aterradoras que generen culpa.
- **Don't** mezclar esquinas afiladas con redondeadas en la misma vista.
- **Don't** saturar el panel principal; mantén al usuario enfocado en su progreso positivo inmediato.