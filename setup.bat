@echo off
echo Setting up Virtual Environment...
python -m venv venv
echo Activating Virtual Environment and installing dependencies...
call venv\Scripts\activate.bat
pip install -r requirements.txt
echo Setup Complete! Please edit the .env file and add your API keys.
pause
