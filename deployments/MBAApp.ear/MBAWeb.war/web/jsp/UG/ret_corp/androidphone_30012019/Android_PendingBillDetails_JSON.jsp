<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{
					
					
"billerName":"<mba:out name="BILLER_NAME" object="cache"/>",
"billerNickName":"<mba:out name="BILLER_NICK_NAME" object="cache"/>",
"billID":"<mba:out name="BillId" object="cache"/>",
					

	
	<mba:set var="BilAmt" value="${BilAmtRq}"></mba:set>
	"billerAmount":"${fn:split(BilAmt, ' ')[0]}",
	
	"billerCurrency":"<mba:out name="BilAmtRqCur" object="cache"/>",
	"billAmount" :"<mba:out name="billamt" object="cache"/>",				
	"dueDate":"<mba:out name="DUE_DATE" object="cache"/>",
	"consumerCode":"<mba:out name="consumerCode" object="cache"/>",
	"minAmount":"<mba:out name="minAmount" object="cache"/>",
	"latePaymentAmount":"<mba:out name="latePaymentAmount" object="cache"/>",
	"billNumber":"<mba:out name="billNumber" object="cache"/>",
	
				
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"
}