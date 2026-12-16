data cars_in;
 set sashelp.cars(obs=40);
run;

proc sort data=cars_in out=work.cars;
	by Type
	descending Make
	MSRP;
run;

proc print data=work.cars;
run;
proc print data=work.cars label;
	title1 'Cars';
	by Type;
	pageby Type;
	id Type;
	var Make Model MSRP MPG_CITY MPG_HIGHWAY;
	format MSRP DOLLAR9.2;
	label Type= 'Vehicle Type'
		  Make= 'Manufacturer'
		  MPG_City='City MPG'
		  MPG_Highway='Highway MPG';
run;
