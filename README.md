# 📊 Proyecto Data Warehouse - Análisis Nutricional

## 📝 Descripción del Proyecto

Este proyecto implementa un **Data Warehouse (DWH)** completo para el análisis de datos nutricionales de familias, utilizando Pentaho Data Integration (PDI) como herramienta ETL principal. El sistema integra datos de múltiples fuentes sobre personas, familias, alimentos e ingesta, y los estructura en un modelo dimensional tipo estrella optimizado para análisis mediante Power BI.

### 🎯 Objetivo

Construir un sistema de Business Intelligence que permita analizar:

- Patrones de consumo alimenticio por persona y familia
- Distribución geográfica del consumo
- Relación entre características demográficas (educación, actividad, edad) y hábitos alimenticios
- Tendencias temporales de ingesta

## 🏛️ Arquitectura del Sistema

El proyecto sigue una arquitectura de 3 capas:

```
┌─────────────────────┐
│  FUENTES DE DATOS   │ (Archivos CSV, XLSX, ODS)
└──────────┬──────────┘
           │
           ↓
┌─────────────────────┐
│   DSA (Data Stage   │ (Área de preparación)
│      Area)          │ - Limpieza de datos
└──────────┬──────────┘ - Estandarización
           │            - Integracion de catálogos
           ↓
┌─────────────────────┐
│   EDW (Enterprise   │ (Data Warehouse)
│   Data Warehouse)   │ - Dimensiones SCD Tipo 2
└──────────┬──────────┘ - Tabla de hechos
           │            - Modelo dimensional estrella
           ↓
┌─────────────────────┐
│  VISUALIZACIÓN BI   │ (Power BI)
└─────────────────────┘
```

## 📁 Estructura del Proyecto

| Carpeta                      | Contenido                                 | Propósito                                                                               |
| ---------------------------- | ----------------------------------------- | --------------------------------------------------------------------------------------- |
| **fuentes/**                 | Archivos fuente internos (XLSX, CSV, ODS) | Datos originales de personas, familias, ingesta, alimentos y catálogos de referencia    |
| **fuentes externas/**        | Datos de referencia geográfica            | Catálogos de ubicaciones geográficas de Perú, Ecuador, Colombia y códigos ISO de países |
| **transformaciones/dsa/**    | Transformaciones PDI (.ktr)               | Carga de datos desde archivos fuente hacia el esquema DSA (limpieza y estandarización)  |
| **transformaciones/dumies/** | Transformaciones PDI (.ktr)               | Generación de registros dummy (ID=0) en dimensiones para valores desconocidos           |
| **transformaciones/edw/**    | Transformaciones PDI (.ktr)               | Carga de dimensiones SCD Tipo 2 y tabla de hechos hacia el esquema EDW                  |
| **jobs/**                    | Jobs de orquestación PDI (.kjb)           | Secuencias de ejecución que coordinan múltiples transformaciones                        |
| **sql/**                     | Scripts SQL                               | Definiciones DDL del Data Warehouse, queries y funciones auxiliares                     |
| **powerbi/**                 | Archivos Power BI (.pbix)                 | Dashboards y reportes de análisis de datos                                              |
| **documentacion/**           | Documentos del proyecto                   | Análisis y documentación adicional del proyecto                                         |

## 🗂️ Modelo de Datos

### 🔄 Esquema DSA (Data Stage Area)

Capa intermedia donde se limpian y estandarizan los datos:

**Tablas principales:**

- `dsa.persona` - Datos demográficos de personas
- `dsa.familia` - Información de núcleos familiares
- `dsa.ingesta` - Registros brutos de consumo alimenticio
- `dsa.alimentopreparado` - Catálogo de alimentos preparados

**Tablas de referencia:**

- Catálogos: `actividad`, `educacion`, `parentesco`, `sexo`, `sujeto_estudio`
- Geografía: `ubigeo_peru`, `dpa_ecuador`, `divipola_colombia`, `iso_3166_paises`

### 🏢 Esquema EDW (Enterprise Data Warehouse)

Modelo dimensional tipo **estrella** con las siguientes tablas:

#### 📏 Dimensiones (Slowly Changing Dimensions Tipo 2)

**1. d_persona**
Contiene información demográfica completa de las personas incluyendo datos de educación, sexo, parentesco, actividad laboral y sujeto de estudio. Implementa versionamiento SCD Tipo 2 para mantener historial de cambios.

**2. d_alimentopreparado**
Catálogo de alimentos preparados con información nutricional y porcentaje de parte comestible. Mantiene historial de cambios en la información de cada alimento.

**3. d_ubi_geo**
Dimensión geográfica jerárquica con niveles: País → Provincia → Cantón → Parroquia. Incluye datos de múltiples países (Ecuador, Perú, Colombia) según estándar ISO 3166.

**4. d_tiempo**
Dimensión de tiempo pregenerada con granularidad diaria, incluyendo información de año, mes (nombre y número) y día. Formato de clave: YYYYMMDD.

#### 📊 Tabla de Hechos

**h_ingesta**
Registra el consumo alimenticio (en gramos) por persona, ubicación geográfica y fecha de encuesta. Cada registro representa la cantidad consumida de un alimento específico por una persona en una fecha determinada.

**Métricas:** consumo (gramos), cantidad_personas
**Granularidad:** persona-alimento-ubicación-fecha

## ⚙️ Requisitos del Sistema

### 💻 Software Necesario

1. **Pentaho Data Integration (PDI)**
2. **Java Development Kit (JDK)**
3. **PostgreSQL**
4. **Power BI Desktop**

### 🔧 Configuración de Base de Datos

**Conexión PostgreSQL en Pentaho:**

- **Nombre conexión:** `practica_1`
- **Host:** localhost
- **Puerto:** 5432
- **Base de datos:** practica_1
- **Usuario:** postgres
- **Password:** [configurar según tu instalación]

## 🚀 Instalación y Configuración

### 🛠️ 1. Preparación del Entorno

**Windows:**

```cmd
# Configurar variables de entorno
set JAVA_HOME=C:\Program Files\Java\jdk-11
set PENTAHO_HOME=C:\pentaho\data-integration
set PATH=%JAVA_HOME%\bin;%PENTAHO_HOME%;%PATH%
```

**Linux:**

```bash
export JAVA_HOME=/usr/lib/jvm/java-11-openjdk-amd64
export PENTAHO_HOME=/opt/pentaho/data-integration
export PATH=$JAVA_HOME/bin:$PENTAHO_HOME:$PATH
```

### 🗄️ 2. Crear Base de Datos

1. Conectar a PostgreSQL como usuario postgres
2. Crear base de datos: `practica_1` con encoding UTF8
3. Crear esquemas: `dsa` y `edw`
4. Ejecutar el script: `sql/edw practica 1.sql`
5. Ejecutar la función para generar dimensión tiempo: `edw.llenar_d_tiempo(2002, 2030)`

### ⚙️ 3. Configurar Rutas en Pentaho

Abrir cada archivo `.ktr` y `.kjb` y verificar/ajustar:

- Rutas de archivos fuente
- Conexión a base de datos `practica_1`
- Credenciales de PostgreSQL

## ▶️ Ejecución del Proyecto

### 📋 Secuencia de Ejecución

El proceso ETL debe ejecutarse en el siguiente orden:

#### 1️⃣ **Paso 1: Carga de Fuentes Externas (Catálogos Geográficos)**

```bash
# Windows
"%PENTAHO_HOME%\Kitchen.bat" /file:"D:\bigdata pj2\jobs\carga_dsa_fuentes_externas.kjb" /level:Basic

# Linux
$PENTAHO_HOME/kitchen.sh -file="/home/user/bigdata pj2/jobs/carga_dsa_fuentes_externas.kjb" -level=Basic
```

**Transformaciones ejecutadas:**

- `ubigeo_inei_2016_peru.ktr` - Ubigeos de Perú
- `dpa_2023_ec.ktr` - División política administrativa Ecuador
- `divipola_2012_colombia.ktr` - División política Colombia
- `ISO_3166.ktr` - Catálogo de países

#### 2️⃣ **Paso 2: Carga de Fuentes Internas (Datos Operacionales)**

```bash
# Windows
"%PENTAHO_HOME%\Kitchen.bat" /file:"D:\bigdata pj2\jobs\carga_dsa_fuentes_internas.kjb" /level:Basic

# Linux
$PENTAHO_HOME/kitchen.sh -file="/home/user/bigdata pj2/jobs/carga_dsa_fuentes_internas.kjb" -level=Basic
```

**Transformaciones ejecutadas:**

- `dsa_persona.ktr` - Carga personas (de persona.xlsx)
- `dsa_familia.ktr` - Carga familias (de familia.xlsx)
- `dsa_ingesta.ktr` - Carga ingestas (de ingesta.xlsx)
- `dsa_alimentopreparado.ktr` - Carga alimentos (de alimentoPreparado.xlsx)
- `dsa_actividad.ktr`, `dsa_educacion.ktr`, etc. - Catálogos

#### 3️⃣ **Paso 3: Carga de Dimensiones Dummy**

```bash
# Windows
"%PENTAHO_HOME%\Kitchen.bat" /file:"D:\bigdata pj2\jobs\carga_edw_dumies.kjb" /level:Basic

# Linux
$PENTAHO_HOME/kitchen.sh -file="/home/user/bigdata pj2/jobs/carga_edw_dumies.kjb" -level=Basic
```

**Propósito:** Insertar registros por defecto (ID = 0) para valores desconocidos o no aplicables.

#### 4️⃣ **Paso 4: Carga de Dimensiones EDW (SCD Tipo 2)**

Ejecutar manualmente cada job desde PDI o usar scripts de automatización

## ✅ Validación de Datos

Después de ejecutar el ETL, validar:

1. **Verificar conteos en esquema DSA**

   - Revisar que las tablas `persona`, `familia`, `ingesta` y `alimentopreparado` tengan datos

2. **Verificar conteos en esquema EDW**

   - Dimensiones: `d_persona`, `d_alimentopreparado`, `d_ubi_geo`, `d_tiempo`
   - Tabla de hechos: `h_ingesta`

3. **Verificar registros dummy (ID = 0)**

   - Cada dimensión debe tener un registro con ID = 0 para valores desconocidos

4. **Ejecutar consultas de análisis básico**
   - Consumo por sexo, ubicación geográfica, rango de fechas
   - Verificar que los joins entre hechos y dimensiones funcionen correctamente

## 🔗 Conexión con Power BI

### ⚙️ Configuración de Fuente de Datos

1. Abrir Power BI Desktop
2. **Obtener datos** → **PostgreSQL**
3. Configurar conexión

### 📐 Medidas DAX Recomendadas

```dax
// Consumo Total
Consumo Total = SUM(h_ingesta[consumo])

// Consumo Promedio por Persona
Consumo Promedio = AVERAGE(h_ingesta[consumo])

// Número de Personas
Total Personas = DISTINCTCOUNT(h_ingesta[id_persona])

// Consumo per cápita
Consumo Per Capita = DIVIDE([Consumo Total], [Total Personas], 0)

// Personas por ubicación
Personas por Ubicacion =
    CALCULATE(
        DISTINCTCOUNT(h_ingesta[id_persona]),
        FILTER(
            ALL(d_ubi_geo),
            d_ubi_geo[id_ubi_geo] = SELECTEDVALUE(d_ubi_geo[id_ubi_geo])
        )
    )
```

## 📈 Casos de Uso y Análisis

### 👥 1. Análisis Demográfico

- Distribución de consumo por sexo, edad, nivel educativo
- Patrones de consumo por actividad económica
- Relación entre talla y consumo alimenticio

### 🌍 2. Análisis Geográfico

- Consumo por país, provincia, cantón
- Mapa de calor de consumo per cápita
- Comparativa entre regiones

### 📅 3. Análisis Temporal

- Tendencias de consumo por año/mes
- Estacionalidad en la ingesta de alimentos
- Evolución histórica de hábitos alimenticios

### 🍎 4. Análisis de Alimentos

- Top alimentos más consumidos
- Porcentajes de comestibilidad promedio
- Diversidad alimenticia por región

### 👨‍👩‍👧‍👦 5. Análisis Familiar

- Consumo promedio por tamaño de familia
- Patrones por tipo de parentesco
- Núcleos familiares con mayor/menor consumo

## 🔧 Mantenimiento y Mejoras

### 🔄 Actualización de Datos

Para actualizar datos existentes:

1. Reemplazar archivos en carpeta `fuentes/`
2. Ejecutar jobs en el orden especificado
3. Las SCD Tipo 2 mantendrán historial automáticamente

### 🧹 Limpieza de Datos Antiguos

- Eliminar versiones antiguas de dimensiones SCD (mantener solo registros vigentes o del último año)
- Ejecutar VACUUM FULL ANALYZE en tablas grandes para liberar espacio
- Revisar periódicamente el tamaño de la tabla de hechos

### ⚡ Optimización de Rendimiento

- Crear índices en claves foráneas de la tabla de hechos
- Crear índices en campos frecuentemente usados en filtros (país, fecha, etc.)
- Ejecutar ANALYZE periódicamente para actualizar estadísticas de consultas
- Considerar particionamiento de la tabla de hechos por fecha si crece mucho

## 🐛 Solución de Problemas

### 💾 Error "OutOfMemoryError" en Pentaho

```
Editar Spoon.bat o spoon.sh:
Aumentar memoria JVM:
-Xms1024m -Xmx2048m
```

### 🔤 Error de caracteres especiales

```
Verificar encoding de base de datos (debe ser UTF8)
Si hay problemas, recrear base de datos con encoding UTF8 y collation es_ES.UTF-8
```

### 🐌 Transformaciones lentas

```
1. Verificar índices en tablas DSA y EDW
2. Aumentar commit size en Table Output (de 1000 a 10000)
3. Deshabilitar logging detallado
4. Usar "Use batch update" en Table Output
```

## 📖 Glosario

- **DSA:** Data Stage Area - Área de preparación de datos
- **EDW:** Enterprise Data Warehouse - Almacén de datos empresarial
- **SCD:** Slowly Changing Dimension - Dimensión que cambia lentamente
- **ETL:** Extract, Transform, Load - Extraer, Transformar, Cargar
- **PDI:** Pentaho Data Integration - Herramienta ETL de Pentaho
- **KTR:** Archivo de transformación de Pentaho (.ktr)
- **KJB:** Archivo de job de Pentaho (.kjb)
- **Surrogate Key:** Clave sustituta (ID autogenerado)
- **Business Key:** Clave de negocio (código fuente original)
- **Fact Table:** Tabla de hechos (medidas numéricas)
- **Dimension Table:** Tabla de dimensión (atributos descriptivos)
- **Star Schema:** Esquema estrella (modelo dimensional)

## 📚 Recursos y Referencias

- **Pentaho Documentation:** https://help.hitachivantara.com/
- **PostgreSQL Manual:** https://www.postgresql.org/docs/
- **Power BI Documentation:** https://docs.microsoft.com/power-bi/
- **Kimball Methodology:** https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/

## 👤 Autor

Mirai

Cualquier contribucion es bienvenida.
