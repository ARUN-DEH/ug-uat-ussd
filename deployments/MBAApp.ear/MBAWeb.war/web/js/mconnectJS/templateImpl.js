function loadContent(page,method,container)
{
	if(container== '')
		container='column2';
	var params=[];
	
	var mconnectUrl=document.getElementById('mConnectUrl').value;
	if(page=='')
	{
		var activeItem=document.getElementById('activeItem').value;
		document.getElementById(activeItem).className="activelink";
		
		page= document.getElementById('firstPage').value ;
		page=page + "&isHeaderFooterNeeded=NO&loadOnTargetArea=YES";
		method='GET';
		xmlhttpPost(page,container,method,params);
	}
	else if(page == 'POST')
	{
		method='POST';
		page=mconnectUrl;
		if(document.getElementById('formAction').value==mconnectUrl)
		{
			params.push("page=" + escape(document.getElementById('page').value));
		}
		else
		{
			params.push("page=" + escape(document.getElementById('formAction').value));
		}
		params.push("isHeaderFooterNeeded=NO");
		params.push("loadOnTargetArea=YES");
		xmlhttpPost(page,container,method,params);
	}
	else if(page=='POSTWithJSV')
	{
		var valid=fnBlankVal();
		page=mconnectUrl;
		if(valid!=false)
		{
			method='POST';
			if(document.getElementById('formAction').value==mconnectUrl)
			{
				params.push("page=" + escape(document.getElementById('page').value));
			}
			else
			{
				params.push("page=" + escape(document.getElementById('formAction').value));
			}
			params.push("isHeaderFooterNeeded=NO");
			params.push("loadOnTargetArea=YES");
			xmlhttpPost(page,container,method,params);
		}
	}
	else
	{
		page=page + "&isHeaderFooterNeeded=NO&loadOnTargetArea=YES";
		method='GET';
		xmlhttpPost(page,container,method,params);
	}
	//alert(page + "-" + method + "-" + container);
	
}


function xmlhttpPost(strURL,container,method,params) {

    var xmlHttpReq = false;
    // Mozilla/Safari
    if (window.XMLHttpRequest) {
        xmlHttpReq = new XMLHttpRequest();
        if (xmlHttpReq.overrideMimeType) {
            xmlHttpReq.overrideMimeType('text/xml');
            // See note below about this line
        }
    // IE
    } else if (window.ActiveXObject) { // IE
        try {
            xmlHttpReq = new ActiveXObject("Msxml2.XMLHTTP");
    } catch (e) {
        try {
            xmlHttpReq = new ActiveXObject("Microsoft.XMLHTTP");
        } catch (e) {}
        }
    }
    if (!xmlHttpReq) {
        alert('ERROR AJAX:( Cannot create an XMLHTTP instance');
        return false;
    }   
	if(method=='GET')
	{
	    xmlHttpReq.open('GET', strURL, true);
		xmlHttpReq.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');  
        xmlHttpReq.onreadystatechange = function() { 
        callBackFunction(xmlHttpReq,container); 
		};
		xmlHttpReq.send("");
	}
	else
	{
		$(':input' , '#main #orient #form').each(function() {
			if(this.type == 'checkbox' || this.type == 'radio')
			{
				if(this.name)
				{
					if($(this).is(':checked'))
					{
						params.push(this.name + "=" + escape(this.value));
					}
				}
			}
			else if(this.name)
			{
				params.push(this.name + "=" + escape(this.value));
			}
        });
		xmlHttpReq.open("POST", strURL, true);
		xmlHttpReq.setRequestHeader("Content-type", "application/x-www-form-urlencoded");
		xmlHttpReq.setRequestHeader("Content-length", params.length);

		
		xmlHttpReq.onreadystatechange = function() { 
        callBackFunction(xmlHttpReq,container); 
		};
		xmlHttpReq.send(params.join("&"));
	}
}
        
function callBackFunction(http_request,container) {
	
   if (http_request.readyState == 4) {
        if (http_request.status == 200) {
            var responseString = http_request.responseText;
            //TODO implement your function e.g.

			document.getElementById(container).innerHTML=responseString;
			
			loadscript();

        } else {
            alert('ERROR: AJAX request status = ' + http_request.status);
        }
    }
}
	
function loadscript()
{   
	cleanup();
    var e = document.createElement("script");
	var e1 = document.createElement("script");
    var allDivs = document.getElementsByTagName('div');
    var scriptText1 = "";
	var scriptText2 = "";
    var scriptDiv1="";
	var scriptDiv2="";
    for(var i=allDivs.length-1;i != 0 && (scriptText1== "" || scriptText2 =="") ;i--)
    {
		
        var divContent = allDivs[i].innerHTML;
		
        if(divContent.indexOf('function fnBlankVal')==0)
        {
            scriptText1=allDivs[i].innerHTML;
            scriptDiv1=allDivs[i];
        }
		if(divContent.indexOf('$(document).ready')==0)
        {
            scriptText2=allDivs[i].innerHTML;
            scriptDiv2=allDivs[i];
        }
    } 
   e1.innerHTML = scriptText2;
   document.getElementsByTagName("head")[0].appendChild(e1);

   e.innerHTML = scriptText1;
   document.getElementsByTagName("head")[0].appendChild(e);
   //removing the div
   try
   {
	document.getElementById("main").removeChild(scriptDiv2);
	document.getElementById("main").removeChild(scriptDiv1);
   }
   catch (e)
   { }
}

function cleanup()
{
	var head = document.getElementsByTagName("head")[0];
    var allScripts = document.getElementsByTagName("script");
    
    for(var i =0; i != allScripts.length;i++)
    {
        var method = allScripts[i].innerHTML;
	    if(method.indexOf('function fnBlankVal')==0)
        {   
            head.removeChild(allScripts[i]);
            //return;
        }
		 if(method.indexOf('$(document).ready')==0)
        {   
            head.removeChild(allScripts[i]);
            //return;
        }
    }  
}

		  
