<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>

<mba:set var="selectedTxn" value="${SELECTEDREGBILLTXNS}"></mba:set>

<mba:set var="txnRule" value="${TXNRULEDETAILS}"></mba:set>
<mba:set var="totalamount"  value="${selectedTxn.autoPayLimitAmount}" />
				
{	
	
	"name":"<mba:out value="${selectedTxn.billerName}" />",
	"nickName":"<mba:out value="${selectedTxn.billerNickname}"/>",
	"requestType":"<mba:out value="${selectedTxn.requestType}"/>",
	"date":"<mba:out value="${selectedTxn.requestDate}"/>",
	"status":"Pending for my approval",
	
	"autoPayRequired":"<mba:out value="${selectedTxn.autoPayRequired}"/>",
	"autoPayMode":"<mba:out value="${selectedTxn.autoPayMode}"/>",
	"limitAmount":"<mba:out value="${selectedTxn.autoPayLimitAmount}"/>",
	"amount":"${fn:split(totalamount,'\\|')[1]}",
	"currency":"${fn:split(totalamount,'\\|')[0]}",
	"debitAccount":"<mba:out value="${selectedTxn.autoPayAccNumber}"/>",
	"initiatedBy":"<mba:out value="${selectedTxn.actionBy}"/>",
	"approvalRule":"<mba:out value="${txnRule.RULEDESCRIPTION}"/>",
	"followsHierarchy":"<mba:out value="${txnRule.ISHIERARCHICAL}"/>",
	"approvalHistory":"<mba:out value="${APPROVEDAPPROVERIDS}"/>",
	
			"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
			"mbParam":"<mba:mbparam/>"
			
			
}