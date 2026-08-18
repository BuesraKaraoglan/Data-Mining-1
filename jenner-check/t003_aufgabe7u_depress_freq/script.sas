/* Aufgabe 7u — "Sind Frauen depressiver?" block, adapted from BuesraKaraoglan/Data-Mining-1
   for the Jenner compatibility bundle. Source: Aufgabe7u.sas (final section). This part of
   the script is fully self-contained in the original — inline DATALINES feeding two
   PROC FREQ calls with EXACT PCHI CHISQ FISHER — so no path or libname edits were needed. */

title "Sind Frauen depressiver?";


 data WORK.DEPRESS_TAB_1  ;
    input
    SEX $ DEPRESSION_NEU $  ANZAHL ;
    datalines ;
    F    JA     40
    F    NEIN  143
    M    JA     10
    M    NEIN  101
    ;


    PROC FREQ  DATA= WORK.DEPRESS_TAB_1   ORDER=DATA     ;
    TABLES  SEX * DEPRESSION_NEU  / ALL ;  WEIGHT ANZAHL  ;
    EXACT PCHI CHISQ FISHER ;

    RUN ;  QUIT ;

	PROC FREQ  DATA= WORK.DEPRESS_TAB_1   ORDER=DATA     ;
    TABLES  DEPRESSION_NEU * SEX  / ALL ;  WEIGHT ANZAHL  ;
    EXACT PCHI CHISQ FISHER ;

    RUN ;  QUIT ;
