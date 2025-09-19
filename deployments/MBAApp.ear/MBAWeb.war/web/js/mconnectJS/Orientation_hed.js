var prefetchedContent="";

setTimeout ( "updateOrientation()", 0 );
var paramUrl = "";
var height = screen.availHeight;
var width = screen.availWidth;
function updateOrientation(){
	if(screen.availHeight != height)
	{
		height = screen.availHeight;
		width = screen.availWidth;

			paramUrl = top.location.href;
			if(paramUrl.indexOf("?")==-1)
			{
				paramUrl += "?orient=yes";  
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

		    document.location.href = paramUrl;
		
	}
	setTimeout ( "updateOrientation()", 10000 );
}
function checkOrientation()
{
	var actualwidth=screen.width;
	var actualheight=screen.height;
if(parseInt(actualwidth)>parseInt(actualheight))
	{
	var devcapWidth=document.getElementById('screenWidth').value;
	var screenHeight=document.getElementById('screenHeight').value;
	if(parseInt(devcapWidth)<parseInt(screenHeight))
		{
			paramUrl = top.location.href;
					if(paramUrl.indexOf("?")==-1)
					{
						paramUrl += "?orient=landscape";  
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
					document.location.href = paramUrl;
		}

	}

}
