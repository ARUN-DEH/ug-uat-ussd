function setCookie(szName, szValue, szExpires, szPath, szDomain, bSecure)
{
 	var szCookieText = 	   escape(szName) + '=' + escape(szValue);
	szCookieText +=	 	   (szExpires ? '; EXPIRES=' + szExpires.toGMTString() : '');
	szCookieText += 	   (szPath ? '; PATH=' + szPath : '');
	szCookieText += 	   (szDomain ? '; DOMAIN=' + szDomain : '');
	szCookieText += 	   (bSecure ? '; SECURE' : '');
	
	document.cookie = szCookieText;
}

function getCookie(szName)
{
 	var szValue =	  null;
	if(document.cookie)	   //only if exists
	{
       	var arr = 		  document.cookie.split((escape(szName) + '=')); 
       	if(2 <= arr.length)
       	{
           	var arr2 = 	   arr[1].split(';');
       		szValue  = 	   unescape(arr2[0]);
       	}
	}
	return szValue;
}

function deleteCookie(szName)
{
 	var tmp = 	  			 	 getCookie(szName);
	if(tmp) 
	{ setCookie(szName,tmp,(new Date(1))); }
}

function getUserID()
{
	if (typeof(Storage) != "undefined")
	{
		return localStorage.getItem("lastLoginUserID");
	}
	else
	{
		return getCookie("FMBuserPref");
	}
}

function setUserID(userID)
{
	if (typeof(Storage) != "undefined")
	{
		localStorage.setItem("lastLoginUserID", userID);
	}
	else
	{
		var today = new Date();
		var threeMonths = new Date(today.getYear(), today.getMonth()+3, today.getDate());
		setCookie("FMBuserPref",userID,threeMonths);
	}
}

function removeUserID()
{
	if (typeof(Storage) != "undefined")
	{
		localStorage.removeItem("lastLoginUserID");
	}
	else
	{
		deleteCookie("FMBuserPref");
	}
}


function saveUserPref()
{
	if(document.getElementById("rembUser").checked)
	{
		var userId=document.getElementById("CorpId").value;
		setUserID(userId);
		
	}
	else
	{
		removeUserID();
	}
}

function loadUserPref()
{

 var userId=getUserID();
 
 if(userId.length>=1)
 {
	document.getElementById("CorpId").value=userId;
	document.getElementById("rembUser").checked=true;
	
 }

}
  