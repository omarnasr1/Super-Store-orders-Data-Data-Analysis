#  Super Store Orders Program Data Warehouse Project

##  Project Overview
this project is a complete data analytics solution for a retail superstore covering data integration, warehousing, modeling, and visualization to support business decision-making across customers, products, markets, and operations.

---

##  Objectives
- Build a scalable **data warehouse** for the SuperStore Sales program.
- Extract, Transform, and load the data using **SQL Server Integration Services (SSIS)**.
- Develop a **semantic model** with **SQL Server Analysis Services (SSAS)**.
- Create insightful **Power BI dashboards** for business analysis.
- Enable data-driven decision-making on Sales.

---

##  Tools & Technologies
- **SQL Server (SSMS)** → Data storage & management  
- **SSIS** → Data extraction, transformation, and loading (ETL)  
- **SSAS** → Semantic modeling and OLAP cube creation  
- **Power BI** → Visualization and reporting  

---

##  Data Warehouse Design
- **Fact Tables:**
  - `Fact_Sales` → Central fact table contains measures of Sales

- **Dimension Tables:**
  - `Date` → Time-based analysis  
  - `Customer` → Customer & segment details  
  - `Product` → Product & category details
  - `Location` → Country, state, postal details 
  - `Market` → Market & region details
  - `Category` → Category & sub-category details
  - `OrderPriority` → Priority & ship mode details

<table align="center">
  <tr>
    <td align="center">
      <b>Conceptual Model</b><br>
      <img src="SQL%20Queries%20&%20Data%20Model/Conceptual%20Data%20Model.png" width="400"/>
    </td>
    <td align="center">
      <b>Logical Model</b><br>
      <img src="SQL%20Queries%20&%20Data%20Model/Logical%20Data%20Model.png" width="450" height="600"/>
    </td>
  </tr>
</table>


---

## 📈 Power BI Dashboards
The Power BI report provides insights such as:
- Enrollment trends over time  
- Loyalty member distribution  
- Flight activity analysis  

## Power BI Dashboard Screenshots  

<table align="center">
  <tr>
    <td align="center">
      <b>Dashboard Home Page</b><br>
      <img src="PowerBI%20Report/Report%20ScreenShots/Report%20Cover%20Page.png" width="300"/>
    </td>
    <td align="center">
      <b>Data Overview</b><br>
      <img src="PowerBI%20Report/Report%20ScreenShots/Data%20Overview.png" width="300" />
    </td>
    <td align="center">
      <b>Filters Pane</b><br>
      <img src="PowerBI%20Report/Report%20ScreenShots/Filters%20.png" width="300"/>
    </td>
  </tr>
  
  <tr>
    <td align="center">
      <b>Page Navigation</b><br>
      <img src="PowerBI%20Report/Report%20ScreenShots/Page%20Navigation.png" width="300"/>
    </td>
    <td align="center">
      <b>Customers Analysis</b><br>
      <img src="PowerBI%20Report/Report%20ScreenShots/Customers%20Analysis.png" width="300" />
    </td>
    <td align="center">
      <b>Points Analysis</b><br>
      <img src="PowerBI%20Report/Report%20ScreenShots/Points%20Analysis.png" width="300"/>
    </td>
  </tr>
  
   <tr>
    <td align="center">
      <b>Emrollment Analysis</b><br>
      <img src="PowerBI%20Report/Report%20ScreenShots/Enrollment%20Analysis.png" width="300"/>
    </td>
  </tr>
</table>

## 📐 DAX Measures  
Some of the key DAX measures implemented in the semantic layer include:  

```DAX
-- Total Flights
Total Flights = COUNTROWS(FlightsActFact)

-- Total Members
Total Members = COUNTROWS(EnrollInfoDim)

-- Average Flights per Member
Avg Flights per Member = DIVIDE([Total Flights], [Total Members], 0)

-- Loyalty Points Redemption Rate
Redemption Rate = DIVIDE([Total Redemptions], [Total Earned Points], 0)

-- Member Duration (Years)
Member Duration = DATEDIFF(EnrollInfoDim[EnrollmentDate], TODAY(), YEAR)
```

## 🙏 Acknowledgment  
Thank you for taking the time to review this project. I truly appreciate your interest and support.  
