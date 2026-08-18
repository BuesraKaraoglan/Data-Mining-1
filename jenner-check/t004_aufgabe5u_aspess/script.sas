/* Aufgabe 5u (SPESSART beech-tree defoliation study) — adapted from
   BuesraKaraoglan/Data-Mining-1 for the Jenner compatibility bundle.
   Source: Aufgabe5u.sas. The original reads DANA.ASPESS from a LIBNAME pointing at a
   hardcoded Windows desktop path and writes ODS RTF to that same path; both are dropped.
   In their place this bundle builds a small inline ASPESS sample with the same columns
   the script's PROC LOGISTIC model references (Ng Ho Al Bs Bt Du Hu PHo, plus B1, the
   defoliation-class variable the script derives BuDef from). PLOTS=ALL / ODS graphics is
   dropped from the PROC LOGISTIC calls and two of the four models are omitted (the
   author's own in-script comments single out the final "AL BS" reduced model as the one
   that mattered — "nur AL und BS signifikant genug") — ODS graphics rendering across four
   full models pushed this bundle over the hosted API's execution time budget. The DATA
   step, PROC SORT, all three PROC BOXPLOT calls, and the two PROC LOGISTIC models kept are
   otherwise unmodified logic from the author's script, run against representative values. */

data ASPESS;
input B1 Ng Ho Al Bs Bt Du Hu PHo;
datalines;
1 12 420 65 2 3 38 4 3.8
2 18 460 80 3 2 45 3 3.6
0  6 380 40 1 4 22 5 4.1
3 25 510 95 4 1 52 2 3.4
1 10 400 55 2 3 31 4 3.9
2 20 470 85 3 2 48 3 3.5
0  8 390 45 1 4 25 5 4.0
1 14 430 70 2 3 40 4 3.7
2 22 490 90 4 2 50 2 3.5
0  5 370 35 1 5 20 6 4.2
3 27 520 100 5 1 55 1 3.3
1 11 410 60 2 3 35 4 3.8
2 19 465 82 3 2 46 3 3.6
0  7 385 42 1 4 23 5 4.1
1 15 440 72 2 3 41 4 3.7
2 23 495 92 4 2 51 2 3.4
3 29 530 105 5 1 58 1 3.2
0  9 395 48 1 4 27 5 4.0
1 13 425 68 2 3 37 4 3.8
2 21 475 87 3 2 49 3 3.5
;
run;

data ASPESS_2  ;
 set ASPESS    ;
BuDef = min(B1-1,1) ;
if BuDef >= 0 ;
run ;


proc sort data=ASPESS_2;
by BuDef;
run;

title "Boxplot" ;


proc boxplot data=ASPESS_2;
plot AL*BuDef;
/*
inset min mean max stddev /
	header = 'Overall Statistics'
	pos = tm;
insetgroup min max /
	header = 'Extremes by Day';
*/
run;


proc boxplot data=ASPESS_2;
plot HU*BuDef;
run;

proc boxplot data=ASPESS_2;
plot HO*BuDef;
run;



title "Log. Regression for Beginners - Spessart (SAS)" ;

proc logistic data= ASPESS_2 descending;
 model  BuDef = Ng Ho Al Bs Bt Du Hu PHo ;
 output out=predicted  p=p ;
run ; quit ; proc print data= predicted ; run ;

/* model  BuDef(event='1') = Ng Ho Al Bs Bt Du Hu PHo ; */


title "Erweiterungen" ;


* anscheinend sind nur AL und BS signifikant genug - nach odds wald ;

proc logistic data= ASPESS_2 descending ;
 model  BuDef = Al Bs ;
 output out=predicted  p=p ;
run ; quit ; proc print data= predicted ; run ;
