@ECHO OFF
CALL "%~dp0\_run-ant.bat" :initialize %0
CALL "%~dp0\_run-ant.bat" :run-ant-targets renommer-projet 
