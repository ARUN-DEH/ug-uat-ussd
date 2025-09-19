<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>

<mba:set var="selectedTxn" value="${SELECTEDREGBENFTXNS}"></mba:set>

<mba:set var="txnRule" value="${TXNRULEDETAILS}"></mba:set>
				
{	
	"message":"<mba:out name="SUCCESS_MESSAGE" object="cache"/>",
	"name":"<mba:out value="${selectedTxn.cptyName}" />",
	"nickName":"<mba:out value="${selectedTxn.cptyNickname}"/>",
	"requestType":"<mba:out value="${selectedTxn.funcCode}"/>",
	"date":"<mba:out value="${selectedTxn.creationTime}"/>",
		
	"initiatedBy":"<mba:out value="${selectedTxn.actionBy}"/>",
	"approvalRule":"<mba:out value="${txnRule.RULEDESCRIPTION}"/>",
		
			"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
			"mbParam":"<mba:mbparam/>"
			
			
}