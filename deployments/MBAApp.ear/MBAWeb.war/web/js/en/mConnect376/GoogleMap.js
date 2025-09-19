function initialize() { 

try
{
	
	var latlng = new google.maps.LatLng(-34.397, 150.644); 
var myOptions = {
zoom: 8,      
center: latlng, 
mapTypeId: google.maps.MapTypeId.ROADMAP     }; 
var arr= getMapViewValues();
var mapname =arr[0][1];
var mapdiv=document.getElementById(mapname);
var map = new google.maps.Map(mapdiv,         myOptions);  
}
catch (err)
{
	//alert(err);
	showStaticMap();

}
}  

