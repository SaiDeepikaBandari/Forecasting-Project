data stsm.forecasting_finalproject;
   set stsm.forecasting_finalproject;

   /* Log transformation for Precipitation */
   log_Precipitation = log(Precipitation + 1);

run;

proc print data=stsm.forecasting_finalproject(obs=12);
   var Date Precipitation log_Precipitation;
run;
