Set WshShell = CreateObject("WScript.Shell")
' Aynı klasördeki arka_plan.bat dosyasını penceresiz (0 parametresi ile) çalıştırır
WshShell.Run """" & CreateObject("Scripting.FileSystemObject").GetParentFolderName(Wscript.ScriptPosition) & "\arka_plan.bat""", 0, False
