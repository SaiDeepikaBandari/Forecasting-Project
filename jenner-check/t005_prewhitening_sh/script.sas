ods noproctitle;
ods graphics / imagemap=on;

proc sort data=STSM.FORECASTING_FINALPROJECT out=Work.preProcessedData;
	by Date;
run;

proc arima data=Work.preProcessedData plots
    (only)=(series(corr crosscorr) residual(corr normal)
		forecast(forecastonly));
	identify var=SpecificHumidity;
	estimate p=(1 2) (12) q=(1) (12) method=ML;
	identify var=log_Precipitation crosscorr=(SpecificHumidity);
	estimate p=(1 2) q=(1) input=(SpecificHumidity) method=ML;
	forecast lead=12 back=0 alpha=0.05 id=Date interval=month;
	outlier;
	run;
quit;

proc delete data=Work.preProcessedData;
run;
