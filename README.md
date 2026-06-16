# Análisis de Datos de COVID-19 con SQL 🦠📊

## Descripción del Proyecto
Este proyecto es una exploración profunda de los datos globales de COVID-19 utilizando **SQL Server**, con un enfoque específico en las métricas de **Perú** y **Sudamérica**. El objetivo es extraer información clave sobre casos, muertes y la progresión de la vacunación a lo largo del tiempo, demostrando habilidades avanzadas de manipulación y análisis de datos en SQL.

## Habilidades y Técnicas SQL Utilizadas
- **Joins** (`INNER JOIN`)
- **Funciones de Ventana / Window Functions** (`OVER`, `PARTITION BY`)
- **Tablas Temporales** (`#TempTable`)
- **Vistas** (`CREATE VIEW`)
- **Funciones de Agregación** (`SUM`, `MAX`)
- **Conversión de Tipos de Datos** (`CAST`, `CONVERT`)
- **Manejo de Valores Nulos y Errores** (`NULLIF`)

## Consultas Destacadas
A lo largo de este script, se responden las siguientes preguntas y se preparan datos para visualización:
1. **Probabilidad de muerte por infección:** Cálculo del porcentaje de muertes (`total_deaths / total_cases`) en Perú.
2. **Porcentaje de infección poblacional:** Cálculo de qué porcentaje de la población contrajo el virus en una fecha determinada.
3. **Picos de mortalidad:** Búsqueda del recuento total y máximo de muertes por país y por el continente de Sudamérica.
4. **Progreso de vacunación acumulado:** Uso de *Window Functions* para llevar un conteo móvil y acumulativo de nuevas vacunaciones día a día.
5. **Preparación para Visualización:** Creación de una Tabla Temporal y una Vista permanente (`porcentajepoblacionvacunada`) que consolida los datos de población vs vacunación, lista para ser conectada a herramientas como Tableau o PowerBI.

## Fuente de Datos
Los datos crudos fueron extraídos de [Our World in Data - COVID-19 Dataset](https://ourworldindata.org/covid-deaths). El dataset masivo original fue limpiado y dividido en dos tablas principales (`Deaths` y `Vacinations`) para su importación a la base de datos `PortfolioProject1`.

*(Nota: Los archivos CSV originales de los datos no están incluidos en este repositorio debido a restricciones de tamaño de GitHub, pero pueden descargarse directamente del enlace superior).*
