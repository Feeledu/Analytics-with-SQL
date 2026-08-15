/* Adapted from "Eda Brazil.sas" (Feeledu/Analytics-with-SQL).
   Original imported unemployment from a hardcoded local CSV path via a
   FILENAME + PROC IMPORT. Here the same-shaped table (District_Name,
   Neighborhood_Name, Neighborhood_Code, Gender, Number, Year) is built
   inline with DATALINES (the runner ships SAS source only, no sibling data
   files) so the male/female ratio-by-district query below runs unmodified. */

data unemployment;
    length District_Name $20 Neighborhood_Name $20 Neighborhood_Code Number Year 8 Gender $4;
    infile datalines dsd truncover;
    input District_Name :$20. Neighborhood_Name :$20. Neighborhood_Code Gender :$4. Number Year;
    datalines;
Eixample,la Dreta de l'Eixample,1,Male,120,2017
Eixample,la Dreta de l'Eixample,1,Fema,95,2017
Ciutat Vella,el Raval,2,Male,80,2017
Ciutat Vella,el Raval,2,Fema,70,2017
Sants-Montjuic,la Bordeta,3,Male,60,2017
Sants-Montjuic,la Bordeta,3,Fema,55,2017
Horta-Guinardo,el Carmel,4,Male,45,2017
Horta-Guinardo,el Carmel,4,Fema,50,2017
Sant Marti,el Poblenou,5,Male,90,2017
Sant Marti,el Poblenou,5,Fema,88,2017
;
run;

/* what's the ratio of unemployed male to female in every district */
proc sql;
select District_Name, sum(a.Total_Males) / sum(b.Total_Females) as Gender_ratio
from
(select p2.District_Name as District_Name, sum(p2.Number) as Total_Males
   from unemployment as p2
   where gender = 'Male'
   group by p2.District_Name, Gender) as a,
(select p1.District_Name as p1District_Name, sum(p1.Number) as Total_Females
   from unemployment as p1
   where gender = 'Fema'
   group by p1.District_Name, Gender) as b
 group by District_Name
;
quit;
