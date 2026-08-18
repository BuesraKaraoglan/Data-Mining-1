/* Aufgabe 7v (Margarine) — adapted from BuesraKaraoglan/Data-Mining-1 for the Jenner
   compatibility bundle. Source: Aufgabe7v.sas. Original defines LIBNAME EMD to a hardcoded
   Windows desktop path and writes ODS RTF there; both are dropped (the dataset is built
   entirely from inline DATALINES, so no external library is actually read). The two
   PROC LOGISTIC calls drop PLOTS=ALL (ODS graphics rendering pushed this bundle over the
   API's execution time budget), and the legacy PROC GPLOT scatter + PROC TEMPLATE/SGRENDER
   canonical-plot block are left out for the same reason. What remains — DATALINES,
   PROC LOGISTIC (full + reduced model), PROC MEANS, PROC PRINCOMP, PROC CANDISC and
   PROC DISCRIM with CROSSVALIDATE — is unmodified logic from the author's script. */

data MARGARINE_1  ;
input NR  MARKE $ STREICH_F  HALTBAR_K ;
datalines ;
 1  A  2  3
 2  A  3  4
 3  A  6  5
 4  A  4  4
 5  A  3  2
 6  A  4  7
 7  A  3  5
 8  A  2  4
 9  A  5  6
10  A  3  6
11  A  3  3
12  A  4  5
13  B  5  4
14  B  4  3
15  B  7  5
16  B  3  3
17  B  4  4
18  B  5  2
19  B  4  2
20  B  5  5
21  B  6  7
22  B  5  3
23  B  6  4
24  B  6  6
;
run ;



title "Logistische Regression: Volles Modell";

proc logistic data=MARGARINE_1 descending;
model MARKE = STREICH_F  HALTBAR_K ;
	output out=predicted p=p;
run; quit; proc print data=predicted; run;




title "Logistische Regression: Reduziertes Modell";

proc logistic data=MARGARINE_1 descending;
model MARKE = STREICH_F;
	output out=predicted p=p;
run; quit; proc print data=predicted; run;



title 'MARGARINE Daten' ;
proc means data= MARGARINE_1 ;
 var STREICH_F  HALTBAR_K ;
  by MARKE ;
run ;


title 'Hauptkomponenten Analyse der MARGARINE Daten: PCA' ;
proc princomp data= MARGARINE_1 out=Out_Prin_MARGA ;
   var STREICH_F  HALTBAR_K ;
    id MARKE ;
run ;


title 'Diskriminanz  Analyse der MARGARINE Daten: Can' ;
proc candisc data= MARGARINE_1 out=Out_Can_MARGA distance anova all ;
   class MARKE ;
   var STREICH_F  HALTBAR_K ;
run ;


title 'Diskriminanz  Analyse der MARGARINE Daten: Discrim' ;
proc discrim data=  MARGARINE_1 outstat=MARGA_Stat out= Out_Disc_MARGA
             method=normal pool=yes
             list crossvalidate    ;
   class MARKE ;
   priors prop ;
   *id xvalues ;
   var STREICH_F  HALTBAR_K ;
   title2 'Lineare Diskriminanz Funktion (Fisher)' ;
run ;

title ; title2 ;
