# Modelado de sistemas dinámicos con MATLAB y Simulink

## Descripción

Proyecto de modelado, simulación y análisis de sistemas dinámicos continuos y discretos utilizando MATLAB y Simulink.

Se estudia el comportamiento de un sistema físico mediante ecuaciones diferenciales ordinarias y se analiza la dinámica de un mapa discreto, considerando las condiciones iniciales, los parámetros del sistema y la estabilidad de sus puntos fijos.

## Contenido del proyecto

### 1. Sistemas dinámicos continuos: flujos continuos

Modelado de un sistema físico asociado al movimiento oscilatorio de una boya mediante Simulink.

Se implementa un modelo basado en ecuaciones diferenciales de segundo orden, utilizando bloques de integración, operaciones matemáticas y bloques de control de señales.

**Actividades desarrolladas:**

- Construcción del modelo de bloques en Simulink.
- Simulación numérica mediante el método Runge-Kutta de cuarto orden (ode4).
- Representación temporal de las soluciones.
- Visualización del espacio de fase.
- Cálculo del período y la amplitud de las oscilaciones.
- Análisis del efecto de los parámetros del sistema sobre su comportamiento dinámico.
- Representación de atractores para diferentes valores de los parámetros.

### 2. Sistemas dinámicos discretos: mapas discretos

Análisis de un mapa discreto definido por:

$$
x_{n+1}=x_n(1+\mu-x_n)
$$

Se estudia la influencia del parámetro \(\mu\) y de las condiciones iniciales sobre la evolución del sistema.

**Actividades desarrolladas:**

- Cálculo analítico de los puntos fijos.
- Clasificación de los puntos fijos según su estabilidad.
- Implementación del mapa en MATLAB.
- Construcción de diagramas de telaraña (Cobweb plots).
- Análisis de la convergencia de las iteraciones.
- Visualización del comportamiento del sistema para diferentes valores del parámetro.

## Herramientas utilizadas

- MATLAB.
- Simulink.
- Solver Runge-Kutta de cuarto orden (ode4).
- MATLAB Graphics.
- Análisis de sistemas dinámicos.

## Estructura del repositorio

- `src/simulink/`: modelos de simulación desarrollados en Simulink.
- `src/matlab/`: scripts y funciones implementados en MATLAB.
- `docs/`: documentación e informe del proyecto.
- `results/`: gráficos y resultados de las simulaciones.

## Requisitos

Para ejecutar los modelos y scripts se requiere MATLAB.

El modelo de sistemas continuos requiere Simulink.

La compatibilidad puede depender de la versión de MATLAB y de los componentes utilizados.

## Autor

Leonel Antonio Prudencio Castro

## Licencia

Este proyecto se distribuye bajo la licencia MIT. Consulta el archivo `LICENSE` para conocer sus condiciones de uso y distribución.
