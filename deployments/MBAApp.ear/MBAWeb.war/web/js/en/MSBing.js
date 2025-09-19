 function InfoBox(html) {
   this.div;  // Container div element
   this.html = html; // HTML to display inside the infobox 
  }

  // Add the infobox div to the page
  InfoBox.prototype.show = function(e) {
   if (this.div == undefined) {
    // Create the container div.
    this.div = document.createElement("div");
    this.div.className = "infobox";
    this.div.innerHTML = this.html;
    var mapDiv = document.getElementById('Map');
    mapDiv.appendChild(this.div);
   }

   // Calculate the pixel position of the pushpin relative to the map control
   var pinLocation = map.tryLocationToPixel(e.target.getLocation(), Microsoft.Maps.PixelReference.control);

   // Display the infobox at the correct pixel coordinates
   this.div.style.left = pinLocation.x + "px";
   this.div.style.top = pinLocation.y + "px";
   this.div.style.visibility = "visible";
  };

  // Hide the infobox
  InfoBox.prototype.hide = function(e) {
   if (this.div != undefined)
    this.div.style.visibility = "hidden";
  };

  // Extend the Pushpin class to add an InfoBox object
  Microsoft.Maps.Pushpin.prototype.setInfoBox = function(infoBox) {
   if (typeof this.infoBox != undefined && this.infoBox != undefined && this.infoBox != null) {
    this.removeInfoBox();
   }
   // Assign the infobox to this pushpin
   this.infoBox = infoBox;

   // Add handlers for mouse events
   this.mouseoverHandler = Microsoft.Maps.Events.addHandler(this, 'mouseover',
    function(e) { infoBox.show(e); }
   );
   this.mouseoutHander = Microsoft.Maps.Events.addHandler(this, 'mouseout',
    function(e) { infoBox.hide(e); }
   );
  }

  // Extend the Pushpin class to remove an existing InfoBox object
  Microsoft.Maps.Pushpin.prototype.removeInfoBox = function() {
   this.infoBox = null;

   // Remove handlers for mouse events
   Microsoft.Maps.Events.removeHandler(this.mouseoverHandler);
   Microsoft.Maps.Events.removeHandler(this.mouseoutHander);
  }

  /***************************************************************/

  var map = null;

  function GetMap() {
   // Create a new map
   map = new Microsoft.Maps.Map(
    document.getElementById("Map"),
    {
     credentials: "AubQDzAM5Ka6lJHqmitC9AbxRwe8yWnYmZqOuJT5Y2XQH5vOQPrCefXJs31wMdZx",
     center: new Microsoft.Maps.Location(54.5, -2),
     mapTypeId: Microsoft.Maps.MapTypeId.road,
     zoom: 6
    }
   );

   // Define first pin
   var pin = new Microsoft.Maps.Pushpin(
    new Microsoft.Maps.Location(52.6, 1.26),
    { text: "1" } // This text will appear on the pushpin icon itself
   );
   pin.setInfoBox(new InfoBox("Hello Pavan"));

   // Add this pushpin to the map
   map.entities.push(pin);

   // Define a second pin
   var pin2 = new Microsoft.Maps.Pushpin(
    new Microsoft.Maps.Location(54, -2),
    { text: "2" }); // This text will appear on the pushpin icon itself
   pin2.setInfoBox(new InfoBox("<strong>Pushpin #2</strong><hr />This is the description of Pushpin 2. You can embed <em>any</em> HTML <strong>styling</strong> inside the description."));

   // Add this pushpin to the map
   map.entities.push(pin2);
  }