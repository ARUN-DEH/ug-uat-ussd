var request;
var url;

function focusSearchKeyword()
{
	var form;
	var searchKeyWord;
	form = document.form[0];    
	if(form){
		searchKeyword = form.SearchKeyword;           
		if(searchKeyword){            
			searchKeyword.focus();
		} else {
            searchKeyword = document.getElementById('Search ');
            if(searchKeyword) {                
                searchKeyword.focus();
            }
        }
	}
}

function focusSearchResult()
{
	var form;
	var searchResult;
	searchResult = document.getElementById('SearchResultId1');
	if(searchResult) {
		searchResult.focus();
	}
}

function init() {
	if (window.XMLHttpRequest) {
		request = new XMLHttpRequest();
	} else if (window.ActiveXObject) {
		request = new ActiveXObject("Microsoft.XMLHTTP");
	}
	var url = "call.do";
	request.open("POST", url, true);
	request.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
}

function trackCall(number,businessID) {
	init();
	request.onreadystatechange = callTrackHandler;
	request.send("telNumber=" + number + "&businessID=" + businessID);
}

function callTrackHandler(){
}