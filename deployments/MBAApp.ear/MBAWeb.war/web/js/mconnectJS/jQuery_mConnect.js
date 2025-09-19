/* OSS Usage :
 * ===========================================================================================================
 * OSS Component Name - jQuery.js.
 * Used - AS-IS
 * jQuery Version - v1.4.4
 * jQuery Download URL - http://docs.jquery.com/Downloading_jQuery
 * jQuery License URL - https://github.com/jquery/jquery/blob/master/MIT-LICENSE.txt
 * Methods used : 
 * 1. .click()
 * 2. .unbind()
 * 3. .each()
 * 4. .removeClass()
 * 5. .addClass()
 * 6. .attr()
 * 7. .slideToggle()   
 * 8. .slideUp() 
 * 9. .animate()
 * 10. .bind()
 * 11. .parent()
 * 12. .nodeName 
 * 13. .css()
 * ===========================================================================================================  
 */
(function($){
  TwoColumnFrame_1 =function(){
	  //Start - Added for highlighting the active link - TwoColumnFrame:1
      $("#main #orient #form #container #column1 ul li a").click(function(){
          var id = $(this).attr('id');
          if (id.indexOf('SubItem') == -1) {
              $("#main #orient #form #container #column1 ul li a").each(function(){
                  $(this).removeClass('activelink');
              });
              
              $("#" + id).addClass('activelink');
          }
          
          
      });
      
      //End - Added for highlighting the active link - TwoColumnFrame:1
  }
  
  TwoColumnFrame_2 = function() {
//---------------------------------------------------------------------------	
      
      //Start - Added for sliding menu - TwoColumnFrame:2 TopDownWithAccordion	
	  $('#main #orient #form #container #column1 ul li a').unbind('click');
      $("#main #orient #form #container #column1 ul li a").click(function(){
          var id = $(this).attr('id');
          var aryId = $(this).attr('id').split('_');
          
          var id1 = "#main #orient #form #container #column1 ul li div#" + aryId[0];
              $(id1).slideToggle("slow", function(){
                  // Animation complete.
              });

          if (id.indexOf('SubItem') == -1) {
              $("#main #orient #form #container #column1 ul li a").each(function(){
                  $(this).removeClass('activelink');
              });
              
              $("#" + id).addClass('activelink');
          }  
          if (id.indexOf('SubItem') == -1) {
              //For Sliding
              $("#main #orient #form #container #column1 ul li div").each(function(){
              	if($(this).attr('id')!=aryId[0])
              	{
                  $(this).slideUp("slow", function(){
                  
                  });
                 }
              });
          }
      });
      //End - Added for sliding menu - TwoColumnFrame:2 With TopDownAccordion
      
      //---------------------------------------------------------------------------
      
      //Start - Added for highlighting the active link - TwoColumnFrame: 2 TopDownWithAccordion
      $("#main #orient #form #container #column1 ul li div ul li a").click(function(){
			
          $("#main #orient #form #container #column1 ul li div ul li a").each(function(){
              $(this).removeClass('activelink');
          });
          
          var id = $(this).attr('id');
          $("#" + id).addClass('activelink');
          
      });
      //End - Added for highlighting the active link - TwoColumnFrame:2 TopDownWithAccordion
      
      //---------------------------------------------------------------------------
  }
  
  TwoColumnFrame_3 = function() {
	  //Start - Added for moving from left to right - TwoColumnFrame:3 LeftRightWithAccordion
	  $('#main #orient #form #container #column1 ul li a').unbind('click');
      $("#main #orient #form #container #column1 ul li a").click(function(){
      
      		var id=$(this).attr('id');
			var aryId=id.split('_');
			var ulId=aryId[0] + "_div";
			
      		$("#main #orient #form #container #column1 ul li a").each(function(){
				$(this).removeClass('activelink');
			});
			$("#" + id).addClass('activelink');
			
			//Animate
			$("#main #orient #form #container #column1 ul li div").each(function(){
				$(this).css('display','none');
          	});
		   
			
			$('#main #orient #form #container #column1 ul li div#' + ulId).animate({
			    width: 'toggle'}, 600, function() {
			    $(this).css('display','block');
			  });
			
		});
		//--------------------------------------------------------------------------------------
		
		$("#main #orient #form #container #column1 ul li div ul li a").click(function(){
			
          	var id=$(this).attr('id');
			var aryId=id.split('-');
			var rootId=aryId[0] + "_link";
			$("#main #orient #form #container #column1 ul li a").each(function(){
				$(this).removeClass('activelink');
			});
			$("#" + rootId).addClass('activelink');
			
		});
        
        
        //End - Added for moving from left to right - TwoColumnFrame:3 LeftRightWithAccordion
        //--------------------------------------------------------------------------------------
     
  }
  
  ThreeColumnFrame_2 = function() {
	  //Start - Added for highlighting the active link - ThreeColumnFrame:2
      $("#main #orient #form #container #column1 ul li a").click(function(){
          var id = $(this).attr('id');
          
              $("#main #orient #form #container #column1 ul li a").each(function(){
                  $(this).removeClass('activelink');
              });
              
              $("#" + id).addClass('activelink');
         
         
      });
      
      $("#main #orient #form #container #column2 #main #orient ul li a").click(function(){
          var id = $(this).attr('id');
         
              $("#main #orient #form #container #column2 #main #orient ul li a").each(function(){
                  $(this).removeClass('activelink');
              });
              
              $("#" + id).addClass('activelink');
          
      });
      
      //End - Added for highlighting the active link - ThreeColumnFrame:2
  }
  
  RadioAndCheckBox = function() {
			
			//For Radio Buttons
      		$(".oboR").click(function(){
				var forId=$(this).attr('for');
				if($("#" + forId).attr('disabled')!=true)
				{
				$("#" + forId).attr("checked","checked");
				}
			});
			
			$(".cR").click(function(){
				var forId=$(this).attr('for');
				if($("#" + forId).attr('disabled')!=true)
				{
				$("#" + forId).attr("checked","checked");
				}
			});
			
     		$('.segmented').click(function(){
				var forId=$(this).attr('for');
				if($("#" + forId).attr('disabled')!=true)
				{
				$("#" + forId).attr("checked","checked");
				}
			});
			
			$(".switchR").click(function(){
				var forId=$(this).attr('for');
				if($("#" + forId).attr('disabled')!=true)
				{
				$("#" + forId).attr("checked","checked");
				}
			});
			
			$(".switchR").bind('drag',function(){
				var forId=$(this).attr('for');
				if($("#" + forId).attr('disabled')!=true)
				{
				$("#" + forId).attr("checked","checked");
				}
			});
			
			//For CheckBoxes
			
			$(".oboC").click(function(){
				var forId=$(this).attr('for');
				if($("#" + forId).attr('disabled')!=true)
				{
				$("#" + forId).toggle('checked');
				}
				
			});
			
			$(".cC").click(function(){
				var forId=$(this).attr('for');
				if($("#" + forId).attr('disabled')!=true)
				{
				$("#" + forId).toggle('checked');
				}
			});
			
			$(".switchC").click(function(){
				var forId=$(this).attr('for');
				if($("#" + forId).attr('disabled')!=true)
				{
				$("#" + forId).toggle('checked');
				$("input[type=checkbox]#" + forId).css('display','none');
				}
			});
			
			$(".switchC").bind('drag',function(){
				var forId=$(this).attr('for');
				if($("#" + forId).attr('disabled')!=true)
				{
				$("#" + forId).toggle('checked');
				$("input[type=checkbox]#" + forId).css('display','none');
}
			});
  };
})(jQuery);

setInterval(function(){
	
	$(".check").each(function(){
		var forId="#" + $(this).attr('for');
		if($(forId).attr('disabled')==true)
		{
			$(this).parent().addClass('disabled');
		}
		else
		{
			$(this).parent().removeClass('disabled');
		}
	});
	$(".checkSpan").each(function(){
		var forId="#" + $(this).attr('for');
		var parentId=$(this).parent();
		var parentTag = parentId[0].nodeName;
		
		if(parentTag == 'SPAN')
		{
			if($(forId).attr('disabled')==true)
			{
				if($(forId).attr('type') == 'checkbox')
				{
					$(this).parent().addClass('oboSwitchCheckBoxSpanDisabled');
					$(this).parent().removeClass('oboSwitchCheckBoxSpan');
				}
				else
				{
					$(this).parent().addClass('oboSwitchRadioButtonSpanDisabled');
					$(this).parent().removeClass('oboSwitchRadioButtonSpan');
				}
			}
			else
			{
				if($(forId).attr('type') == 'checkbox')
				{
					$(this).parent().removeClass('oboSwitchCheckBoxSpanDisabled');
					$(this).parent().addClass('oboSwitchCheckBoxSpan');
				}
				else
				{
					$(this).parent().removeClass('oboSwitchRadioButtonSpanDisabled');
					$(this).parent().addClass('oboSwitchRadioButtonSpan');
				}
			}
		}
		else
		{
			if($(forId).attr('disabled')==true)
			{
				$(this).parent().addClass('disabled');
			}
			else
			{
				$(this).parent().removeClass('disabled');
			}
		}
	});
	
},1000);