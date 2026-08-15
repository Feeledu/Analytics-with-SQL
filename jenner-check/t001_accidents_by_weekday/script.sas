/* Adapted from "Eda Brazil.sas" (Feeledu/Analytics-with-SQL).
   Original imported accidents_2017 from a hardcoded local CSV path
   (C:\Users\feledu1\Desktop\...\accidents_2017.csv) via a FILENAME + PROC
   IMPORT. Here the same-shaped table is built inline with DATALINES (the
   runner ships SAS source only, no sibling data files) so the PROC SQL
   logic below is unchanged from the source repo. */

data accidents_2017;
    infile datalines dsd truncover;
    input Weekday :$9. Month :$9. Day Hour Part_of_the_day :$9.
          Mild_injuries Serious_injuries Victims;
    datalines;
Monday,January,3,8,Morning,4,1,5
Tuesday,January,4,17,Afternoon,2,0,2
Wednesday,January,5,9,Morning,3,0,3
Friday,February,20,21,Night,5,2,7
Saturday,February,21,23,Night,1,0,1
Sunday,March,15,12,Midday,2,1,3
Monday,March,16,7,Morning,1,0,1
Friday,April,10,18,Afternoon,6,3,9
Monday,May,4,8,Morning,2,0,2
Friday,June,12,20,Night,3,1,4
Saturday,June,13,22,Night,4,2,6
Monday,July,6,9,Morning,2,0,2
Friday,August,7,19,Afternoon,3,1,4
Saturday,September,5,23,Night,2,0,2
Sunday,September,6,13,Midday,1,0,1
Monday,October,3,8,Morning,3,1,4
Friday,October,7,18,Afternoon,5,2,7
Friday,November,4,17,Afternoon,2,0,2
Saturday,November,5,22,Night,3,1,4
Monday,December,7,8,Morning,1,0,1
;
run;

/** Average accidents on the different days of the week**/

PROC SQL;
select Weekday, count(Mild_injuries) as No_of_accidents, sum(Mild_injuries) as Total_Mild_Injuries, sum(Serious_injuries) as Total_Serious_injuries
from ACCIDENTS_2017
group by Weekday
order by No_of_accidents desc
;
QUIT;

/** Average accidents on the different months of the year**/
PROC SQL;
select Month, count(Mild_injuries) as No_of_accidents, sum(Mild_injuries) as Total_Mild_Injuries, sum(Serious_injuries) as Total_Serious_injuries
from ACCIDENTS_2017
group by Month
order by No_of_accidents desc
;
QUIT;

/** Day of the week with most serious injuries **/
PROC SQL;
select Weekday, sum(Serious_injuries) as Most_Serious_injuries
from ACCIDENTS_2017
group by Weekday
having Most_Serious_injuries >= ALL (select sum(Serious_injuries)
from ACCIDENTS_2017
group by Weekday)
;
QUIT;
