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