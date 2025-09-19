<%@ include file="CommonInclude.jsp" %>
{	
	"exchangeRate": "${EXCHANGE_RATE}",					
	"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
	"varCur": "${VAR_CUR}",	
	"fixCur": "${FIX_CUR}",	
	"varCurCode": "${VAR_CUR_CODE}",	
	"fixCurCode": "${FIX_CUR_CODE}",
	"finalMessage": "${FINAL_MESSAGE}",
	"convrtedValue": "Expected Credit Amount ${exchangeRateCurrency}: ${convrtedValue}",
	"convrtedValueFX":"${convrtedValue}",
	"exchangeRateCurrency": "${exchangeRateCurrency}",
	"mbParam": "<mba:mbparam />"
}