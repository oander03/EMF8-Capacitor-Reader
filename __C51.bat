@echo off
::This file was created automatically by CrossIDE to compile with C51.
C:
cd "\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\"
"C:\Program Files\CrossIDE\Call51\Bin\c51.exe" --use-stdout  "C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.c"
if not exist hex2mif.exe goto done
if exist Capacitance_Measure_EFM8.ihx hex2mif Capacitance_Measure_EFM8.ihx
if exist Capacitance_Measure_EFM8.hex hex2mif Capacitance_Measure_EFM8.hex
:done
echo done
echo Crosside_Action Set_Hex_File C:\Users\pamel\OneDrive\Desktop\School\CrossIDE\07_Capacitor_Reader\Capacitance_Measure_EFM8.hex
