$computerName = (Get-CimInstance Win32_ComputerSystem).Name
$cpu = (Get-CimInstance Win32_Processor).Name
$cores = (Get-CimInstance Win32_Processor).NumberOfCores
$ram = (Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory
$ramGB = [math]::Round($ram / 1GB, 2)

$disk = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'"
$freePercent = [math]::Round(($disk.FreeSpace / $disk.Size) * 100, 2)
$freeSpaceGB = [math]::Round($disk.FreeSpace / 1GB, 2)
$totalSpaceGB = [math]::Round($disk.Size / 1GB,2 )

if ($freePercent -lt 10) {
	$diskStatus ="CRITICAL"
}
elseif ($freePercent -lt 20) {
	$diskStatus = "WARNING"
}
else {
	$diskStatus = "OK"
}

Write-Host "================================="
Write-Host "      SYSTEM HEALTH REPORT"
Write-Host "================================="

Write-Host "Computer : $computerName"
Write-Host "CPU      : $cpu"
Write-Host "Cores    : $cores"	 
Write-Host "RAM      : $ramGB GB"
Write-Host "Disk C:  : $freePercent% free"
Write-Host "Free-Space : $freeSpaceGB GB/ $totalSpaceGB GB"
Write-Host "Status   : $diskStatus"

Write-Host "================================="

$report = [PSCustomObject]@{
	ComputerName	= $computerName
	CPU	= $cpu
	Cores	= $cores
	RAM_GB	= $ramGB
	Disk	= "C:"
	FreeSpace_GB	= $freeSpaceGB
	TotalSpace_GB	= $totalSpaceGB
	Free_Percent = [math]::Round(($disk.FreeSpace / $disk.Size) * 100, 2)
	Status	= $diskStatus
}


$report | Export-Csv -Path ".\system_health_report.csv" -NoTypeInformation