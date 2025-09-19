window.onload = function initialLoad(){

	updateOrientation();
}

var degree=window.orientation;
var page=document.getElementById("PageName");
function updateOrientation(){

if(window.orientation!=degree)
	{
	
		degree=window.orientation;

					document.getElementById("parentDiv").style.height=document.all["main"].offsetHeight + "px";
					document.getElementById("parentDiv").style.display = 'inline';
					document.getElementById("waitIndicatorDiv").style.display = 'block';
					
					paramUrl = top.location.href;
						if(paramUrl.indexOf("?")==-1)
						{
							if(paramUrl.indexOf("#")!=-1)
							{
								paramUrl=paramUrl.substring(0,paramUrl.indexOf("#"))+ "?orient=yes&page="+page;
							}
							else
							{
							paramUrl += "?orient=yes"; 
							}  
						}
						else
						{
							if(paramUrl.indexOf("#")!=-1)
							{
								paramUrl=paramUrl.substring(0,paramUrl.indexOf("#"))+ "?orient=yes&page="+page;
							}

							if(paramUrl.indexOf("orient")==-1)
							{
							  var tokens = paramUrl.split("&");
							if(tokens[0].indexOf("page=")!=-1)
							{
							  paramUrl = tokens[0] + "&orient=yes"; 
							}
							else
							{
								var newUrl =tokens[0].substring(0,tokens[0].indexOf("?"))+"?orient=yes";
								paramUrl=newUrl;
							}
	 
							}
							else
							{
							  var tokens = paramUrl.split("&");
							if(tokens[0].indexOf("page=")!=-1)
							{
							  paramUrl = tokens[0] + "&orient=yes"; 
							}
							else
							{
								var newUrl =tokens[0].substring(0,tokens[0].indexOf("?"))+"?orient=yes";
								paramUrl=newUrl;
							}
							}
						}
					  var UpdateURL = new CallBackObject();
					  UpdateURL.DoCallBack(paramUrl);
					  UpdateURL.OnComplete = fnGetOrientResult;	

}

}
function fnGetOrientResult(content)
{

	   var str="<div id=\"orient\">";
	// var pgc = (content.indexOf("<div id=\"orient\">"));
	var pgc = (content.indexOf(str));
	// alert("len= " + str.length);
	  var pgcontent = (content.substring(parseInt(pgc)+str.length,content.indexOf("</body>")-12));  
	  
	  document.getElementById('orient').innerHTML = pgcontent;

	  document.getElementById("waitIndicatorDiv").style.display = 'none';
	document.getElementById("parentDiv").style.display = 'none';
}



function checkOrientation()
{

var orientation=window.orientation;

switch(orientation)
	{
	case 90:
	var devcapWidth=document.getElementById('screenWidth').value;
	var devcapHeight=document.getElementById('screenHeight').value;

	if(parseInt(devcapWidth)<parseInt(devcapHeight))
		{
			paramUrl = top.location.href;
					if(paramUrl.indexOf("?")==-1)
						{
							if(paramUrl.indexOf("#")!=-1)
							{
								paramUrl=paramUrl.substring(0,paramUrl.indexOf("#"))+ "?orient=landscape";
							}
							else
							{
							paramUrl += "?orient=landscape"; 
							}  
						}
						else
						{
							if(paramUrl.indexOf("#")!=-1)
							{
								paramUrl=paramUrl.substring(0,paramUrl.indexOf("#"))+ "?orient=landscape";
							}

							if(paramUrl.indexOf("orient")==-1)
							{
								var tokens = paramUrl.split("&");
								if(tokens[0].indexOf("page=")!=-1)
								{
								  paramUrl = tokens[0] + "&orient=landscape"; 
								}
								else
								{
									var newUrl =tokens[0].substring(0,tokens[0].indexOf("?"))+"?orient=landscape";
									paramUrl=newUrl;
								}
							  
							}
							else
							{
								var tokens = paramUrl.split("&");
								if(tokens[0].indexOf("page=")!=-1)
								{
								  paramUrl = tokens[0] + "&orient=landscape"; 
								}
								else
								{
									var newUrl =tokens[0].substring(0,tokens[0].indexOf("?"))+"?orient=landscape";
									paramUrl=newUrl;
								}
							}
						}
					var UpdateURL = new CallBackObject();
					UpdateURL.DoCallBack(paramUrl);
					UpdateURL.OnComplete = fnGetOrientResult;
		}

	break;

	case -90:
	var devcapWidth=document.getElementById('screenWidth').value;
	var devcapHeight=document.getElementById('screenHeight').value;
	if(parseInt(devcapWidth)<parseInt(devcapHeight))
		{
			paramUrl = top.location.href;
					if(paramUrl.indexOf("?")==-1)
						{
							if(paramUrl.indexOf("#")!=-1)
							{
								paramUrl=paramUrl.substring(0,paramUrl.indexOf("#"))+ "?orient=landscape";
							}
							else
							{
							paramUrl += "?orient=landscape"; 
							}  
						}
						else
						{
							if(paramUrl.indexOf("#")!=-1)
							{
								paramUrl=paramUrl.substring(0,paramUrl.indexOf("#"))+ "?orient=landscape";
							}

							if(paramUrl.indexOf("orient")==-1)
							{
								var tokens = paramUrl.split("&");
								if(tokens[0].indexOf("page=")!=-1)
								{
								  paramUrl = tokens[0] + "&orient=landscape"; 
								}
								else
								{
									var newUrl =tokens[0].substring(0,tokens[0].indexOf("?"))+"?orient=landscape";
									paramUrl=newUrl;
								}
							}
							else
							{
								var tokens = paramUrl.split("&");
								if(tokens[0].indexOf("page=")!=-1)
								{
								  paramUrl = tokens[0] + "&orient=landscape"; 
								}
								else
								{
									var newUrl =tokens[0].substring(0,tokens[0].indexOf("?"))+"?orient=landscape";
									paramUrl=newUrl;
								}
							}
						}
					var UpdateURL = new CallBackObject();
					UpdateURL.DoCallBack(paramUrl);
					UpdateURL.OnComplete = fnGetOrientResult;
		}
	break;
	}

}
