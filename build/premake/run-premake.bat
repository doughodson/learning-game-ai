set SCRIPT_DIRECTORY=%~dp0
set CURRENT_DIRECTORY=%cd%
set ARGUMENTS=%*

rmdir /S/Q ..\vs2013
rmdir /S/Q ..\..\lib\

del /S/Q ..\..\bin\*.log ..\..\bin\*.pdb ..\..\bin\*.exe ..\..\bin\*.idb

premake5-orig --os=windows --file=learning-game-ai.lua vs2013 %ARGUMENTS%
