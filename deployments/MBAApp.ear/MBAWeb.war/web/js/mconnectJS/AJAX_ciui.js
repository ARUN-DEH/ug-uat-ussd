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

/*@Sandhya
 * Fix for AJAX pagination to work for all languages
 * Function simplified
 * @param :val - is the URL that is formed while the dynamic snippet for pagination is added in getServicePagination 
 * 			   - Part of this URL is directly used as a param to make AJAX call.
 * 				Eg:-  mconnect?page=TestPage5&Paginated=true&StartValue=0 
 */
function fnCallAJAX(val)
{
	
var url=document.all['uniqueURLStatus'].value;

//AjaxURL - holds the parameter list,essentially string before and after '?'
var AjaxURL=val.split("?"); 

//alert(val);
//alert(AjaxURL[1]);
var params=AjaxURL[1].split("&"); // obtaining the individual params,value pair
// used to form the URL incase UniqueURL is enabled.
var page=params[0].split("=");
var pageVal=page[1];

try{

	var UpdateURL = new CallBackObject();
	UpdateURL.OnComplete = fnGetResult;
	
		if(url=="Enabled" ||url=="enabled" ||url=="ENABLED"  )
		{
		//UpdateURL.DoCallBack(page,"Paginated=true&StartValue="+startVal);
		UpdateURL.DoCallBack(pageVal,params[1]+"&"+params[2]);
		}
		else
		{
		//UpdateURL.DoCallBack("mconnect","page="+page+"&Paginated=true&StartValue="+startVal);
		UpdateURL.DoCallBack(AjaxURL[0],AjaxURL[1]); // AjaxURL[0] contains 'mconnect'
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
