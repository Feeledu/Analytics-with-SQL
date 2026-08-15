/* Adapted from "Exploring Chinook Dataset.sas" (Feeledu/Analytics-with-SQL).
   Original read chinook.employees from the same OneDrive-hosted libname as
   the rest of the script. Here the classic Chinook employees table (same
   columns: EmployeeID/FirstName/LastName/BirthDate/HireDate/Title) is
   built inline with DATALINES (the runner ships SAS source only, no
   sibling data files), and the retirement-age queries below run with the
   same yrdif()/Today() logic as the source. The source wrapped
   BirthDate/HireDate in datepart() because they came from a datetime
   column in the original database; here they're built as plain SAS dates
   already, so datepart() is dropped accordingly. */

data employees;
    length EmployeeID 8 FirstName $12 LastName $12 Title $20;
    format BirthDate HireDate date9.;
    infile datalines dsd truncover;
    input EmployeeID FirstName :$12. LastName :$12. BirthDate :date9. HireDate :date9. Title :$20.;
    datalines;
1,Andrew,Adams,18FEB1962,14AUG2002,General Manager
2,Nancy,Edwards,08DEC1958,01MAY2002,Sales Manager
3,Jane,Peacock,29AUG1973,01APR2002,Sales Support Agent
4,Margaret,Park,19SEP1947,03MAY2003,Sales Support Agent
5,Steve,Johnson,03MAR1965,17OCT2003,Sales Support Agent
6,Michael,Mitchell,01JUL1973,17OCT2003,IT Manager
7,Robert,King,29MAY1970,02JAN2004,IT Staff
8,Laura,Callahan,09JAN1968,04MAR2004,IT Staff
;
run;

/*How many employees do we have, how many are about to retire (age > 60),
how long are they in the company? */

/**Employees'ID, First name, Last name, Age and years in the company*/

proc sql;
	select EmployeeID, FirstName, LastName,
			yrdif(BirthDate, Today()) as Age,
			yrdif(HireDate, Today()) as Corporate_years
	from employees
	order by 4 desc;
quit;

/*How many employees are more than 60 years old. They can be considered as retirees if the retire age is 60 years*/
proc sql;
	select count(*)
	from employees
	where yrdif(BirthDate, Today()) in (select yrdif(BirthDate, Today())
					from employees
					where yrdif(BirthDate, Today()) > 60);
quit;
