@echo off
rem PumpStation runner test: one-time setup (the launcher runs it once, before the first Play).
rem Writes the DOSBox settings next to this script, a marker, and overwrites game-dir.txt
rem on purpose: the launcher must write the game folder back into game-dir.txt after setup.
setlocal
set "HERE=%~dp0"
> "%HERE%dosbox-ps.conf" (
  echo [sdl]
  echo fullscreen = false
  echo [dosbox]
  echo startup_verbosity = quiet
)
> "%HERE%setup-done.txt" echo setup ran %DATE% %TIME% as %USERNAME%
> "%HERE%game-dir.txt" echo SETUP-OVERWROTE-THIS
exit /b 0
