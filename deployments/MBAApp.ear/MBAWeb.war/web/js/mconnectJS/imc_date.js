function fncheckDate(selDate,dateFrom,dateTo){  

  if(dateTo == "NA"){
    var dateTo = "31/12/2213";
  } else {
    var dateTo = dateTo;
  }
  
   var result = fnvalidateDate(dateFrom, dateTo);
   
   if(result) {
	 seld = selDate.split("/");
	 ad1 = dateFrom.split("/");
	 ad2 = dateTo.split("/");		

	 fromDay = ad1[0];
	 fromMonth = ad1[1];
	 fromYear = ad1[2];
	 
	 afterDay = ad2[0];
	 afterMonth = ad2[1];
	 afterYear = ad2[2];

	 selDay = seld[0];
	 selMonth = seld[1];
	 selYear = seld[2];

	var validBefore = new Date(fromYear, fromMonth, fromDay);  
	var validAfter   = new Date(afterYear, afterMonth, afterDay);
	var check = new Date(selYear, selMonth, selDay);

	if (check >= validBefore && check <= validAfter){
	  return true;
	} else {
	  return false;
	} 
  } else {
   return true;
  }
}

function fnvalidateDate(dateFrom, dateTo){ 

  var dateformat = /^(0?[1-9]|[12][0-9]|3[01])[\/](0?[1-9]|1[012])[\/]\d{4}$/;
  
  if(dateFrom.match(dateformat) && dateTo.match(dateformat))  
  {  
     var fdate = dateFrom.split('/'); 
	 var tdate = dateTo.split('/'); 

	 var fdd  = parseInt(fdate[0]);  
     var fmm = parseInt(fdate[1]);  
     var fyy = parseInt(fdate[2]); 
	 
	 var tdd  = parseInt(tdate[0]);  
     var tmm = parseInt(tdate[1]);  
     var tyy = parseInt(tdate[2]);
	 
	 fdate = new Date(fyy, fmm, fdd);
	 tdate = new Date(tyy, tmm, tdd);
	  
     var ListofDays = [31,28,31,30,31,30,31,31,30,31,30,31]; 
	 if (fmm==1 || fmm>2)  
	  {  
		  if (fdd>ListofDays[fmm-1]){
		  return false;  
		  }  
	  }
	  
	  if (tmm==1 || tmm>2)  
	  {  
		  if (tdd>ListofDays[tmm-1]){
		  return false;  
		  }  
	  }
	  
	  if (fmm==2){  
		  var lyear = false;  
		  if ( (!(fyy % 4) && fyy % 100) || !(fyy % 400))  {  
		   lyear = true;  
		  } 
		  
		  if ((lyear==false) && (fdd>=29)){
		   return false;  
		  }
		  
		  if ((lyear==true) && (fdd>29)){ 
		   return false;  
		  }  
	  }  
	  
	  if (tmm==2){  
		  var lyear = false;  
		  if ( (!(tyy % 4) && tyy % 100) || !(tyy % 400))  {  
		   lyear = true;  
		  } 
		  
		  if ((lyear==false) && (tdd>=29)){
		   return false;  
		  }
		  
		  if ((lyear==true) && (tdd>29)){ 
		   return false;  
		  }  
	  } 

		if (tdate <= fdate) {	
			return false;
		}
	  
     return true;

  } else {
    return false;
  }

}