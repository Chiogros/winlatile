@echo off
:: Temporary (volatile) directory for Windows which behaves the same as tmpfs does on Linux.
:: Move this script in %userprofile%\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup

set tmp_path="%HomePath%\tmp"

if EXIST %tmp_path%. (
	rmdir /S /Q %tmp_path%
)

if NOT EXIST %tmp_path%. (
	mkdir %tmp_path%
)