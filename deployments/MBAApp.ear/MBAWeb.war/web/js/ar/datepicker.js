/********************************************************
 File : datepicker.js
 Description : Calendar control for Pocker PC
 Version 1.0
*********************************************************/


////////////////////////////////////////////////////////////////////////////////////
// the function to be called from the application
// textName:  Name of the TextBox where the date is to be populated
// divName :  Name of the div element where the calendar will be shown
function date_picker(textName,divName,dateformat,dayIndex,monthIndex,yearIndex,monthFormat,yearFormat,dateSeparator)
{	
	var date = new Date();
	write_calendar(date,textName,divName,dateformat,dayIndex,monthIndex,yearIndex,monthFormat,yearFormat,dateSeparator);
}

////////////////////////////////////////////////////////////////////////////////////
// get number of days for this month
function returnDays(date)
{
	var year = date.getFullYear();
	var month = date.getMonth();
	var days = 31;

	if( month == 3 || month == 5 || month == 8 || month == 10 ){
			days = 30;
	}
	else if(month == 1){
		days = 28;

		if(year % 4 == 0){
			days = 29;
			if(year % 100 == 0){
				days = 28;

				if(year % 400 == 0){
					days = 29;
				}
			}
		}
	}

	return(days);
}

////////////////////////////////////////////////////////////////////////////////////
// Return last month
function returnLastMonth(date)
{
	var year = date.getFullYear();
	var month = date.getMonth();
	var dt = new Date();

	month --;

	if(month == -1){
		month = 11;
		year --;
	}

	dt.setYear(year);
	dt.setDate(1);
	dt.setMonth(month);

	return dt;
}

////////////////////////////////////////////////////////////////////////////////////
// Return next month
function returnNextMonth(date)
{
	var year = date.getFullYear();
	var month = date.getMonth();
	var dt = new Date();

	month ++;

	if(month == 12){
		month = 0;
		year ++;
	}

	dt.setYear(year);
	dt.setDate(1);
	dt.setMonth(month);

	return dt;
}

////////////////////////////////////////////////////////////////////////////////////
// Return month Name
function return_month_name(date)
{
/*	var month = new Array('January', 'February', 'March', 'April', 'May', 'June', 
				'July', 'August', 'September', 'October', 'November', 'December');*/
	var month = new Array('????? ??????','????','????','?????','????','??????','????','??','?????','????? ?????','????? ??????','????? ?????'); 	

	
	return month[date.getMonth()];
}
////////////////////////////////////////////////////////////////////////////////////
// Return date value
function return_date_value(date)
{
	var Values= new Array('??','??','??','??','??','??','??','??','??','??','??','??','??','??','??','??','??','??','??','??','??','??','??','??','??','??','??','??','??','??','??'); 	
	return Values[date-1];
}

////////////////////////////////////////////////////////////////////////////////////
// Return month value
function return_month_value(month)
{
	var Values= new Array('??','??','??','??','??','??','??','??','??','??','??','??'); 	
	return Values[month-1];
}

////////////////////////////////////////////////////////////////////////////////////
// Return year value
function return_year_value(year,yIndex)
{
	var Values= new Array('?','?', '?', '?', '?', '?','?','?','?','?'); 	
	var yearVal = "";	
	var yearStr =""+year;
	for(var i=0;i!=yIndex;i++)
	{
		var index = parseInt(yearStr.charAt(i));
yearVal += Values[index];

	}
	
	return yearVal;
}

////////////////////////////////////////////////////////////////////////////////////
// Return month Name
function return_month_code(date)
{
/*	var month = new Array('Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',	'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec');*/
	var month = new Array('????? ??????','????','????','?????','????','??????','????','??','?????','????? ?????','????? ??????','????? ?????'); 	
	
	return month[date.getMonth()];
}


////////////////////////////////////////////////////////////////////////////////////
// Set the values in the text box
function setto(date,textName,divName)
{	
/*	curr_time = document.all['txtTime'].value;
	var curr_hrs = curr_time.substring(0,curr_time.indexOf(':'));
	var time1 = curr_time.substring(curr_time.indexOf(':')+1);
	var curr_mins = time1.substring(0,time1.indexOf(':'));
	var curr_secs = time1.substring(time1.indexOf(':')+1);
	if(isNaN(curr_hrs)|| isNaN(curr_mins) || isNaN(curr_secs) || curr_hrs<0 || curr_hrs >23 || curr_mins < 0 || curr_mins > 59 || curr_secs < 0 || curr_secs > 59)
	{
		alert('Invalid Time');
		var d = new Date();
		var time = '';
		time += d.getHours();
		time += ':' + d.getMinutes();
		time += ':' + d.getSeconds();
		document.all['txtTime'].value = time;
	}
	else
	{
		document.all[textName].value = date + '  ' + curr_time;		
		document.all[divName].innerHTML = "";
	}*/	

	if (document.all) {
		document.all[textName].value = date;
		document.all[divName].innerHTML = "";		
		document.all[divName].style.display= "none";
	}
	else {
		document.getElementById(textName).value = date;		
		document.getElementById(divName).innerHTML = "";
		document.getElementById(divName).style.display= "none";		
	}
}

////////////////////////////////////////////////////////////////////////////////////
// Create the calendar
function write_calendar(date,textName,divName,dateformat,dayIndex,monthIndex,yearIndex,monthFormat,yearFormat,dateSeparator)
{
	var nb_days_last_month = 0;
	var cnt_days = 0;
	var days_month = 0;
	var str = new String();
	var style = new String();
	var next_month = new Date();
	var last_month = new Date();
	var today = new Date();

	var date = new Date(date);
	var last_year = new Date(date);
	var next_year = new Date(date);
	
	date.setDate(1);								// set the date to the first of the month
	next_month = returnNextMonth(date);				// get the next month
	last_month = returnLastMonth(date);				// get the previous month
	nb_days_last_month = returnDays(last_month);	// get number of days to be displayed from the last month
	cnt_days = -date.getDay()+1;					// meter of days, leaves Sunday the beginning of the month
	days_month = returnDays(date);					// No of days in selected month
	str = '';
	next_year.setYear(date.getFullYear() + 1);		// previous year
	last_year.setYear(date.getFullYear() - 1);		// following year

	str += '<table cellspacing="0" cellpadding="0" border="1" width="100%" bgcolor="white">';
	str += '<tr>';

			// previous year
	str += ' <td colspan="1" align="left"><a href="' + "javascript:write_calendar('" + eval(last_year) + "','"+textName+"','"+divName+"','"+dateformat+"','"+dayIndex+"','"+monthIndex+"','"+yearIndex+"','"+monthFormat+"','"+yearFormat+"','"+dateSeparator+"')" + ';"><--</a></td>';
			// previous month
	str += ' <td colspan="1" align="left"><a href="' + "javascript:write_calendar('" + eval(last_month) +"','"+textName+"','"+divName+"','"+dateformat+"','"+dayIndex+"','"+monthIndex+"','"+yearIndex+"','"+monthFormat+"','"+yearFormat+"','"+dateSeparator+"')" + '"><-</a></td>';

	// the name of the month and year
	str += ' <td colspan="3" align="center">' 
	str += return_month_name(date) + ' ' + return_year_value(date.getFullYear(),4);
	str += ' </td>';
	
	// next month
	str += ' <td colspan="1" align="right"><a href="' + "javascript:write_calendar('" + eval(next_month) +"','"+textName+"','"+divName+ "','"+dateformat+"','"+dayIndex+"','"+monthIndex+"','"+yearIndex+"','"+monthFormat+"','"+yearFormat+"','"+dateSeparator+"')" + '">-></a></td>';
	
		
	// following year
	str += ' <td colspan="1" align="right"><a href="' + "javascript:write_calendar('" + eval(next_year) +"','"+textName+"','"+divName+ "','"+dateformat+"','"+dayIndex+"','"+monthIndex+"','"+yearIndex+"','"+monthFormat+"','"+yearFormat+"','"+dateSeparator+"')" + '">--></a></td>';
	str += '</tr>';
	
	// for the every day of the month
	var cnt_weeks = 0;

	while(cnt_weeks < 6){
		cnt_weeks ++;
	
		str += ' <tr>';

		for(var cnt = 0; cnt < 7; cnt++){
				
			// next month 
			if (cnt_days > days_month) {
			
			//		day = cnt_days - days_month;
			//		month = next_month.getMonth() + 1;
			//		year = next_month.getFullYear();
			
			//		style = "font-size:10px;";
			}
			// previous month
			else 
				if (cnt_days < 1) {
					str += '  <td width="14%">';
					str += '	<span style="' + style + '">&nbsp;</span>';
					str += '  </td>';
				//		day = cnt_days + nb_days_last_month;
				//		month = last_month.getMonth() + 1;
				//		year = last_month.getFullYear();
				
				//style = "font-size:10px;";
				
				}
				// current month 
				else {
					var d1 = new Date();
					var d2 = new Date();
					
					d1.setMonth(date.getMonth());
					d1.setYear(date.getFullYear());
					d1.setDate(cnt_days);
					
					day = cnt_days;
					month = date.getMonth() + 1;
					year = date.getFullYear();
					
					// if day is today 
					if (d1.getFullYear() == d2.getFullYear() && d1.getMonth() == d2.getMonth() && d1.getDate() == d2.getDate()) {
						style = "font-size:18px;font-color:red";
					}
					else {
						style = "font-size:12px;";
					}
					var monthStr = "";
					if (monthFormat == 'mm') {						
						monthStr = return_month_value(month);
					}
					else if(monthFormat == 'mmm') {						
						monthStr = return_month_code(d1);
					}
					else if(monthFormat == 'month') {						
						monthStr = return_month_name(d1);
					}
					var yearStr = year;
					var yearLen =4;
					if (yearFormat == 'yy') {			
						yearStr = year%100;
						if(yearStr<10)
						{
							yearStr = '0'+yearStr;
						}						
						yearLen=2;
					}
				
				if (dayIndex == '1') {
					dstr = return_date_value(day);				
				}
				else if(monthIndex =='1'){
					dstr = monthStr;
				}
				else if(yearIndex =='1'){
					dstr = return_year_value(yearStr,yearLen);
				}
				
				dstr += dateSeparator;
				if (dayIndex == '2') {
					dstr += return_date_value(day);				
				}
				else if(monthIndex =='2'){
					dstr += monthStr;
				}
				else if(yearIndex =='2'){
					dstr += return_year_value(yearStr,yearLen);
				}
				
				if (dayIndex == '3') {
					dstr += dateSeparator;
					dstr += return_date_value(day);				
				}
				else if(monthIndex =='3'){
					dstr += dateSeparator;
					dstr += monthStr;
				}
				else if(yearIndex =='3'){
					dstr += dateSeparator;
					dstr += return_year_value(yearStr,yearLen);
				}				

					
				// write the date in the table cell
				str += '  <td width="14%">';
				str += '	<span style="' + style + '">';
				str += '	<a href="javascript:setto(\'' +  dstr  + '\',\'' +  textName  + '\',\'' +  divName  + '\')">';
				str += return_date_value(day);
				str += '	</a>';
				str += '	</font>';
				str += '  </td>';
			}
			
			cnt_days ++;
		}
		str += ' </tr>';
	}
/*
	var d = new Date()

	var time = ''

	// get current time
	time += d.getHours()
	time += ':' + d.getMinutes()
	time += ':' + d.getSeconds()

	//write the time in the text box
	str += '<tr>'
	str += '<td colspan = \'7\'><input type=\'text\' value = \''+time+'\' name =\'txtTime\'>'
	str += '</table>';
*/
	if (document.all) {
		document.all[divName].innerHTML = str;
		document.all[divName].style.display = "block";
	}
	else {
		document.getElementById(divName).innerHTML = str;
		document.getElementById(divName).style.display = "block";
	}
}
