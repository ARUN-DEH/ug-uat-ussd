<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.Enumeration"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">

<% 
/* For rendering the page as per the requested language for the homepage, the langauge can be retrived as follows */
//String language = request.getParameter("language"); %>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Testing Site</title>
<meta name="viewport" content="width=device-width,initial-scale=1.0,minimum-scale=1.0,user-scalable=no;"/>
<script type="text/javascript">
/*! Copyright (c) 2011 John Resig, http://jquery.com/

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so.
 */

(function (name, context, definition) {
  if (typeof module !== 'undefined') module.exports = definition(name, context);
  else if (typeof define === 'function' && typeof define.amd === 'object') define(definition);
  else context[name] = definition(name, context);
}('categorizr', this, function(name, context) {
      // isBrowser implementation based on https://github.com/jquery/jquery/blob/master/src/core.js
  var key // used in a loop below
    , isBrowser = context != null && context == context.window
    , isNode = !isBrowser
    , is$ = isBrowser && context.$
    , eventEmitter = (function () {
        var e
        if (is$) e = context.$('').trigger
        return e
      }())
    , docElement = isNode ? null : document.documentElement

    , deviceTypes = 'Tv Desktop Tablet Mobile'.split(' ')

    , test = function (ua) {
                // smart tv
        return ua.match(/GoogleTV|SmartTV|Internet.TV|NetCast|NETTV|AppleTV|boxee|Kylo|Roku|DLNADOC|CE\-HTML/i) ? 'tv'
                // tv-based gaming console
              : ua.match(/Xbox|PLAYSTATION.3|Wii/i) ? 'tv'
                // tablet
              : ua.match(/iPad/i) || ua.match(/tablet/i) && !ua.match(/RX-34/i) || ua.match(/FOLIO/i) ? 'tablet'
                // android tablet
              : ua.match(/Linux/i) && ua.match(/Android/i) && !ua.match(/Fennec|mobi|HTC.Magic|HTCX06HT|Nexus.One|SC-02B|fone.945/i) ? 'tablet'
                // Kindle or Kindle Fire
              : ua.match(/Kindle/i) || ua.match(/Mac.OS/i) && ua.match(/Silk/i) ? 'tablet'
                // pre Android 3.0 Tablet
              : ua.match(/GT-P10|SC-01C|SHW-M180S|SGH-T849|SCH-I800|SHW-M180L|SPH-P100|SGH-I987|zt180|HTC(.Flyer|\_Flyer)|Sprint.ATP51|ViewPad7|pandigital(sprnova|nova)|Ideos.S7|Dell.Streak.7|Advent.Vega|A101IT|A70BHT|MID7015|Next2|nook/i) || ua.match(/MB511/i) && ua.match(/RUTEM/i) ? 'tablet'
                // unique Mobile User Agent
              : ua.match(/BOLT|Fennec|Iris|Maemo|Minimo|Mobi|mowser|NetFront|Novarra|Prism|RX-34|Skyfire|Tear|XV6875|XV6975|Google.Wireless.Transcoder/i) ? 'mobile'
                // odd Opera User Agent - http://goo.gl/nK90K
              : ua.match(/Opera/i) && ua.match(/Windows.NT.5/i) && ua.match(/HTC|Xda|Mini|Vario|SAMSUNG\-GT\-i8000|SAMSUNG\-SGH\-i9/i) ? 'mobile'
                // Windows Desktop
              : ua.match(/Windows.(NT|XP|ME|9)/) && !ua.match(/Phone/i) || ua.match(/Win(9|.9|NT)/i) ? 'desktop'
                // Mac Desktop
              : ua.match(/Macintosh|PowerPC/i) && !ua.match(/Silk/i) ? 'desktop'
                // Linux Desktop
              : ua.match(/Linux/i) && ua.match(/X11/i) ? 'desktop'
                // Solaris, SunOS, BSD Desktop
              : ua.match(/Solaris|SunOS|BSD/i) ? 'desktop'
                // Desktop BOT/Crawler/Spider
              : ua.match(/Bot|Crawler|Spider|Yahoo|ia_archiver|Covario-IDS|findlinks|DataparkSearch|larbin|Mediapartners-Google|NG-Search|Snappy|Teoma|Jeeves|TinEye/i) && !ua.match(/Mobile/i) ? 'desktop'
                // assume it is a Mobile Device (mobile-first)
              : 'mobile'
      }
    , device = test( context.navigator ? context.navigator.userAgent
                    : context.request ? context.request.headers['user-agent']
                    : 'No User-Agent Provided' )
    , is = function (type) {
        return device === type
      }
    , categorizr = function () {
        var args = [].slice.call(arguments, 0)

        // previously categorizeType. arg1 = real, arg2 = fake
        if (args.length === 2 && device === args[0]) {
          device = args[1]
          _update()
        }

        // else set type
        else if (args.length === 1 && typeof args[0] === 'string') {
          // todo: can only set to registered deviceTypes
          device = args[0]
          _update()
        }

        // always return device. no args returns device
        return device
      }

  categorizr.is = is
  categorizr.test = test

  // set quick access properties
  // e.g. categorizr.isTv => false
  // categorizr.isDesktop => true
  // categorizr.isTablet => false
  // categorizr.isMobile => false
  function _setDeviceBooleans () {
    var i = deviceTypes.length
    while (i--) {
      categorizr['is'+deviceTypes[i]] = is(deviceTypes[i].toLowerCase())
      if (is$) context.$['is'+deviceTypes[i]] = is(deviceTypes[i].toLowerCase())
    }
  }

  function _setClassName () {
    if (isBrowser) {
      docElement.className = docElement.className.replace(/(^|\s)desktop|tablet|tv|mobile(\s|$)/, '$1$2') + (' ' + device)
    }
  }

  function _update () {
    _setDeviceBooleans()
    _setClassName()

    // trigger deviceChange event
    if (eventEmitter) context.$(context).trigger('deviceChange', [{ type: device }])
  }

  // init
  _update()

  if (is$) {
    // put categorizr onto global $
    for (key in categorizr)
      if (Object.hasOwnProperty.call(categorizr, key))
        context.$[key == 'test' ? 'testUserAgent' : key == 'is' ? 'isDeviceType' : key] = categorizr[key]
    context.$.categorizr = categorizr
  }

  return categorizr;
}));</script>
<script type="text/javascript">
function getDeviceDetails()
{
	document.getElementById("browsercodename").value = navigator.appCodeName ;
	document.getElementById("browsername").value = navigator.appName ;
	document.getElementById("browserversion").value = navigator.appVersion ;
	document.getElementById("platform").value = navigator.platform ;
	document.getElementById("useragent").value = navigator.userAgent ;
	document.getElementById("width").value = screen.width ;
	document.getElementById("height").value = screen.height ;
	document.getElementById("colordepth").value = screen.colorDepth ;
	document.getElementById("pixeldepth").value = screen.pixelDepth ;
	document.getElementById("availwidth").value = screen.availWidth ;
	document.getElementById("availheight").value = screen.availHeight ;
	document.getElementById("category").value = categorizr() ;
	document.getElementById("deviceDetected").value = "true" ;
	try
	{
		if(window.XMLHttpRequest)
		{
			document.getElementById("AJAXSupport").value = "YES";
		}
	}catch(ex)
	{
	}
	document.getElementById("form1").submit();
}
</script>

</head>
<body onload="getDeviceDetails()">

<form id="form1" name="form1" action="<%=request.getParameter("mconnectUrl")%>" method="post">

<% //Hidden input fields corresponding to the device parameters %>
<input type="hidden" name="browsercodename" id="browsercodename" value=""/>
<input type="hidden" name="browsername" id="browsername" value=""/>
<input type="hidden" name="browserversion" id="browserversion" value=""/>
<input type="hidden" name="platform" id="platform" value=""/>
<input type="hidden" name="useragent" id="useragent" value=""/>
<input type="hidden" name="width" id="width" value=""/>
<input type="hidden" name="height" id="height" value=""/>
<input type="hidden" name="colordepth" id="colordepth" value=""/>
<input type="hidden" name="pixeldepth" id="pixeldepth" value=""/>
<input type="hidden" name="availwidth" id="availwidth" value=""/>
<input type="hidden" name="availheight" id="availheight" value=""/>
<input type="hidden" name="category" id="category" value=""/>
<input type="hidden" name="AJAXSupport" id="AJAXSupport" value=""/>
<input type="hidden" name="deviceDetected" id="deviceDetected" value="false"/>
<%

//Copying the incoming request parameters as hidden input fields to be submitted with the form
Enumeration<String> params = request.getParameterNames();
String[] strvalue;
if (params != null)
{
	String name=null;
	while (params.hasMoreElements()) {
		name = params.nextElement().toString();
		strvalue = request.getParameterValues(name);
		for(int index=0;index<strvalue.length;index++)
		{
			%>
		<input type="hidden" name="<%=name%>" id="<%=name%>" value="<%=strvalue[index]%>">
			<%
		}
	}				
}
%>
			
<% //Including the below JSP for content to be rendered on screen %>
<jsp:include page="DeviceDetectorContent.jsp"/>

</form>
</body>
</html>