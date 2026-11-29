/* cap input rows for the captured run */
options obs=100;

/* sample CRF data standing in for the study's ONCOLOGY library */
Libname oncology ".";
data oncology.dm;
  length SUBJECT $9 SEX_COD $1 RACE $5 ETHNIC $22;
  input SUBJECT $ SITENUMBER BRTHDTN :datetime20. SEX_COD $ RACE $ ETHNIC $;
  format BRTHDTN datetime20.;
  datalines;
S001 101 12MAR1958:00:00:00 F White NotHispanic
S002 101 05JUL1961:00:00:00 F Asian NotHispanic
S003 102 23NOV1955:00:00:00 F White Hispanic
S004 103 30JAN1966:00:00:00 F Black NotHispanic
;
run;
data oncology.ex;
  length SUBJECT $9;
  input SUBJECT $ EXSTDTN :datetime20. EXDOSE;
  format EXSTDTN datetime20.;
  datalines;
S001 02FEB2021:08:00:00 135
S001 23FEB2021:08:00:00 135
S002 09FEB2021:09:30:00 135
S002 02MAR2021:09:30:00 135
S003 16FEB2021:10:00:00 0
S004 11FEB2021:08:15:00 135
S004 04MAR2021:08:15:00 135
S004 25MAR2021:08:15:00 135
;
run;
data oncology.ds;
  length SUBJECT $9;
  input SUBJECT $ DSSTDAT :datetime20.;
  format DSSTDAT datetime20.;
  datalines;
S001 15JUN2021:00:00:00
S002 20JUL2021:00:00:00
S003 01MAR2021:00:00:00
S004 18AUG2021:00:00:00
;
run;
data oncology.enr;
  length SUBJECT $9 ENRGRP $7;
  input SUBJECT $ CNSTDTN :datetime20. ENRGRP & $7.;
  format CNSTDTN datetime20.;
  datalines;
S001 20JAN2021:00:00:00 Group 1
S002 25JAN2021:00:00:00 Group 1
S003 02FEB2021:00:00:00 Group 1
S004 28JAN2021:00:00:00 Group 1
;
run;
data oncology.ae;
  length AEOUT $20;
  input AEOUT & $20.;
  datalines;
Recovered
Ongoing
Recovered
;
run;
data oncology.inv;
  length COUNTRY $3;
  input COUNTRY $;
  datalines;
USA
;
run;
data oncology.dov;
  length SUBJECT $9 INSTANCENAME $20;
  input SUBJECT $ INSTANCENAME & $20. VISDTN :datetime20.;
  format VISDTN datetime20.;
  datalines;
S001 Screening  18JAN2021:00:00:00
S001 Cycle 1  02FEB2021:00:00:00
S002 Screening  22JAN2021:00:00:00
S002 Cycle 1  09FEB2021:00:00:00
S003 Screening  30JAN2021:00:00:00
S004 Screening  26JAN2021:00:00:00
S004 Cycle 1  11FEB2021:00:00:00
;
run;
