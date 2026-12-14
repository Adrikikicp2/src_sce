@echo off
setlocal

set SRCDIR=%~dp0

cd sdktools\python\animEngine

perl %SRCDIR%\vpc_scripts\swig_auto_dme.pl -f -v swig_python2.5_win64 animEngine
perl %SRCDIR%\vpc_scripts\swig_python.pl %SRCDIR% 2.5 animEngine swig_python2.5_win64 swig_python2.5_win64

cd ..\swig_datamodel_lib
perl %SRCDIR%\vpc_scripts\swig_auto_dme.pl -f -v swig_python2.5_win64 datamodel
perl %SRCDIR%\vpc_scripts\swig_python.pl %SRCDIR% 2.5 datamodel swig_python2.5_win64 swig_python2.5_win64

cd ..\swig_dmxedit_lib
perl %SRCDIR%\vpc_scripts\swig_auto_dme.pl -f -v swig_python2.5_win64 dmxedit
perl %SRCDIR%\vpc_scripts\swig_python.pl %SRCDIR% 2.5 dmxedit swig_python2.5_win64 swig_python2.5_win64

cd ..\swig_dmeutils_lib
perl %SRCDIR%\vpc_scripts\swig_auto_dme.pl -f -v swig_python2.5_win64 dmeutils
perl %SRCDIR%\vpc_scripts\swig_python.pl %SRCDIR% 2.5 dmeutils swig_python2.5_win64 swig_python2.5_win64

cd ..\swig_materialobjects_lib
perl %SRCDIR%\vpc_scripts\swig_auto_dme.pl -f -v swig_python2.5_win64 materialobjects
perl %SRCDIR%\vpc_scripts\swig_python.pl %SRCDIR% 2.5 materialobjects swig_python2.5_win64 swig_python2.5_win64

cd ..\swig_mdlobjects_lib
perl %SRCDIR%\vpc_scripts\swig_auto_dme.pl -f -v swig_python2.5_win64 mdlobjects
perl %SRCDIR%\vpc_scripts\swig_python.pl %SRCDIR% 2.5 mdlobjects swig_python2.5_win64 swig_python2.5_win64
copy %SRCDIR%\public\movieobjects\dmemdl.h swig_python2.5\dmemdl.h
copy %SRCDIR%\public\movieobjects\dmemdlmakefile.h swig_python2.5\dmemdlmakefile.h

cd ..\swig_movieobjects_lib
perl %SRCDIR%\vpc_scripts\swig_auto_dme.pl -f -v swig_python2.5_win64 movieobjects
perl %SRCDIR%\vpc_scripts\swig_python.pl %SRCDIR% 2.5 movieobjects swig_python2.5_win64 swig_python2.5_win64


endlocal
pause