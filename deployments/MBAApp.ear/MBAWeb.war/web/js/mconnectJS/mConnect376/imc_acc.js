
/********* Below are the mConnct Core functions which is for achive mConnect core functionality of accordion. ***/
/********* The modification in the core function may have impact on default/core behavior of mConnect accordion data type *************/

	/*
	 * function accordion() is core function for achieving the accordion behavior. The mConnect recommends to don't modify it unless it is really need to change.
	 * the user developer can modify the animation effect .slideUp() and .slideDown() as per business need.
	 * mConnect call the function accordion() with argument accordion name and display Style on event of document ready.
	 * Example :
		  $(document).ready(function()
			{
			
				accordion("accordion","EXPAND_ONE");  
					
			}); 
		
	 */

function accordion(id,style_acc) 
 {    
	  
 $("#"+id+" div.imc_accor_summary").find('img.collapse').removeClass(".imc_accordion_image_hide");

	   // By Default hide all expand images and show collapse imges 
	   $("#"+id+" div.imc_accor_summary").find('img.expand').hide();
	   $("#"+id+" div.imc_accor_summary").find('img.collapse').show();

		/*  select accordion summary which is need to be expand
		*  expand the default accordion item 
		*/
		var visible_accitem= "#"+id+" div.imc_accor_summary[data_collapsible='1']";
		$(visible_accitem).find('img.expand').show();
		$(visible_accitem).find('img.collapse').hide();
		$(visible_accitem).next("ul.imc_accor_details").slideDown();
		
		/*  select accordion summary which is need to be collapsed
		*  collpased the accordion items 
		*/
		$("#"+id+" div.imc_accor_summary[data_collapsible='0']").next("ul.imc_accor_details").slideUp("slow"); 
		
		$(visible_accitem).siblings("div.imc_accor_summary").find('img.expand').hide();
	    $(visible_accitem).siblings("div.imc_accor_summary").find('img.collapse').show();
	    
		$("#"+id+" ul.imc_accor_details").removeClass("imc_active");
		$("#"+id+" div.imc_accor_summary").removeClass("imc_active_summary");

	   /*
	   * Registering default Click event for accordion item
	   */ 
		$("#"+id+" div.imc_accor_summary").click(function()
         {
	   			// Get Accordion id based on click on Summary section
					//var accordionId = $(this).parent('div[imc_accordion_section]').parent('div[imc_displaystyle]').attr("id");				
				
				$("#"+id+" ul.imc_accor_details").removeClass("imc_active");
				$("#"+id+" div.imc_accor_summary").removeClass("imc_active_summary");
                if(true == $(this).next("ul.imc_accor_details").is(':visible'))
				{
			         $(this).find('img.expand').hide();
					 $(this).find('img.collapse').show();	
				}
				else 
				{
				     $(this).find('img.expand').show();
					 $(this).find('img.collapse').hide();		
				}
		//adding class for current summary
		$(this).addClass("imc_active_summary");
		// Toggle the current section	
		$(this).next("ul.imc_accor_details").addClass("imc_active").slideToggle();
		if(style_acc=='EXPAND_ONE'){
		// collapse other sections		
			$("#"+id+" ul:not(.imc_active).imc_accor_details").slideUp("slow"); 
            $("#"+id+" div:not(.imc_active_summary).imc_accor_summary").find('img.expand').hide();
			$("#"+id+" div:not(.imc_active_summary).imc_accor_summary").find('img.collapse').show();
         }

      });

	
 };
	
/**
*  function getPage() is mConnect core function for getting current rendered page name. The mConnect recommends, don't modify it. 
*/
function getPage()
{
	var pageName= $('input[type="hidden"][name="imc_service_page"]').attr("value");
    alert(pageName);
	return pageName;
		
}
/**
*  function getCountofSections() is mConnect core function for getting count of Sections of all accordions in the rendered page.  
*/
function getCountofSections()
{
	
		var noOfSections= $('div[imc_displaystyle] div[imc_accordion_section]').length;
	return noOfSections;
}
/**
*  function getCountofSections(accordionId) is mConnect core function for getting count of Sections of the specified accordion in the rendered page.  
*/
function getCountofSections(accordionId)
{
	
		var noOfSections= $("#"+accordionId+" div[imc_accordion_section]").length;
	return noOfSections;
}

/**
*  function getAccordion() is mConnect core function for getting names of Accordions in the rendered page.  
*/
function getAccordion()
{
 
  var accordions = [];
  $('div[imc_displaystyle]').each(function(){
	//add selected items
	accordions.push($(this).attr("id")); 
	});
	//alert(accordions);
  return accordions;
}
/**
*  function getAccordionStyle(accordionId) is mConnect core function for getting style of the specified accordion in the rendered page.  
* The mConnect recommends, dont modify it.
*/
function getAccordionStyle(accordionId)
{
	//get accordion style

	var acc_style= $("#"+accordionId).attr("imc_displaystyle");
	
	if(acc_style=="0")
	{  
		return "EXPAND_ONE";
	}else {

	return "EXPAND_MULTIPLE";
	}
	
}
/**
*  function imc_expandAll(accordionId) is mConnect core function for expanding all accordion items of the specified accordion in the rendered page.  
* The mConnect recommends, dont modify it.
*/
function imc_expandAll(accordionID)
{
    
        $("#"+accordionID+" ul.imc_accor_details").slideDown();
        
       $("#"+accordionID+" div.imc_accor_summary").find('img.expand').show();
	   $("#"+accordionID+" div.imc_accor_summary").find('img.collapse').hide();
       
}
/**
*  function imc_collapseAll(accordionId) is mConnect core function for collpase all accordion items of the specified accordion in the rendered page.  
* The mConnect recommends, dont modify it.
*/
function imc_collapseAll(accordionID)
{
    
        $("#"+accordionID+" ul.imc_accor_details").slideUp("slow");
        
       $("#"+accordionID+" div.imc_accor_summary").find('img.expand').hide();
	   $("#"+accordionID+" div.imc_accor_summary").find('img.collapse').show();
       
}
/**
*  function imc_collapse(accordionId) is mConnect core function for collpase the specifed section of the accordion in the rendered page.  
* The mConnect recommends, dont modify it unless it is really need.
*/
function imc_collapse(sectionId)
{
   // alert(sectionId);
        $("#"+sectionId).next("ul.imc_accor_details").slideUp("slow");
		
        
       $("#"+sectionId).find('img.expand').hide();
	   $("#"+sectionId).find('img.collapse').show();
       
}
/**
*  function imc_expand(accordionId) is mConnect core function for expand the specifed section of the accordion in the rendered page.  
* The mConnect recommends, dont modify it.
*/
function imc_expand(sectionId)
{
    
        $("#"+sectionId).next("ul.imc_accor_details").slideDown();
        
       $("#"+sectionId+" div.imc_accor_summary").find('img.expand').show();
	   $("#"+sectionId+" div.imc_accor_summary").find('img.collapse').hide();
       
}
/***********************The below are the sample functions for collapse and expand for the use of the mConnect core functions. ***/
/** ********************The user developer can write his/her own functions ******************************************************/
function CollapseALL()
{
  // Get Accordion name
  var acc=  getAccordion();
 // alert(acc);
  imc_collapseAll(acc);
}

function ExpandALL()
{
  // Get Accordion name
  var acc=  getAccordion();
 // alert(acc);
  imc_expandAll(acc);
}

function expand(secNum1)
{
    // Get Accordion name
  var acc=getAccordion();
 var section=acc+"_"+secNum1+"_Summary";
 // alert(section);
  // AccdorionRootTag4_01_Summary
  imc_expand(section);
}

function collapse(secNum1)
{
  //alert(secNum1);
	// Get Accordion name
  var acc=getAccordion();
 var section=acc+"_"+secNum1+"_Summary";
 // alert(section);
  // AccdorionRootTag4_01_Summary
  imc_collapse(section);
}

