/* Adapted from "Eda Brazil.sas" (Feeledu/Analytics-with-SQL).
   The source repo notes several misspelled/truncated DistrictName values in
   accidents_2017 (e.g. "Sarrià-San" vs the deaths table's
   "Sarrià-Sant Ge") that block a clean join to the deaths table, and fixes
   them with a run of PROC SQL UPDATE statements before merging. That
   cleanup + full outer join is reproduced here unchanged against a small
   inline sample carrying the same misspellings (the runner ships SAS
   source only, no sibling data files). */

data accidents_2017;
    length DistrictName $20 Victims 8;
    infile datalines dsd truncover;
    input DistrictName :$20. Victims;
    datalines;
Sarrià-San,5
Horta-Guin,3
Sant Andre,2
Ciutat Vel,7
Sant Martí,4
Sants-Mont,6
Eixample,9
;
run;

data deaths;
    length District_Name $20 Number 8 Year 4;
    infile datalines dsd truncover;
    input District_Name :$20. Number Year;
    datalines;
Sarrià-Sant Ge,2,2017
Horta-Guinardo,1,2017
Sant Andreu,1,2017
Ciutat Vella,3,2017
Sant Marti,2,2017
Sants-Montjuic,2,2017
Eixample,4,2017
;
run;

/*renaming mispelled rows in accidents_2017 to enable merge with deaths table*/
proc sql;
update accidents_2017
set DistrictName = 'Sarrià-Sant Ge'
where DistrictName = 'Sarrià-San';
quit;

proc sql;
update accidents_2017
set DistrictName = 'Horta-Guinardo'
where DistrictName = 'Horta-Guin';
quit;

proc sql;
update accidents_2017
set DistrictName = 'Sant Andreu'
where DistrictName = 'Sant Andre';
quit;

proc sql;
update accidents_2017
set DistrictName = 'Ciutat Vella'
where DistrictName = 'Ciutat Vel';
quit;

proc sql;
update accidents_2017
set DistrictName = 'Sant Marti'
where DistrictName = 'Sant Martí';
quit;

proc sql;
update accidents_2017
set DistrictName = 'Sants-Montjuic'
where DistrictName = 'Sants-Mont';
quit;

/*Now merging deaths and accidents table and confirming if correct order*/

proc sql;
select distinct DistrictName, District_Name, sum(Victims) as victims, deaths
from accidents_2017 as a
full outer join
(
select distinct District_Name, sum (Number) as deaths
from deaths
group by District_Name
) as b
on DistrictName = b.District_Name

group by DistrictName
;
quit;
