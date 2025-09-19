<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{
	"approvalsTotalCount":"<mba:out name="approvalsCountT" object="cache" scope="session"/>",
	
	"approvalsFTList": [
		<mba:choose>
			<mba:when test="${empty(APPROVALTXNSXFR)}">
			</mba:when>
			<mba:otherwise>
			<mba:forEach items="${APPROVALTXNSXFR}" var="txn" varStatus="position">
			{
			<mba:set var="totalamount"  value="${txn.amount}" />
				"txnName":"Funds Transfer",
				"txnType":"<mba:out value="${txn.transType}"/>",
				"txnReferenceId":"<mba:out value="${txn.refId}"/>",
				"txnIndex":"<mba:out value="${position.index}"/>",
				"requestedBy":"<mba:out value="${txn.requestedBy}"/>",
				"txnDate":"<mba:out value="${txn.txnDate}"/>",
				"txnAmount":"${fn:split(totalamount,'\\|')[1]}",
				"txnCurrency":"<mba:out value="${txn.currency}"/>"
			
			}${position.last?'':','}
			</mba:forEach>
			</mba:otherwise>
		</mba:choose>
		],
		
		"approvalsPaymentList": [
		<mba:choose>
			<mba:when test="${empty(APPROVALTXNSPMT)}">
			</mba:when>
			<mba:otherwise>
			<mba:forEach items="${APPROVALTXNSPMT}" var="txn" varStatus="position">
			{
			<mba:set var="totalamount"  value="${txn.amount}" />
				"txnName":"Move Money",
				"txnType":"<mba:out value="${txn.transType}"/>",
				"txnReferenceId":"<mba:out value="${txn.refId}"/>",
				"txnIndex":"<mba:out value="${position.index}"/>",
				"requestedBy":"<mba:out value="${txn.requestedBy}"/>",
				"txnDate":"<mba:out value="${txn.txnDate}"/>",
				"txnAmount":"${fn:split(totalamount,'\\|')[1]}",
				"txnCurrency":"<mba:out value="${txn.currency}"/>"
			
			}${position.last?'':','}
			</mba:forEach>
			</mba:otherwise>
		</mba:choose>
		],
		
			"message":"",
			"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
			"userType":"<mba:out name="USER_TYPE" object="cache" scope="session"/>",
			"mbParam":"<mba:mbparam/>"
			
			
}