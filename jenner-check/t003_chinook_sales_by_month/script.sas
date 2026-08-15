/* Adapted from "Exploring Chinook Dataset.sas" (Feeledu/Analytics-with-SQL).
   Original read chinook.Invoices from a libname pointed at a local OneDrive
   path (C:\Users\mobama\OneDrive - IESEG\...\Chinook dataset-20200922).
   Here the same-shaped invoices table (InvoiceId/CustomerId/InvoiceDate/
   Total, the classic Chinook sample schema the script targets) is built
   inline with DATALINES (the runner ships SAS source only, no sibling data
   files), and the "company sales per month" query runs unmodified. */

data invoices;
    length InvoiceId CustomerId 8 Total 8;
    format InvoiceDate datetime20.;
    infile datalines dsd truncover;
    input InvoiceId CustomerId InvoiceDate :datetime20. Total;
    datalines;
1,1,03JAN2017:00:00:00,5.94
2,2,19JAN2017:00:00:00,0.99
3,3,01FEB2017:00:00:00,1.98
4,1,15FEB2017:00:00:00,7.96
5,4,08MAR2017:00:00:00,3.96
6,2,22MAR2017:00:00:00,5.94
7,5,05APR2017:00:00:00,8.91
8,3,19APR2017:00:00:00,1.98
9,1,02MAY2017:00:00:00,13.86
10,4,30MAY2017:00:00:00,0.99
11,2,14JUN2017:00:00:00,1.98
12,5,28JUN2017:00:00:00,3.96
;
run;

/*Financial*/
/***** What about company sales (and the evolution over the years, or eg per
month)? Make sure to accurately sort your results******/

proc sql;
	select year(datepart(InvoiceDate)) as Year,
	case month(datepart(InvoiceDate))
		WHEN 1 THEN 'January'
        WHEN 2 THEN 'February'
        WHEN 3 THEN 'March'
        WHEN 4 THEN 'April'
        WHEN 5 THEN 'May'
        WHEN 6 THEN 'June'
        WHEN 7 THEN 'July'
        WHEN 8 THEN 'August'
        WHEN 9 THEN 'September'
        WHEN 10 THEN 'October'
        WHEN 11 THEN 'November'
        ELSE 'December'
END as Month,
sum(Total) as Sales
	from invoices
	group by 1,2
	order by 1 desc, 2 asc;
quit;
