/* cap input rows for the captured run */
options obs=100;

/* InverseLog.sas reads work.out_arimax_forecast, produced by the repo's own
   ARIMAX Modeling Program 2.sas (see t004) as FORECAST + log_precipitation
   on the log scale. Mocked here with 12 months of log-scale forecast values
   in the same range the repo's own log-transformed Precipitation takes
   (see Log_Transformation.sas / t001), so the inverse-transform runs on
   realistic data without re-running the full ARIMAX model. */
data work.OUT_ARIMAX_FORECAST;
  input Date date9. FORECAST log_precipitation;
  format Date date9.;
  datalines;
01JAN2005 0.10 0.02
01FEB2005 0.05 0.05
01MAR2005 0.85 0.26
01APR2005 1.35 1.13
01MAY2005 4.48 4.56
01JUN2005 5.87 6.00
01JUL2005 6.38 6.42
01AUG2005 6.05 5.96
01SEP2005 4.90 4.95
01OCT2005 4.11 3.84
01NOV2005 1.76 1.84
01DEC2005 0.47 0.10
;
run;
