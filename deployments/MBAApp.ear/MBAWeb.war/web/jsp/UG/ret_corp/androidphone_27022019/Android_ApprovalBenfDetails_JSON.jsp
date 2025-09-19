<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>

<mba:set var="selectedTxn" value="${SELECTEDREGBENFTXNS}"></mba:set>

<mba:set var="txnRule" value="${TXNRULEDETAILS}"></mba:set>
				
{	
	
	"name":"<mba:out value="${selectedTxn.cptyName}" />",
	"nickName":"<mba:out value="${selectedTxn.cptyNickname}"/>",
	"requestType":"<mba:out value="${selectedTxn.funcCode}"/>",
	"date":"<mba:out value="${selectedTxn.creationTime}"/>",
	"status":"Pending for my approval",
	"benfAccountNumber":"<mba:out value="${selectedTxn.benfAccountNumber}"/>",
	"routingNumber":"<mba:out value="${selectedTxn.routingNumber}"/>",
	"date":"<mba:out value="${selectedTxn.creationTime}"/>",
	
	"initiatedBy":"<mba:out value="${selectedTxn.actionBy}"/>",
	"approvalRule":"<mba:out value="${txnRule.RULEDESCRIPTION}"/>",
	"followsHierarchy":"<mba:out value="${txnRule.ISHIERARCHICAL}"/>",
	"approvalHistory":"<mba:out value="${APPROVEDAPPROVERIDS}"/>",
	
			"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
			"mbParam":"<mba:mbparam/>"
			
			
}