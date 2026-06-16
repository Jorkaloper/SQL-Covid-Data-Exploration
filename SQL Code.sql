Select *
From PortfolioProject1..Vacinations
Where location = 'Peru'
order by 3,4

--Select *
--From PortfolioProject1..Vacinations
--order by 3,4

--Select Location, date, total_cases, total_deaths, total_cases/total_deaths * 100 as PorcentajeMuertes
--From PortfolioProject1..Deaths

-- 1. Probabilidad de muerte por infección en Perú (Porcentaje de muertes sobre casos totales)
-- Nota: Se requiere conversión de tipos de datos (CAST/CONVERT) para evitar errores aritméticos.

Select Location, date, total_cases, total_deaths,
CONVERT(DECIMAL(15, 3), total_cases) AS 'casos'
    ,CONVERT(DECIMAL(15, 3), total_deaths) AS 'muertes'
    ,CONVERT(DECIMAL(15, 3), (CONVERT(DECIMAL(15, 3), total_deaths) / NULLIF(CONVERT(DECIMAL(15, 3), total_cases), 0)*100)) AS 'PorcentajeMuertes'
from PortfolioProject1..Deaths
where location = 'Peru'
order by 1,2

-- 2. Porcentaje de la población infectada por Covid-19 en Perú a lo largo del tiempo
Select Location, date, total_cases, Population,
CONVERT(DECIMAL(15, 3), total_cases) AS 'casos'
    ,CONVERT(DECIMAL(15, 3), population) AS 'pob'
    ,CONVERT(DECIMAL(15, 3), (CONVERT(DECIMAL(15, 3), total_cases) / NULLIF(CONVERT(DECIMAL(15, 3), population), 0)*100)) AS 'CasosCovidPorPoblacion'
from PortfolioProject1..Deaths
where location = 'Peru'
order by 1,2

-- 3. Análisis del pico máximo de muertes confirmadas por país a nivel global


Select Location, Max(cast(total_deaths as float)) as RecuentoTotalMuertes
from PortfolioProject1..Deaths
--where location = 'Peru'
--where continent is not null
Group by location
order by RecuentoTotalMuertes desc

-- 4. Análisis del pico máximo de muertes confirmadas, enfocado en Sudamérica

Select location, Max(cast(total_deaths as float)) as RecuentoTotalMuertes
from PortfolioProject1..Deaths
where location = 'South America'
--where continent is null
Group by location
order by RecuentoTotalMuertes desc

-- 5. Relación entre la Población Total y las Nuevas Vacunaciones Diarias a nivel global
Select dea.continent, dea.location, dea.date, dea.population, vac.new_vaccinations
From PortfolioProject1..Vacinations vac
Join PortfolioProject1..Deaths dea
	On dea.location = vac.location
	and dea.date = vac.date
Where dea.continent is not null
Order by 2,3

-- 6. Cálculo del total acumulado (Rolling Count) de vacunaciones en Perú

Select dea.continent, dea.location, dea.date, dea.population, vac.new_vaccinations, 
Sum(cast(vac.new_vaccinations as float)) over (Partition by dea.location Order by dea.location, dea.date) as vacunaciones_hasta_fecha
From PortfolioProject1..Vacinations vac
Join PortfolioProject1..Deaths dea
	On dea.location = vac.location
	and dea.date = vac.date
Where dea.location = 'Peru'


-- 7. Uso de Tabla Temporal (Temp Table) para calcular el porcentaje de vacunación acumulada
Drop Table if exists #porcentajepoblacionvacunada
Create Table #porcentajepoblacionvacunada
(
Continent nvarchar(255),
Location nvarchar(255),
Date datetime,
Population numeric,
new_vaccinations numeric,
vacunaciones_hasta_fecha numeric)

Insert into #porcentajepoblacionvacunada
Select dea.continent, dea.location, dea.date, dea.population, new_vaccinations, 
Sum(cast(vac.new_vaccinations as float)) over (Partition by dea.location Order by dea.location, dea.date) as vacunaciones_hasta_fecha
From PortfolioProject1..Vacinations vac
Join PortfolioProject1..Deaths dea
	On dea.location = vac.location
	and dea.date = vac.date
Where dea.location = 'Peru'

Select *, (vacunaciones_hasta_fecha/population)*100
from #porcentajepoblacionvacunada

GO

-- 8. Creación de Vista permanente para almacenar datos y facilitar visualizaciones (Ej. Tableau/PowerBI)
Create View porcentajepoblacionvacunada as 
Select dea.continent, dea.location, dea.date, dea.population, new_vaccinations, 
Sum(cast(vac.new_vaccinations as float)) over (Partition by dea.location Order by dea.location, dea.date) as vacunaciones_hasta_fecha
From PortfolioProject1..Vacinations vac
Join PortfolioProject1..Deaths dea
	On dea.location = vac.location
	and dea.date = vac.date
Where dea.location = 'Peru'

GO

Select *
From porcentajepoblacionvacunada

