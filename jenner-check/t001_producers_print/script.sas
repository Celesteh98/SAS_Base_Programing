data producers;
 input last $ first $ yrs employer $ dob;
 datalines;
Lin Cara 7 ABC 9437
Moore Henry 15 CBS 6283
Shah Chris 12 CBS 7423
Melendez Tyler 9 NBC 5845
Hart Erika 11 ABC 7973
Maddox Sam 5 ABC 9085
Doyle Cora 31 CBS -3086
Weber Laura 10 NBC 7309
Soto Eddie 2 NBC 10510
Obrien Lucas 18 CBS 6071
;
proc print;
run;

proc print data=producers noobs label;
 options date pageno=7;
 title1 'Network Producers';
 var employer last dob yrs;
 label employer='Network'
 	   last='Last Name'
 	   dob='Birthdate'
 	   yrs='Years of Experience';
 where yrs >= 10;
 format dob mmddyy10.;
 sum yrs;
run;
