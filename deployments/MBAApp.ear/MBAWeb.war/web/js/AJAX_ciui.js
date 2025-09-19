function CallBackObject()
{
    this.xmlHttp = this.GetHttpObject(); 
}

CallBackObject.prototype.GetHttpObject = function()
{
    var obj;

    try
        {
            // For Internet Explorer
            obj = new ActiveXObject('Microsoft.XMLHTTP');
        }
    catch(e)
        {
            try
              {
                // For Netscape, Safari, Opera, etc
                obj = new XMLHttpRequest();
              }
            catch(e)  
              {
                obj = false;
              }
        }

    return obj;    
}

CallBackObject.prototype.DoCallBack = function(FileName,QueryString)
{
    try
        {
            if(this.xmlHttp)
            {
                if(this.xmlHttp.readyState==0 || this.xmlHttp.readyState==4)
                {
                    var obj = this;
                    this.xmlHttp.open("GET",FileName+"?"+QueryString,true);
                    this.xmlHttp.onreadystatechange = function(){obj.CanUpdate="Y";obj.ReadyStateChange(obj.xmlHttp);};
                    this.xmlHttp.setRequestHeader('Content-Type','text/html;application/x-www-form-urlencoded');
                    this.xmlHttp.send(null);
                }
            }
        }
    catch(e)    
        {
            alert(e.message())
        }
}

CallBackObject.prototype.ReadyStateChange = function(obj)
{
    if(this.xmlHttp.readyState == 1)
        this.OnLoading();
    else if(this.xmlHttp.readyState == 2)    
        this.OnLoaded();
    else if(this.xmlHttp.readyState == 3)    
        this.Interactive();
    else if(this.xmlHttp.readyState == 4)    
    {
        if(this.xmlHttp.readyState == 0)
            this.OnAbort();
        else if(this.xmlHttp.status == 200 && this.xmlHttp.statusText == "OK") 
            this.OnComplete(obj.responseText);
        else
            this.OnError(this.xmlHttp.status , this.xmlHttp.statusText , this.xmlHttp.responseText);
    }
}


CallBackObject.prototype.OnLoading = function()
{
}

CallBackObject.prototype.OnLoaded = function()
{
}

CallBackObject.prototype.Interactive = function()
{
}


CallBackObject.prototype.OnAbort = function()
{
}

CallBackObject.prototype.OnError = function(Status, StatusText, ResponseText)
{
}

function fnCallAJAX(val)
	{
		//alert("in fnclajax");
		
		
	var page = document.getElementById("PageName").value;
	//alert(page);
	var url=document.getElementById('uniqueURLStatus').value;
	try{
		
		var UpdateURL = new CallBackObject();
		UpdateURL.OnComplete = fnGetResult;
		
		var startVal="0";
		var currentStartVal = "0";
		var dispRow = "5";
		var uniqueurlStatus="";
		
		try
		   {
		    
		    currentStartVal = (document.getElementById("currentStartVal").value);
		    dispRow = (document.getElementById("dispRow").value);
		   }
		catch(e)
		{
			alert('in catch');
		}
		
			if(val.toUpperCase()=="NEXT")
			{
					if(url=="Enabled" ||url=="enabled" ||url=="ENABLED"  )
					{
					startVal = (parseInt(currentStartVal))+parseInt(dispRow);
					/*alert(page+"Paginated=true&amp;StartValue="+startVal);*/
					UpdateURL.DoCallBack(page,"Paginated=true&StartValue="+startVal);
					}
					else
					{
					startVal = (parseInt(currentStartVal))+parseInt(dispRow);
					//alert("mconnect"+"page="+page+"&amp;Paginated=true&amp;StartValue="+startVal);
					UpdateURL.DoCallBack("mconnect","page="+page+"&Paginated=true&StartValue="+startVal);
					}
					
			}
			else if(val.toUpperCase()=="PREVIOUS")
			{
				    if(url=="Enabled" ||url=="enabled" ||url=="ENABLED"  )
					{
					startVal = (parseInt(currentStartVal))-parseInt(dispRow);
					UpdateURL.DoCallBack(page,"Paginated=true&StartValue="+startVal);
					}
					else
					{
					startVal = (parseInt(currentStartVal))-parseInt(dispRow);
					UpdateURL.DoCallBack("mconnect","page="+page+"&Paginated=true&StartValue="+startVal);
					}
			}
			else
			{
					if(url=="Enabled" ||url=="enabled" ||url=="ENABLED"  )
					{
					startVal = (parseInt(val)-1)*parseInt(dispRow);
					UpdateURL.DoCallBack(page+"?Paginated=true&StartValue="+startVal);
					}
					else
					{
					startVal = (parseInt(val)-1)*parseInt(dispRow);
					UpdateURL.DoCallBack("mconnect","page="+page+"&Paginated=true&StartValue="+startVal);
					}
			}
	
	}
	catch(e)
	{
	alert(e);
	}

	}

	function fnGetResult(content)
	{
		//alert("in fn getresult");
     	  
	      var pgc = (content.lastIndexOf("<div id=\"Pagination\""));
	     /* alert("-1");*/
	     
	    // alert(pgc);
	      var pgcontent = (content.substring(parseInt(pgc),content.length));  
	      
	      pgcontent=pgcontent.substring(pgcontent.indexOf(">")+1);
	      
	     // alert(pgcontent);
	      var indexOfFnCallAjax = pgcontent.indexOf("fnCallAJAX");
	      
	     // 	 		alert("indOfCallAjax "+indexOfFnCallAjax);
	      
	      var endOfDivIndex = pgcontent.indexOf("</div>",indexOfFnCallAjax);
	      
	 	//	alert("endofdivindex "+endOfDivIndex);
	    //  alert("-.5");
	      pgcontent = pgcontent.substring(0,endOfDivIndex);
	     // alert(pgcontent);
	      /*
	     // alert("0");
	      var indexofcallAJAX = pgcontent.substring(pgcontent.indexOf("fnCallAJAX"));
	     // alert("n1");
	      indexofcallAJAX = indexofcallAJAX.substring(pgcontent.indexOf("&gt;"));
	     // alert("n2");
	      indexofcallAJAX = pgcontent.indexOf("&lt;/div&gt;");
	      //alert("n3");
	      
	      
	      pgcontent = pgcontent.substring(pgcontent.indexOf("&gt;")+1,parseInt(indexofcallAJAX)+pgcontent.indexOf("fnCallAJAX"));
	     // alert("n4");
	      */
	      //alert(pgcontent);
	    /*  alert(document.all['Pagination'].innerHTML);*/
	      document.getElementById("Pagination").innerHTML = pgcontent;
	      
	     // alert("1");
	      var dispVal = content.substring(content.lastIndexOf("dispRow"));
	      dispVal = dispVal.substring(dispVal.indexOf("value"),dispVal.indexOf(">"));
	      dispVal = dispVal.substring(dispVal.indexOf("\"")+1,dispVal.lastIndexOf("\""));
	      document.getElementById("dispRow").value = dispVal;
	   //  alert("2");
	      var curVal = content.substring(content.lastIndexOf("currentStartVal"));
	      curVal = curVal.substring(curVal.indexOf("value"),curVal.indexOf(">"));
	      curVal = curVal.substring(curVal.indexOf("\"")+1,curVal.lastIndexOf("\""));
	      document.getElementById("currentStartVal").value = curVal;
	      	 // alert("3");   
	      	// document.getElementById("parentDiv").style.display = 'none';
			//document.getElementById("waitIndicatorDiv").style.display = 'none';
			setTimeout(scrollTo, 100, 0, 1);
	      
	}
