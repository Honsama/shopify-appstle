@echo off
rem Lucky bag December 2026 sends (dev PC, Mac offline). Fallback only: the Dec 17 Claude task runs "open" if the winner email is blocked; Dec 19 sends via send-list.js directly.
rem   send.cmd open      Dec 17 09:00  "Lucky bags are back (until Sunday)"
rem   send.cmd lastcall  Dec 19 09:15  "Lucky bags close Sunday night"
rem Goes to every active subscriber with marketing consent. list-state.json stops repeats per campaign.
cd /d "C:\Users\doric\Downloads\claude host\shopify-appstle"
set D=digest\lists\lucky-bag-2026-12
if "%1"=="open" set SUBJ=Lucky bags are back (until Sunday)
if "%1"=="lastcall" set SUBJ=Lucky bags close Sunday night
if not defined SUBJ exit /b 2
"C:\Program Files\nodejs\node.exe" digest\send-list.js --tag appstle_subscription_active_customer --html "%D%\%1.shopify.html" --subject "%SUBJ%" --campaign lucky-bag-%1-2026-12 %2 >> "logs\lucky-bag-%1-2026-12.log" 2>&1
