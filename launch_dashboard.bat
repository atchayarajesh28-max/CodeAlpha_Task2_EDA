@echo off
title CodeAlpha Task 2 - E-Commerce EDA Dashboard
cd /d "D:\CodeAlpha_EDA"
echo Starting E-Commerce Sales EDA Dashboard...
echo Your browser will open automatically. Keep this window open while using the dashboard.
echo Press Ctrl+C to stop the dashboard.
echo.
".venv\Scripts\streamlit.exe" run "dashboard\app.py" --server.headless false
pause
