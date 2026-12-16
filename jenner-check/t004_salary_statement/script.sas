data crew;
 input EmpID $ LastName $ Salary HireDate : date9.;
 format HireDate date9.;
 datalines;
E001 Adams 28000 03JAN2015
E002 Brown 39475 14MAR2012
E003 Clark 52000 22JUL2018
E004 Davis 84200 01NOV2009
E005 Evans 120000 30JUN2016
E006 Foster 160725 12FEB2011
E007 Green 190000 05SEP2005
;
proc print data=crew;
run;

data SalaryStatement;
   set crew;
   if Salary<= 39475 then TaxwithHeld =0.12*Salary;
   if 39476<= Salary <= 84200 then TaxWithHeld=0.22*Salary;
   if 84201 <= Salary <= 160725 then TaxWithHeld=0.24*Salary;
   if Salary >= 160726 then TaxWithHeld=0.32*Salary;
   Netpay= Salary - TaxWithHeld;
   keep Salary EmpID Salary NetPay;
   format Salary Netpay DOLLAR10.;
   title1 'Salary Statement';
run;

proc print data=SalaryStatement noobs;
run;

data AnnualBonus;
	set crew;
	Bonus= Salary * 0.1;
	HireWeekday=Weekday(HireDate);
	label HireWeekday='Day of the Week Hired'
		  LastName='Last Name';
	keep HireWeekday LastName Bonus;
run;	

proc datasets library=work;
	modify AnnualBonus;
	label HireWeekday='Day of the Week Hired'
		  LastName='Last Name';
run;
proc print data=AnnualBonus label;
	format Bonus DOLLAR10.2;
	title1 'Annual Bonus';
run;
