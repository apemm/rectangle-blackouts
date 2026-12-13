#requires -Version 7.3
# A local queue for problem 001. No scheduler or startup settings are changed.
param(
    [ValidateSet('Start','Status','Stop','Worker')]
    [string]$Action = 'Status',
    [ValidateSet('exact0','exact1','walk')]
    [string]$Worker = 'walk'
)
$ErrorActionPreference = 'Stop'
$run = Join-Path $PSScriptRoot 'runs'
[void][IO.Directory]::CreateDirectory($run)
$signal = Join-Path $run 'stop.log'
$names = 'exact0','exact1','walk'

function Test-BoardWorker([string]$name) {
    $file = Join-Path $run "$name.lock.log"
    try {
        $probe = [IO.File]::Open($file,'OpenOrCreate','ReadWrite','Read')
        $probe.Dispose()
        return $false
    } catch [IO.IOException] {
        return $true
    }
}

if ($Action -eq 'Stop') {
    [IO.File]::WriteAllText($signal,[DateTime]::UtcNow.ToString('o'))
    Write-Output 'Stop requested. Any interrupted exact chunk will be retried on Start.'
    return
}
if ($Action -eq 'Status') {
    foreach ($name in $names) {
        $logPath = Join-Path $run "$name.log"
        $isRunning = Test-BoardWorker $name
        Write-Output "$name running=$isRunning"
        if (Test-Path -LiteralPath $logPath) {
            Get-Content -LiteralPath $logPath -Tail 2
        }
    }
    $best = Join-Path $run 'best.log'
    if (Test-Path -LiteralPath $best) {
        Get-Content -LiteralPath $best | Group-Object {($_ -split ' ')[1]} |
            ForEach-Object { $_.Group[-1] }
    }
    return
}
if ($Action -eq 'Start') {
    if (Test-Path -LiteralPath $signal) {
        foreach ($name in $names) {
            if (Test-BoardWorker $name) { throw "Waiting for $name to stop. Retry Start in a moment." }
        }
        Remove-Item -LiteralPath $signal
    }
    foreach ($name in $names) {
        if (Test-BoardWorker $name) { Write-Output "$name already running"; continue }
        $arguments = @('-NoLogo','-NoProfile','-NonInteractive','-File',
                       ('"'+$PSCommandPath+'"'),'-Action','Worker','-Worker',$name)
        $process = Start-Process -FilePath (Join-Path $PSHOME 'pwsh.exe') -ArgumentList $arguments -WorkingDirectory $PSScriptRoot -WindowStyle Hidden -PassThru
        Write-Output "$name started pid=$($process.Id)"
    }
    return
}

$lock = [IO.File]::Open((Join-Path $run "$Worker.lock.log"),'OpenOrCreate','ReadWrite','Read')
$logPath = Join-Path $run "$Worker.log"
function Write-BoardEntry([string]$message, [string]$dest = $logPath) {
    [IO.File]::AppendAllText($dest,[DateTime]::UtcNow.ToString('o')+' '+$message+[Environment]::NewLine)
}
try {
    [Diagnostics.Process]::GetCurrentProcess().PriorityClass = 'Idle'
    Write-BoardEntry "start pid=$PID version=1"
    if ($Worker -ne 'walk') {
        $source = Join-Path $PSScriptRoot 'nine_twenty.cs'
        $id = (Get-FileHash -LiteralPath $source -Algorithm SHA256).Hash
        Add-Type -Path $source -CompilerOptions '/optimize'
        $solver = [NineTwenty]::new($signal)
        $part = [int]$Worker.Substring(5)
        $done = @{}
        foreach ($line in [IO.File]::ReadLines($logPath)) {
            if ($line -match " done $id (\d+/\d+/\d+) solutions=\d+ visits=\d+ boards=[A-F0-9,]* end$") {
                $done[$Matches[1]] = $true
            }
        }
        # Every eligible first mask gets the whole range [a+1,512).
        # Alternate chunks between workers. Skip first masks rejected by symmetry.
        $pending = [Collections.Generic.List[string]]::new()
        for ($a=3; $a -lt 512; $a++) {
            $rev = 0
            for ($j=0; $j -lt 9; $j++) { $rev=2*$rev+(($a -shr $j) -band 1) }
            if ($a -gt $rev -or ($a -band ($a-1)) -eq 0) { continue }
            for ($lo=$a+1; $lo -lt 512; $lo+=16) {
                if ((($a+[int](($lo-$a-1)/16)) -band 1) -ne $part) { continue }
                $hi=[Math]::Min(512,$lo+16)
                $key="$a/$lo/$hi"
                if (!$done.ContainsKey($key)) { $pending.Add($key) }
            }
        }
        Write-BoardEntry "queue source=$id done=$($done.Count) remaining=$($pending.Count)"
        foreach ($key in $pending) {
            if ([IO.File]::Exists($signal)) { throw [OperationCanceledException]::new() }
            $a,$lo,$hi = $key.Split('/')
            Write-BoardEntry "begin $key"
            $res=$solver.RunChunk([int]$a,[int]$lo,[int]$hi)
            Write-BoardEntry "done $id $key $res end"
        }
        Write-BoardEntry "complete source=$id"
        # The completed square split is checked on replay before advancing.
        # Exact worker 0 takes the two width-eleven tests after the 22-point test.
        # Exact worker 1 covers the 21-point nine-row test.
        $source=Join-Path $PSScriptRoot 'boundary_search.cs'
        $id=(Get-FileHash -LiteralPath $source -Algorithm SHA256).Hash
        Add-Type -Path $source -CompilerOptions '/optimize'
        $tasks=if ($part -eq 0) { '8x10-20-2-3','9x10-22-3-0','8x11-22-3-2','9x11-24-3-0' } else { '9x10-21-2-0' }
        foreach ($task in $tasks) {
            $height,$width,$target,$colLow,$rowLow=($task -split '[-x]') | ForEach-Object { [int]$_ }
            $solver=[BoundarySearch]::new($height,$width,$target,$colLow,$rowLow,$signal)
            $done=@{}
            foreach ($line in [IO.File]::ReadLines($logPath)) {
                if ($line -match " covered $task $id (\d+/\d+/\d+) solutions=\d+ visits=\d+ boards=[A-F0-9,]* end$") {
                    $done[$Matches[1]] = $true
                }
            }
            Write-BoardEntry "board $task source=$id resumed=$($done.Count)"
            $limit=1 -shl $height
            $step=if ($height -eq 8) { 8 } else { 4 }
            for ($a=0; $a -lt $limit; $a++) {
                $rev=0
                for ($j=0; $j -lt $height; $j++) { $rev=2*$rev+(($a -shr $j) -band 1) }
                if ($a -gt $rev -or [Numerics.BitOperations]::PopCount([uint32]$a) -lt $colLow) { continue }
                for ($lo=$a+1; $lo -lt $limit; $lo+=$step) {
                    $hi=[Math]::Min($limit,$lo+$step)
                    $key="$a/$lo/$hi"
                    if ($done.ContainsKey($key)) { continue }
                    if ([IO.File]::Exists($signal)) { throw [OperationCanceledException]::new() }
                    Write-BoardEntry "begin $task $key"
                    $res=$solver.RunChunk($a,$lo,$hi)
                    Write-BoardEntry "covered $task $id $key $res end"
                }
            }
            Write-BoardEntry "complete board=$task source=$id"
        }
    } else {
        Add-Type -Path (Join-Path $PSScriptRoot 'board_walk.cs') -CompilerOptions '/optimize'
        $best = Join-Path $run 'best.log'
        $scores=@{}
        $masks=@{}
        if (Test-Path -LiteralPath $best) {
            foreach ($line in [IO.File]::ReadLines($best)) {
                if ($line -match ' (\d+x\d+) size=(\d+) mask=([A-F0-9]+) .* end$') {
                    $scores[$Matches[1]]=[int]$Matches[2]
                    $masks[$Matches[1]]=$Matches[3]
                }
            }
        }
        $queue='9x9','10x10','11x11','8x10','8x11','9x10','8x12','9x11','8x13','10x11','8x14','9x12','8x15','8x16'
        while (![IO.File]::Exists($signal)) {
            foreach ($grid in $queue) {
                if ([IO.File]::Exists($signal)) { throw [OperationCanceledException]::new() }
                $h,$m=$grid.Split('x')
                $seed=Get-Random -Minimum 0 -Maximum 2147483647
                $solver=[BoardWalk]::new([int]$h,[int]$m,$seed)
                $initial=if ($masks.ContainsKey($grid)) { $masks[$grid] } else { '0' }
                $res=$solver.Walk(20,$initial,$signal)
                if ($res -notmatch '^size=(\d+) mask=([A-F0-9]+) ') { throw 'Missing result' }
                $k=[int]$Matches[1]
                $masks[$grid]=$Matches[2]
                if ($k -gt $scores[$grid]) {
                    $scores[$grid]=$k
                    Write-BoardEntry "$grid $res seed=$seed end" $best
                }
                if ((Get-Item -LiteralPath $logPath).Length -gt 4MB) {
                    [IO.File]::Copy($logPath,(Join-Path $run 'walk.previous.log'),$true)
                    [IO.File]::WriteAllText($logPath,'')
                }
                Write-BoardEntry "$grid $res seed=$seed"
                $solver=$null
            }
        }
    }
} catch {
    if ([IO.File]::Exists($signal) -and $_.Exception.GetBaseException() -is [OperationCanceledException]) {
        Write-BoardEntry 'stop'
    } else {
        Write-BoardEntry ("error "+$_.Exception.Message)
        throw
    }
} finally {
    $lock.Dispose()
}
