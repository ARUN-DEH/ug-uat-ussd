@echo "Copy Files Ant Script - START"
For /F "tokens=1* delims==" %%A IN (customization.properties) DO (
	IF "%%A"=="JAVA_HOME" set JAVA_HOME=%%B
	IF "%%A"=="ANT_HOME" set ANT_HOME=%%B
	)

set path=%JAVA_HOME%\bin;%ANT_HOME%\bin;

@call ant.bat -f CopyFilesAntCommand.xml
@echo "Copy Files Ant Script - END"