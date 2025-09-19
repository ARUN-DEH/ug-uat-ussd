function collectSystemInfo()
{
 	var deviceID = 	   "8956";
	var machineFingerPrint = "ASDF";
	var deviceType = "1234";
	var browserType = "4512";
	
	loadSystemInfo(deviceID,machineFingerPrint, deviceType, browserType );
}

function loadSystemInfo(deviceID,machineFingerPrint, deviceType, browserType )
{
	document.getElementById("deviceID").value=deviceID;
	document.getElementById("machineFingerPrint").value=machineFingerPrint;
	document.getElementById("deviceType").value=deviceType;
	document.getElementById("browserType").value=browserType;
	
 }