data military;
 input type & $9. code $ airport $ city $ awards;
 datalines;
Air Force  AF1 Dover Dover 3
Air Force  AF2 Travis Fairfield 5
Army  AR1 Bragg Fayetteville 2
Army  AR2 Hood Killeen 4
Army  AR3 Lewis Tacoma 1
Marine  MR1 Pendleton Oceanside 6
Naval  NV1 Norfolk Norfolk 7
Naval  NV2 Pensacola Pensacola 2
;
proc print data=military;
run;

data Airforce(keep=code airport awards) 
	 Army
	 Marines(keep=code city) 
	 Naval(keep=type code airport);
	set military;
if type='Air Force' then output airforce;
else if type='Army' then output army;
else if type='Marine' then output marines;
else if type='Naval' then output naval;
run;
proc print data=airforce;
run;
proc print data=army;
run;
proc print data=marines;
run;
proc print data=naval;
run;

data m1;
set military;
AwardsRT=sum(AwardsRT,Awards);
retain;
run;
proc print data=m1;
run;
data m2;
set military;
AwardsRT+Awards;
run;
proc print data=m2;
run;

proc sort data=military out=military_sort;
	by type;
run;
data m3;
	set military_sort;
	by type;
	if first.type then TotalAwards=0;
	TotalAwards+Awards; 
	if last.type;
	keep Type TotalAwards;
run;
proc print data=m3;
run;
