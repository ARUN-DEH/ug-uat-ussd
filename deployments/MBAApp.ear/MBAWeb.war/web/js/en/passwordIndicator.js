/**
 * This Javascript file will do the check on password and update its strength based on the rules defined
 * The default rules are given below
 * Written by Sindhu_Rajakumaran
 * 
*/

//Rule 1:- Password is 2 characters more than minimum length.
//Rule 2:-Password is 4 characters more than minimum length and contain 2 special characters.
//Rule 3:-Password is 5 characters more than minimum length and contains 2 special characters and at least one numeric.

//All these are default values which needs to be updated if necessary in getRequiredDetails() function
var minPasswordLength=4;
var maxPasswordLength=8;
var weakPasswordConfig="0|0|0";
var fairPasswordConfig="2|0|0";
var strongPasswordConfig="4|2|0";
var vStrongPasswordConfig="5|2|1";
var allowedSpecialCharacters="#@&;:%,*()\'\"+=-"; //~`!#@$%\^&*+=\-\[\]\';,/{}|\":<>\?


var strengthDisElement;
var strengthDisGraphElement;
var formField;
var passFieldElement;

var prefix="";
var noOfBlocksForEachIndicator=1;

var shiftPressedDownButNotUp=false;
var capsLockPressedDownButNotUp=false;


function checkLength(e) // Method will be called when an event gets triggered
{
		if (!e)
			e = event;
		
		var keyCodeValue=e.keyCode;	

		if(keyCodeValue==16) //check for shift key down
		{
			shiftPressedDownButNotUp=true;
		}
		
		if(keyCodeValue==20) //check for caps lock key down
		{
			capsLockPressedDownButNotUp=true;
		}


		var tElement=e.target;
		// IE10 supports both e.target and e.srcElement
		if (e.target) {
			// For Browsers other than IE 
			tElement=e.target;
		} else {
			// For Internet Explorer - as it won't support event.TARGET
			tElement=e.srcElement;
		}

	// Checking for backspace Key Event
	if (keyCodeValue == "8")
	{
		if(tElement.type=="password")
		{
			validateContent(tElement,0);
		}	
	}
	else if(e.keyCode && e.keyCode!=8 && e.keyCode!=13 && e.keyCode!=9 && e.keyCode!=46 && e.keyCode!=16 && e.keyCode!=20 && e.keyCode!=17 && e.keyCode!=18) //For alphanumeric/special char keys
	{
		//alert("Char");
		if(tElement.type=="password")
		{
			validateContent(tElement,0);
		}
	}
	else
	{
		if(tElement.type=="password")
		{
			validateContent(tElement,0);
		}
	}
	
}

function validateContent(element,flag)
{
			var tElement=element;
			var fieldLength=tElement.value.length+flag;
			var passCondition=0;//default is weak
			
				//Check for Too short
				if(fieldLength<=0)
				{
					passCondition=4;				
				}
				else
				{			
				
					var splRegExp="["+allowedSpecialCharacters+"]";
					var numRegExp="[0-999999999999]";
					var patt1 = new RegExp(splRegExp);
					var patt2=new RegExp(numRegExp);
					var minReqSatisfied=false;
				
					var fieldValue=tElement.value;
					var splCharCount=0;
					var numCharCount=0;
					if(patt1.test(fieldValue)) //to get the special Character count
					{
							patt1=new RegExp(splRegExp,"g");
							while(patt1.test(fieldValue)==true)
							{
								splCharCount++;								
							}
								
					}
					if(patt2.test(fieldValue)) //to get the numeric character count
					{
							patt2=new RegExp(numRegExp,"g");
							while(patt2.test(fieldValue)==true)
							{
								numCharCount++;								
							}
					}
					
					
					var chkCond=weakPasswordConfig.split("|");
					var ruleLength=minPasswordLength+parseInt(chkCond[0]);
					if(ruleLength<=fieldLength) //For Weak indciator check
					{						
						if(splCharCount>=chkCond[1] && numCharCount>=chkCond[2])
						{
							passCondition=0;
							minReqSatisfied=true;
						}						
					}
					
					
					
					chkCond=fairPasswordConfig.split("|");
					ruleLength=minPasswordLength+parseInt(chkCond[0]);
					if(ruleLength<=fieldLength)//For Fair indciator check
					{
						if(splCharCount>=chkCond[1] && numCharCount>=chkCond[2] && minReqSatisfied)
						{
							passCondition=1;
						}
					}					

					
					chkCond=strongPasswordConfig.split("|");	
					ruleLength=minPasswordLength+parseInt(chkCond[0]);	
					if(ruleLength<=fieldLength)//For Strong indciator check
					{			
						if(splCharCount>=chkCond[1] && numCharCount>=chkCond[2] && minReqSatisfied)
						{							
							passCondition=2;	
						}
					}		
					
					chkCond=vStrongPasswordConfig.split("|");	
					ruleLength=minPasswordLength+parseInt(chkCond[0]);
					if(ruleLength<=fieldLength)//For very strong indciator check
					{			
						if(splCharCount>=chkCond[1] && numCharCount>=chkCond[2] && minReqSatisfied)
						{							
							passCondition=3;	
						}
					}						
						
					
				}
					
					var styles=["#ff0000","#ff4400","#ff7f00","#ffb900","#ffee00","#ffff00","#c1fd00","#84e600","#49ca00","#0aac01"];
					
					
					//This block will write the indicator text
					if(passCondition==0)
					{
						
						var prefixText=strengthDisElement.textContent.split(":")[0];						
						strengthDisElement.textContent=prefixText+": Weak";						
						var noInd=2*noOfBlocksForEachIndicator;
						var i=1;
						for(i=1;i<=noInd;i++) //This is to color the indicator block
						{
							var name=prefix+i;
							var disBlock=document.getElementById(name);							
							disBlock.style.background=styles[i-1];
						}	
						
						for(;i<=(noOfBlocksForEachIndicator*5);i++) //This part is to color the remaining blocks
						{
							var name=prefix+i;
							var disBlock=document.getElementById(name);							
							disBlock.style.background="#ffffff";//removing the colors from block, ie whitening
						}				
						
					}
					else if(passCondition==1)
					{
						var prefixText=strengthDisElement.textContent.split(":")[0];						
						strengthDisElement.textContent=prefixText+": Fair";
						var noInd=3*noOfBlocksForEachIndicator;
						var i=1;
						for(i=1;i<=noInd;i++)//This is to color the indicator blocks
						{
							var name=prefix+i;
							var disBlock=document.getElementById(name);							
							disBlock.style.background=styles[i-1];
						}	
						
						for(;i<=(noOfBlocksForEachIndicator*5);i++)//This part is to color the remaining blocks
						{
							var name=prefix+i;
							var disBlock=document.getElementById(name);							
							disBlock.style.background="#ffffff"; //removing the colors from block, ie whitening
						}
						
					}
					else if(passCondition==2)
					{
						var prefixText=strengthDisElement.textContent.split(":")[0];						
						strengthDisElement.textContent=prefixText+": Strong";
						var noInd=4*noOfBlocksForEachIndicator;
						var i=1;
						for(i=1;i<=noInd;i++)//This is to color the indicator blocks
						{
							var name=prefix+i;
							var disBlock=document.getElementById(name);							
							disBlock.style.background=styles[i-1];
						}
						for(;i<=(noOfBlocksForEachIndicator*5);i++)//This part is to color the remaining blocks
						{
							var name=prefix+i;
							var disBlock=document.getElementById(name);							
							disBlock.style.background="#ffffff";//removing the colors from block, ie whitening
						}
						
					}
					else if(passCondition==3)
					{
						var prefixText=strengthDisElement.textContent.split(":")[0];						
						strengthDisElement.textContent=prefixText+": Very strong";
						var noInd=5*noOfBlocksForEachIndicator;
						var i=1;
						for(i=1;i<=noInd;i++)//This is to color the indicator blocks
						{
							var name=prefix+i;
							var disBlock=document.getElementById(name);							
							disBlock.style.background=styles[i-1];
						}	
						
						for(;i<=(noOfBlocksForEachIndicator*5);i++)//This part is to color the remaining blocks
						{
							var name=prefix+i;
							var disBlock=document.getElementById(name);							
							disBlock.style.background="#ffffff";//removing the colors from block, ie whitening
						}										
					}
					else
					{
						var prefixText=strengthDisElement.textContent.split(":")[0];						
						strengthDisElement.textContent=prefixText+": Too short";
						var noInd=1*noOfBlocksForEachIndicator;
						var i=1;
						for(i=1;i<=noInd;i++)//This is to color the indicator blocks
						{
							var name=prefix+i;
							var disBlock=document.getElementById(name);							
							disBlock.style.background=styles[i-1];
						}
						
						for(;i<=(noOfBlocksForEachIndicator*5);i++)//This part is to color the remaining blocks
						{
							var name=prefix+i;
							var disBlock=document.getElementById(name);							
							disBlock.style.background="#ffffff";//removing the colors from block, ie whitening
						}
					}			
					
					var numRegExp1="[0-9]";
					var patt11 = new RegExp(numRegExp1);
					var divIndex=patt11.exec(prefix);										
					document.getElementById("StrengthIndicator"+divIndex).style.display="inline";
							
					return true;






}

function getRequiredDetails(formElement,disElement,disGraphElementPrefix,noOfElements)
{
		//This is the element from where events will be listened
		//if you get form reference here, make sure that you define another one element (passFieldElement)which will get the password field reference
		//as that is required for the focus event
		if(formElement&&formElement.length>0 && formElement.type!="password")
		{
			formField = document.getElementById(formElement); //either we can get entire form or only the password field
		}
		else if(formElement&&formElement.type=="password")
		{
			formField=formElement;
		}
		else
		{
			formField=document.getElementById("form");
		}
		//
		//passFieldElement=document.getElementById("");
	
		//This is the element where the strength indicator text will be shown
		if(disElement&&disElement.length>0)
		{
			strengthDisElement=document.getElementById(disElement);
		}
		else if(disElement)
		{
			strengthDisElement=disElement;
		}
		else
		{
			strengthDisElement=document.getElementById("IndText1");
		}
		
		
		prefix=disGraphElementPrefix;
		if(noOfElements&&noOfElements%5==0)
		{		 
		 noOfBlocksForEachIndicator=noOfElements/5;	 		
		}
		else
		{
		 noOfBlocksForEachIndicator=1;	
		}	

		
		
		//Get all the parameter details from the xml/page
		
		minPasswordLength=parseInt(document.getElementById("minPwdLength").value);
		weakPasswordConfig=document.getElementById("pwdWeak").value;
		fairPasswordConfig=document.getElementById("pwdFair").value;
		strongPasswordConfig=document.getElementById("pwdStrong").value;
		vStrongPasswordConfig=document.getElementById("pwdVStrong").value;
	
}

/**
*	This is the method we have call from HTML page
* 	Argument1: formElement -> This is the element from where events will be captured ie. checking password entered in this field
* 	If formElement is not provided, then form element "form" will be used as formElement
*	Argument2: disElement -> This is the element where the text should be displayed
*	If disElement is not provided, then span element "Indicator" will be used as disElement
*	Argument3: disGraphElementPrefix -> This is the prefix of the elements those will be used
*	as indicator blocks
*	Argument4: noOfElements -> This is the number which will give information about number of blocks
*	are there to be used as indicator blocks
*/
function check(formElement,disElement,disGraphElementPrefix,noOfElements)
{
		//var prev;

		getRequiredDetails(formElement,disElement,disGraphElementPrefix,noOfElements);

		
		
		//This is to handle the keydown event
		formField.onkeydown = function(e) {
			checkLength(e)
		};
		
		
		//This is to handle the keypress event
		//This will particularly handle shift key combinations
		formField.onkeyup = function(e) { 
			if (!e)
				e = event;
			if(e.keyCode==16)
			{
				shiftPressedDownButNotUp=false; 
			}			
			if(e.keyCode==20)
			{			
				capsLockPressedDownButNotUp=false;
			}
			
			if(shiftPressedDownButNotUp && e.keyCode!=16)
			{	
				shiftPressedDownButNotUp=false;
				checkLength(e);				
			}
			else if(capsLockPressedDownButNotUp && e.keyCode!=20)
			{
				capsLockPressedDownButNotUp=false;
				checkLength(e);
			}
			else if((!shiftPressedDownButNotUp && e.keyCode!=16)|| (!capsLockPressedDownButNotUp && e.keyCode!=20))
			{
				checkLength(e);
			}
			
		};
		
		var focusElement;
		if(focusElement)
		{
			focusElement=focusElement;
		}
		else
		{
			focusElement=formField;
		}
		
		
		//This is to handle the focus event
		/*focusElement.onfocus = function(e) {
		
			if (!e)
				e = event;			
			if(e.keyCode)
				checkLength(e);
		};*/
}