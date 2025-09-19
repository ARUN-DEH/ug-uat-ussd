var keyCodeValue="";
			var targetType="";
			var nextElement;
			var nextElementType;

            function keypress(e) //To get the JS key code value
            {

                if (!e) e= event;
                if(e.target) //For Browsers other than IE (except IE10+) but tested on Mozilla & IE10 Desktop browser
                {
					keyCodeValue=e.keyCode;	
					targetType=e.target.type;
					nextElement=e.target.nextElementSibling;
					
                }
                else //For Internet Explorer < IE10 - as it won't support event.TARGET
                {
					keyCodeValue=e.keyCode;
					targetType=e.srcElement.type;
					nextElement=e.srcElement.nextElementSibling;					
                }
				if(nextElement)
				{
					nextElementType=nextElement.type;	
				}					
				
            }
			
			function submitForm(e) //Method will be called when submit event triggered
            {
                if (!e) e= event;
				
				var tfElement=e.target;
				if(e.target)
				{
					//For Browsers other than IE, but tested only on Mozilla Desktop browser
					tfElement=e.target;
				}
				else
				{
					//For Internet Explorer - as it won't support event.TARGET
					tfElement=e.srcElement;
				}
					
                    //Checking for Enter Key Event					
                    if(keyCodeValue=="13" && targetType!="submit" && e.type=="submit"){
					
						// if the type is text area , then prevent default behaviour and 
						// add a newline character
						if(targetType=="textarea" && e.type!="submit") 
						{
							e.preventDefault();							
							tfElement.value=tfElement.value+"\n";
						}
						else
						{
																				
								if(nextElement)
								{
									if(nextElementType && (nextElementType=="text" || nextElementType=="textarea"))
									{
										nextElement.focus();
									}
								}
								
							
						}
						e.preventDefault();
						return false;
					}
					else if((keyCodeValue=="13"|| keyCodeValue=="") && (targetType=="submit"||targetType=="button" ||targetType=="") && e.type=="submit")
					{
						//if focus is moved to a button & return/go is pressed, then  return true
						return true;
					}
					else if(keyCodeValue!=13)
					{
						//if the submit button is pressed directly, after entering data in any of the fields
						return true;
					}
                    else { 
						return false;
					}                
                
            }
			
			function init() //to assign keypress,and submit events to the form
			{			
			  var formField=document.getElementById("form");
			  formField.onkeypress= function(e){return keypress(e)};	  
			  formField.onsubmit= function(e){return submitForm(e)};
			}
			