data pilots;
 length JobCode $ 6 Gender $ 6;
 input JobCode $ Gender $ Salary;
 datalines;
Pilot1 Female 61000
Pilot1 Male 59500
Pilot1 Male 62500
Pilot2 Female 78000
Pilot2 Male 80500
Pilot2 Female 76500
Pilot3 Male 99000
Pilot3 Female 104500
Pilot3 Male 101000
;
proc print data=pilots;
run;

proc format;
	value $jfmt Pilot1='PT1'
			    Pilot2='PT2'
			    Pilot3='PT3';
	value $gfmt Female='F'
			    Male='M';
run;

title 'List Report of Pilot Salaries';
proc report data=pilots;
	column jobcode gender salary;
	define jobcode/group 'Job Title' format=$jfmt. width=10;
	define gender/ group format=$gfmt. width=8;
	define salary/ group 'Annual Salary' format=dollar8. width=15;
run;

title2 'Summary Report of Pilot Salaries';
proc report data=pilots headline;
	column jobcode gender salary;
	define jobcode/group 'Job Title' format=$jfmt. width=10;
	define gender/ group format=$gfmt. width=8;
	define salary/analysis mean 'Mean Annual Salary' format=dollar12.2 width=21;
	break after jobcode / summarize OL UL;
	rbreak after / summarize UL;
run;
