data insure2;
 length Policy $ 6 Name $ 16 Company $ 10;
 input Policy $ Name & $16. Company $ BalanceDue;
 datalines;
1001 Alvarez, Marta  ACME 125.50
1002 Baker, Tom  HOMELIFE 0
1003 Chen, Li  COVINGTON 310.00
1004 Dube, Ana  ESSENTIAL 48.25
1005 Evans, Roy  RELIABLE 0
1006 Fox, Jane  ZENITH 77.10
1007 Gupta, Raj  ACME 15.00
;
proc print data=insure2;
run;
proc format;
 Value $Company 	'ACME' = 'Mutual'
					'HOMELIFE'='Mutual'
					'COVINGTON'= 'Stock'
					'ESSENTIAL'= 'Stock'
					'RELIABLE'= 'Stock'
					OTHER= 'Other';
run;

proc print data= insure2 LABEL;
 Title1 Color=blue HEIGHT=5 'Employee Insurance Information';
 Title2 Color=red Height=2 'Confidential';
 Footnote1 JUSTIFY=right 'Prepared on 6/25/2020';
 VAR Policy Name Company BalanceDue;
 LABEL Name= 'Employee Name'
 	   Company= 'Type of Insurance Company'
 	   BalanceDue= 'Remainding Balance';
 Format Company $Company.;
 Where BalanceDue>0;
run;
