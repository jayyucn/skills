# Human-in-the-loop reproduction loop (PowerShell 7).
# Copy this file, edit the steps below, and run it: pwsh -File hitl-loop.ps1
# The agent runs the script; the user follows the prompts in their terminal.
#
# Two helpers:
#   Step "instruction"        -> show instruction, wait for Enter
#   Capture KEY "question"    -> show question, read the answer into $script:answers
#
# At the end every captured value is printed as KEY=VALUE, for the agent to parse.

$ErrorActionPreference = 'Stop'
$script:answers = [ordered]@{}

function Step {
  param([string]$Instruction)
  Write-Host ''
  Write-Host ">>> $Instruction" -ForegroundColor Cyan
  Read-Host '    [Enter when done]' | Out-Null
}

function Capture {
  param([string]$Key, [string]$Question)
  Write-Host ''
  Write-Host ">>> $Question" -ForegroundColor Cyan
  $script:answers[$Key] = Read-Host '    >'
}

# --- edit below ---------------------------------------------------------

Step 'Open the app at http://localhost:3000 and sign in.'

Capture 'ERRORED' "Click the 'Export' button. Did it throw an error? (y/n)"

Capture 'ERROR_MSG' "Paste the error message (or 'none'):"

# --- edit above ---------------------------------------------------------

Write-Host ''
Write-Host '--- Captured ---'
foreach ($key in $script:answers.Keys) {
  Write-Host ('{0}={1}' -f $key, $script:answers[$key])
}
