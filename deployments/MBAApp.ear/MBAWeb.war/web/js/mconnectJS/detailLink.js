function disableInputItems(){
	var inputs=document.getElementsByTagName('input');
	for(i=0;i<inputs.length;i++){
    		inputs[i].disabled=true;
	} 
}

function get_radio_value(name) {
	var index = 0;
	var inputs = document.getElementsByName(name);
	for (var i = 0; i < inputs.length; i++) {
		if (inputs[i].checked) {
			index = i;
		}
	}
	return index;
}

function formSubmit(actionVal)
{
	var radios = document.getElementsByTagName('input');
	var value;
	var idName;
	var id = 0;
	var selectedRows = "";
	var temp;
	var isFirst = "true";
	var idArr = new Array();
	for (var i = 0; i < radios.length; i++) {
		if ((radios[i].type == 'radio') || (radios[i].type == 'checkbox')){
       		idValue = radios[i].name;
	   	id = get_radio_value(idValue);	   	
	   	if(isFirst == "true"){
	   		idArr.push(idValue);
	   		if (typeof(id) != "undefined"){
		   		temp = idValue + "_" + id;
				selectedRows = temp;
			}
			isFirst = "false";
		}
	   	var idIsPresent = "false";
	   	for (j=0;j<idArr.length;j++)
		{
		  if(idArr[j].toString() == (idValue)){
		  	idIsPresent = "true";   		
		  }	
	      	}
	      	
	      	if(idIsPresent != "true"){
	      		idArr.push(idValue);
	      		if (typeof(id) != "undefined"){
				temp = idValue + "_" + id;
				if(selectedRows != ""){
					selectedRows = selectedRows + "$" + temp;
				}else{
					selectedRows = temp;
				}
			}
		}

	      }//if
    	}//for
	if (selectedRows != ""){
		actionVal = actionVal + "&selectedRow="+selectedRows;
	}
    	var myform = document.getElementById("form");
	myform.action = myform.action + actionVal;
			
	myform.submit();
	return true;
}