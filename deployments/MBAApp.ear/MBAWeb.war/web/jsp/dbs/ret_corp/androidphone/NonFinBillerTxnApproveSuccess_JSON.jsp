<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>

<mba:set var="selectedTxn" value="${SELECTEDREGBILLTXNS}"></mba:set>

<mba:set var="txnRule" value="${TXNRULEDETAILS}"></mba:set>
<mba:set var="totalamount"  value="${selectedTxn.autoPayLimitAmount}" />
				
{	
	"message":"<mba:out name="SUCCESS_MESSAGE" object="cache"/>",
	"name":"<mba:out value="${selectedTxn.billerName}" />",
	"nickName":"<mba:out value="${selectedTxn.billerNickname}"/>",
	"requestType":"<mba:out value="${selectedTxn.requestType}"/>",
	"date":"<mba:out value="${selectedTxn.requestDate}"/>",
		
	"autoPayMode":"<mba:out value="${selectedTxn.autoPayRequired}"/>",
	"amount":"${fn:split(totalamount,'\\|')[1]}",
	"currency":"${fn:split(totalamount,'\\|')[0]}",
	"debitAccount":"<mba:out value="${selectedTxn.autoPayAccNumber}"/>",
	"initiatedBy":"<mba:out value="${selectedTxn.actionBy}"/>",
	"approvalRule":"<mba:out value="${txnRule.RULEDESCRIPTION}"/>",
		
			"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
			"mbParam":"<mba:mbparam/>"
			
			
}