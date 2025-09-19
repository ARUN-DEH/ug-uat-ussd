function showHideBreadcrumb(elementId,imageId,stepId) {
	for (i = 0; i < document.forms[0][elementId].length; i++) {
		if (document.forms[0][elementId][i].checked) {
			break;
		}
	}
	
	var style="";
	var str= document.forms[0][elementId][i].value;
	var arr = str.split('');
	if (arr[0] == "R") {
		style = "inline";
	}
	else if (arr[0] == "O") {
		style = "none";
	}
	
	document.getElementById(imageId).style.display = style;
	document.getElementById(stepId).style.display = style;
}
