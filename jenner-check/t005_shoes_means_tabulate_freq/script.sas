data shoes;
	length Region $ 14 Product $ 15 Subsidiary $ 6;
	input Region & $14. Product & $15. Subsidiary $ Stores Sales Inventory Returns;
	datalines;
Africa          Boot             Sub1 20 153926 425951 11512
Africa          Sandal           Sub1 24 361852 80414 7828
Africa          Slipper          Sub1 25 150575 104372 2769
Africa          Sport Shoe       Sub1 4 214926 541854 4239
Africa          Women's Casual   Sub1 13 305087 156927 9603
Asia            Boot             Sub2 8 26875 277257 6887
Asia            Sandal           Sub2 9 115460 458354 2814
Asia            Slipper          Sub2 25 57712 195508 10324
Asia            Sport Shoe       Sub2 20 253222 182853 2366
Asia            Women's Casual   Sub2 1 22785 269630 3730
Canada          Boot             Sub3 6 107285 353358 5338
Canada          Sandal           Sub3 7 302708 264726 3176
Canada          Slipper          Sub3 23 123221 451838 5095
Canada          Sport Shoe       Sub3 1 209367 485061 2919
Canada          Women's Casual   Sub3 5 158313 118303 5637
Eastern Europe  Boot             Sub4 10 336203 53547 9964
Eastern Europe  Sandal           Sub4 22 391026 404310 1281
Eastern Europe  Slipper          Sub4 10 206306 370931 8076
Eastern Europe  Sport Shoe       Sub4 23 185566 243748 8084
Eastern Europe  Women's Casual   Sub4 16 389449 234675 1133
Pacific         Boot             Sub5 9 31988 425016 6823
Pacific         Sandal           Sub5 1 307868 489172 6199
Pacific         Slipper          Sub5 13 323310 59519 7619
Pacific         Sport Shoe       Sub5 2 391069 239707 10418
Pacific         Women's Casual   Sub5 7 82401 308040 7772
;

proc contents data=shoes;
run;

proc means data=shoes;
run;

proc means data=shoes mean std sum maxdec=2;
	var sales inventory returns;
	class product;
run;

proc tabulate data=shoes;
	class region product;
	var sales;
	tables product*sales*median;
	table region;
	format sales dollar10.2;
run;

proc tabulate data=shoes format=dollar10.2;
	class region product;
	var sales;
	tables product*sales*median;
	table region;
run;

proc tabulate data=shoes;
	class region product;
	var sales;
	tables product*sales*f=dollar10.2*median;
	table region;
run;

proc format;
	value Sale
			low-<100000 = 'Under 100k'
			100000-200000= '$100k - $200k'
			200000<-high= 'More than 200k';
	value Return
			low-<1000 = 'Under 1k'
			1000-5000= '$1k - $5k'
			5000<-high= 'More than 5k';
run;

proc tabulate data=shoes;
	class sales returns;
	label sales='Ql Sales'
		  Returns='Amount of Returns';
	tables Sales all,Returns all;
	format Sales Sale. Returns Return.;
run;

proc freq data=shoes;
tables region product;
run;

proc freq data=shoes;
tables region*product /nocum;
run;
