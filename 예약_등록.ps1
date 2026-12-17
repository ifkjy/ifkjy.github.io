# 평일 08:50~15:50 10분마다 + 16:10에 한 번 더(장 마감 확정값), 홈페이지 자료를 새로 만들어 GitHub에 올리는 예약 등록
$py = (Get-Command python).Source; $script = Join-Path $PSScriptRoot "make_site_data.py"
$action = New-ScheduledTaskAction -Execute $py -Argument "`"$script`" --push --log" -WorkingDirectory $PSScriptRoot
$days = "Monday","Tuesday","Wednesday","Thursday","Friday"
$t1 = New-ScheduledTaskTrigger -Weekly -DaysOfWeek $days -At "08:50"
$t1.Repetition = (New-ScheduledTaskTrigger -Once -At "08:50" -RepetitionInterval (New-TimeSpan -Minutes 10) -RepetitionDuration (New-TimeSpan -Hours 7 -Minutes 1)).Repetition
$t2 = New-ScheduledTaskTrigger -Weekly -DaysOfWeek $days -At "16:10"
$set = New-ScheduledTaskSettingsSet -StartWhenAvailable -MultipleInstances IgnoreNew -ExecutionTimeLimit (New-TimeSpan -Minutes 8) -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries
Register-ScheduledTask -TaskName "LeaderStock Site Update" -Action $action -Trigger $t1,$t2 -Settings $set -Description "ifkjy.github.io 자료 갱신 (make_site_data.py --push)" -Force | Out-Null
Get-ScheduledTask -TaskName "LeaderStock Site Update" | Get-ScheduledTaskInfo | Select-Object TaskName, NextRunTime
