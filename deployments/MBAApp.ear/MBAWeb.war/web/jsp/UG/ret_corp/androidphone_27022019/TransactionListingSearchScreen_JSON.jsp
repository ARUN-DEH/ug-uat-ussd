<%@ include file="CommonInclude.jsp" %>
{									
"currencyList":[
<mba:forEach items="${CURRENCY_CODE}" var="crnCocd" varStatus="position">
	{
		"currencyCode":"${crnCocd.code}"
	}${!position.last ? ',' : ''}
</mba:forEach>
],

"frequencyList":[
<mba:forEach items="${FREQUENCY_CODE}" var="freqCocd" varStatus="position">
	{
		"freqCode":"${freqCocd.code}",
		"freqDescription":"${freqCocd.description}"
		
	}${!position.last ? ',' : ''}
</mba:forEach>
],
								
"statusList":[
<mba:forEach items="${STATUS_CODE}" var="statusCocd" varStatus="position">
{
		"statusCode":"${statusCocd.code}",
		"statusDescription":"${statusCocd.description}"
		
}${!position.last ? ',' : ''}	
 </mba:forEach>
],


"transactionTypeList":[

{   "txnType":"All",
    "description":"All"
},	
  
<mba:forEach items="${TXN_LIST}" var="txnTypeCocd" varStatus="position">
{
		
		"txnType":"${txnTypeCocd.code}",
		"description":"${txnTypeCocd.description}"
		
		
}${!position.last ? ',' : ''}
 </mba:forEach>
],

"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
"mbParam":"<mba:mbparam/>"
}
