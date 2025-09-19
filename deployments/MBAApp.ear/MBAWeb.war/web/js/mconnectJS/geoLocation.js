function fnGetLocationBB(){
	 var i = form.elements.length;
     for (var n=0; n!=i; n++)
     {
		if(blackberry.location.GPSSupported) {
		  	 blackberry.location.refreshLocation();
		  	 var i1 = form.elements.length;
		     for (var m=0; m!=i1; m++)
		     {
			     if (form.elements[m].name=='latitude')
				 {
				 	 form.elements[m].value=blackberry.location.latitude;
				 }   
				 else if (form.elements[m].name=='longitude')
				 {
				 	 form.elements[m].value=blackberry.location.longitude;
				 } 
		 	 }
		 }
 	 }
}

function fnGetLocation(){
navigator.geolocation.getCurrentPosition(handler);
}

function fnGetLocationAndroid(){
navigator.geolocation.getCurrentPosition(handlerAndroid);
}

function handler(location) {
document.getElementById("latitude").value =location.coords.latitude;
document.getElementById("longitude").value =location.coords.longitude;
}

function handlerAndroid(location) {
document.all["latitude"].value=location.coords.latitude;
document.all["longitude"].value=location.coords.longitude;
}