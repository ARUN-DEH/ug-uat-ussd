(function($) {
	
	$.alerts = {
		
		// These properties can be read/written by accessing $.alerts.propertyName from your scripts at any time
		
		verticalOffset: -75,                // vertical offset of the dialog from center screen, in pixels
		horizontalOffset: 0,                // horizontal offset of the dialog from center screen, in pixels/
		repositionOnResize: true,           // re-centers the dialog on window resize
		overlayOpacity: .45,                // transparency level of overlay
		overlayColor: '#000',               // base color of overlay
		draggable: true,                    // make the dialogs draggable (requires UI Draggables plugin)
		okButton: '&nbsp;OK&nbsp;',         // text for the OK button
		cancelButton: '&nbsp;Cancel&nbsp;', // text for the Cancel button
		dialogClass: null,                  // if specified, this class will be applied to all dialogs
		
		// Public methods
		
		alert: function(message, elmId, callback) {
			//if( title == null ) title = 'Alert';
			$.alerts._show(elmId, message, null, 'alert', function(result) {
				if( callback ) callback(result);
			});
		},
		
		
		
	
		// Private methods
		
		_show: function(elmId, msg, value, type, callback) {
			
			$.alerts._hide();
			$.alerts._overlay('show');
			
			$("BODY").append(
			  '<div id="mt_jalert">' +
			    //'<div id="mt_jalert_title"></div>' +
			    '<div id="mt_jalert_cnt">' +
			      '<div id="mt_jalert_msg"></div>' +
				'</div>' +
			  '</div>');
			
			if( $.alerts.dialogClass ) $("#mt_jalert").addClass($.alerts.dialogClass);
			
			// IE6 Fix
			var pos = ($.browser.msie && parseInt($.browser.version) <= 6 ) ? 'absolute' : 'fixed'; 
			
			$("#mt_jalert").css({
				position: pos,
				zIndex: 99999,
				padding: 0,
				margin: 0
			});
			
			//$("#mt_jalert_title").text(title);
			$("#mt_jalert_cnt").addClass(type);
			$("#mt_jalert_msg").text(msg);
			$("#mt_jalert_msg").html( $("#mt_jalert_msg").text().replace(/\n/g, '<br />') );
			
			$("#mt_jalert").css({
				//minWidth: $("#mt_jalert").outerWidth(),
				//maxWidth: $("#mt_jalert").outerWidth()
			});
			
			$.alerts._reposition();
			$.alerts._maintainPosition(true);
			
			switch( type ) { 
				case 'alert':
					var scrollY = $(window).scrollTop();	
					var bodyWidth = $("body").width();
					document.addEventListener("touchmove", $.alerts._disableGestures, true);
					document.addEventListener("mousemove", $.alerts._disableGestures, true);
					$("body").css("position","fixed");
					$("body").css("width",bodyWidth);
					$("#mt_jalert_msg").after('<div id="mt_jalert_fot"><input type="button" value="' + $.alerts.okButton + '" id="mt_jalert_ok" /></div>');
					$("#"+elmId).attr("disabled", true);
				    $("#mt_jalert_ok").focus();
					
					$("#mt_jalert_ok").click( function() {				
						$("body").css("position","inherit");
						$("body").css("width","inherit");					    
						$(window).scrollTop(scrollY);
						document.removeEventListener("touchmove", $.alerts._disableGestures, true);
						document.removeEventListener("mousemove", $.alerts._disableGestures, true);
						$.alerts._hide();
						$("#"+elmId).attr("disabled", false);
						$("#"+elmId).focus();
						callback(true);
					});
					$("#mt_jalert_ok").focus().keypress( function(e) {
						if( e.keyCode == 13 || e.keyCode == 27 ) $("#mt_jalert_ok").trigger('click');
					});
				break;				
			}
			
			// Make draggable
			if( $.alerts.draggable ) {
				try {
					//$("#mt_jalert").draggable({ handle: $("#mt_jalert_title") });
					//$("#mt_jalert_title").css({ cursor: 'move' });
				} catch(e) { /* requires jQuery UI draggables */ }
			}
		},
		
		_hide: function() {
			$("#mt_jalert").remove();
			$.alerts._overlay('hide');
			$.alerts._maintainPosition(false);
		},
		
		_overlay: function(status) {
			switch( status ) {
				case 'show':
					$.alerts._overlay('hide');
					$("BODY").append('<div id="mt_jalert_overlay"></div>');				
				break;
				case 'hide':
					$("#mt_jalert_overlay").remove();
				break;
			}
		},
		
		_reposition: function() {
			var top = (($(window).height() / 2) - ($("#mt_jalert").outerHeight() / 2));
			var left = (($(window).width() / 2) - ($("#mt_jalert").outerWidth() / 2));
			if( top < 0 ) top = 0;
			if( left < 0 ) left = 0;
			
			// IE6 fix
			if( $.browser.msie && parseInt($.browser.version) <= 6 ) top = top + $(window).scrollTop();
			 
			$("#mt_jalert").css({
				top: top + 'px',
				left: left + 'px'
			});
			$("#mt_jalert_overlay").height( $(document).height() );
		},
		
		_maintainPosition: function(status) {
			if( $.alerts.repositionOnResize ) {
				switch(status) {
					case true:
						$(window).bind('resize', $.alerts._reposition);
					break;
					case false:
						$(window).unbind('resize', $.alerts._reposition);
					break;
				}
			}
		},
		
		
		
		_disableGestures: function(e) {		 
		   e = e || window.event;
		  if (e.preventDefault) {
		   e.preventDefault();
		   e.stopImmediatePropagation()
		  } else {
		    e.returnValue = false;  
		   }
		},
		
		
		
	}
	
	// Shortuct functions
	jAlert = function(message, elmId, callback) {	
	   var bVersion = navigator.appVersion;
	   var bPlatform = navigator.platform;	 
       var bVer = bVersion.split(' ');
	   var bVr  = parseInt(bVer[0]); 
		if (bPlatform == 'Win32') {
		     alert(message);
			 document.getElementById(elmId).focus();
			 return false;
		   } else {
		     $.alerts.alert(message, elmId, callback);
		   }
	}
	
	
	
})(jQuery);