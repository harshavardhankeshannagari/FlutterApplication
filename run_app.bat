@echo off
set PATH=C:\Program Files\Git\bin;C:\Program Files\Git\cmd;C:\Program Files\Git\mingw64\bin;C:\Users\harsh\flutter\bin;%PATH%
set GIT_EXEC_PATH=C:\Program Files\Git\mingw64\libexec\git-core
set GIT_SSH=C:\Program Files\Git\usr\bin\ssh.exe
set GIT_ASKPASS=C:\Program Files\Git\mingw64\libexec\git-core\git-gui--askpass
echo PATH set successfully
echo Git version:
"C:\Program Files\Git\bin\git.exe" --version
echo Flutter version:
set GIT_EXEC_PATH=C:\Program Files\Git\mingw64\libexec\git-core
flutter --version
echo Starting Flutter app...
flutter run -d windows
pause 