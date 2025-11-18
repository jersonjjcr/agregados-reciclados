# Análisis de Agregados Reciclados

Proyecto de caracterización y optimización de agregados reciclados para concreto estructural.

## 🔧 Scripts de Simulación

### 1. comparative_analysis.m
**Propósito**: Compara propiedades físicas y mecánicas entre agregados de Toluviejo y San Cayetano.

**Características**:
- Análisis de densidad, absorción y resistencia a compresión
- Generación de gráficos de barras comparativos
- Cálculo de diferencias porcentuales entre formaciones

### 2. replacement_simulation.m
**Propósito**: Simula el efecto de reemplazar agregados naturales por reciclados.

**Características**:
- Modelado de reemplazo progresivo (0% a 100%)
- Evaluación de densidad y absorción en diferentes porcentajes
- Determinación de puntos óptimos por localidad

### 3. correlation_analysis.m
**Propósito**: Analiza correlaciones entre propiedades físicas y resistencia.

**Características**:
- Cálculo de coeficientes de correlación por localidad
- Análisis de regresión lineal
- Modelos predictivos diferenciados

## 🚀 Instalación y Uso

### Prerrequisitos
- **Octave** (versión 6.0 o superior)
- **Toolboxes**: statistics, optim

### Ejecución
1. Clonar el repositorio:
```bash
git clone https://github.com/usuario/agregados-reciclados.git
cd agregados-reciclados
```

2. Abrir Octave y ejecutar los scripts:
```octave
comparative_analysis
replacement_simulation
correlation_analysis
```

## 📊 Datos de Entrada

Los datos experimentales se encuentran en `data/data_input.xlsx` con las siguientes hojas:
- Toluviejo: Muestras de la formación Toluviejo
- San Cayetano: Muestras de la formación San Cayetano

## 📈 Resultados

Cada script genera gráficos y reportes en consola con:
- Comparativas entre localidades
- Porcentajes óptimos de reemplazo
- Coeficientes de correlación
- Análisis estadísticos

## 📄 Licencia

Este proyecto está bajo la Licencia MIT - ver el archivo `LICENSE` para más detalles.
