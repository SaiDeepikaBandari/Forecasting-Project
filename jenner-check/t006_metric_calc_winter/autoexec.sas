/* cap input rows for the captured run */
options obs=100;

/* METRIC_CALC_WINTER.sas reads work.outown, which the repo's own
   InverseLog.sas produces from an ARIMAX forecast (OriginalForecast,
   Original, RESIDUAL). Mock outown here with values in the same scale
   as the repo's own Precipitation series (see Rainfall_data.csv) so the
   metric calculations run on realistic forecast-residual data. */
data work.outown;
  input Date date9. Original OriginalForecast;
  RESIDUAL = Original - OriginalForecast;
  format Date date9.;
  datalines;
01JAN2005 0.02 1.10
01FEB2005 0.05 0.40
01MAR2005 0.30 0.90
01APR2005 2.10 3.50
01MAY2005 95.40 80.20
01JUN2005 402.30 350.10
01JUL2005 615.80 590.00
01AUG2005 388.90 420.50
01SEP2005 140.20 110.30
01OCT2005 45.60 60.10
01NOV2005 5.30 4.80
01DEC2005 0.10 0.60
;
run;
