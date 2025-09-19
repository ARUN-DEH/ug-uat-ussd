@echo on
rem *** set the Final Jar path where the final Jar and Cod will reside ***
set DATA_PATH=D:\FMB_1024_WS_Latest_11Feb\1024_Latest_Code\WorkingDirectory
set JARPATH=%1
set DEVICE_CATEGORY=%2
set BASEPATH=%3
set LICENSE=%4
echo %JARPATH%
echo %DEVICE_CATEGORY%
echo  %BASEPATH%
copy %BASEPATH% %JARPATH%
cd %JARPATH%
ren Retail_mBankingGPRS.jad MBanking_BB_%DEVICE_CATEGORY%.jad
ren Retail_mBankingGPRS.cod  MBanking_BB_%DEVICE_CATEGORY%.cod
rem echo License: %LICENSE%>> %JARPATH%\MBanking_BB_%DEVICE_CATEGORY%.jad
set classpath=%DATA_PATH%\data\BBBatch\lib\unzip.jar
java -Xmx512m com.infosys.zip.Unzip MBanking_BB_%DEVICE_CATEGORY%.cod
move MBanking_BB_%DEVICE_CATEGORY%\*.* .
exit