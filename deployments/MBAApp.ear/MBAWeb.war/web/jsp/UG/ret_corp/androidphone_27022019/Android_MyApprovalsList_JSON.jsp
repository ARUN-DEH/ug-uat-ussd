<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{
	"approvalsFTList": [
		<mba:choose>
			<mba:when test="${empty(APPROVALTXNS)}">
			</mba:when>
			<mba:otherwise>
			<mba:forEach items="${APPROVALTXNS}" var="txn" varStatus="position">
			{
			<mba:set var="totalamount"  value="${txn.amount}" />
				"txnName":"<mba:out value="${txn.txnName}"/>",
				"orderByDate":"<mba:out value="${txn.txnDate}"/>",
				"txnType":"<mba:out value="${txn.transType}"/>",
				"txnReferenceId":"<mba:out value="${txn.refId}"/>",
				"txnIndex":"<mba:out value="${position.index}"/>",
				"requestedBy":"<mba:out value="${txn.requestedBy}"/>",
				"txnDate":"<mba:out value="${txn.txnDate}"/>",
				"requestedDate":"<mba:out value="${txn.requestDate}"/>",
				"requestDateTime":"<mba:out value="${txn.requestDateTime}"/>",
				"frequencyType":"<mba:out value="${txn.freqType}"/>",
				"approvalReason":"<mba:out value="${txn.approvalReasonDesc}"/>",
				"transStatusCode":"<mba:out value="${txn.status}"/>",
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
				"txnName":"Payment",
				"txnType":"<mba:out value="${txn.transType}"/>",
				"txnReferenceId":"<mba:out value="${txn.refId}"/>",
				"orderByDate":"<mba:out value="${txn.txnDate}"/>",
				"txnIndex":"<mba:out value="${position.index}"/>",
				"requestedBy":"<mba:out value="${txn.requestedBy}"/>",
				"txnDate":"<mba:out value="${txn.txnDate}"/>",
				"requestedDate":"<mba:out value="${txn.requestDate}"/>",
				"requestDateTime":"<mba:out value="${txn.requestDateTime}"/>",
				"frequencyType":"<mba:out value="${txn.freqType}"/>",
				"approvalReason":"<mba:out value="${txn.approvalReasonDesc}"/>",
				"transStatusCode":"<mba:out value="${txn.status}"/>",
				"txnAmount":"${fn:split(totalamount,'\\|')[1]}",
				"txnCurrency":"<mba:out value="${txn.currency}"/>"
			
			}${position.last?'':','}
			</mba:forEach>
			</mba:otherwise>
		</mba:choose>
		],
		
		"approvalsIBPList": [
		<mba:choose>
			<mba:when test="${empty(APPROVALTXNSIBP)}">
			</mba:when>
			<mba:otherwise>
			<mba:forEach items="${APPROVALTXNSIBP}" var="txn" varStatus="position">
			{
			<mba:set var="totalamount"  value="${txn.amount}" />
				"txnName":"Bill Payment",
				"txnType":"<mba:out value="${txn.transType}"/>",
				"txnReferenceId":"<mba:out value="${txn.refId}"/>",
				"txnIndex":"<mba:out value="${position.index}"/>",
				"orderByDate":"<mba:out value="${txn.txnDate}"/>",
				"requestedBy":"<mba:out value="${txn.requestedBy}"/>",
				"txnDate":"<mba:out value="${txn.txnDate}"/>",
				"requestedDate":"<mba:out value="${txn.requestDate}"/>",
				"requestDateTime":"<mba:out value="${txn.requestDateTime}"/>",
				"frequencyType":"<mba:out value="${txn.freqType}"/>",
				"approvalReason":"<mba:out value="${txn.approvalReasonDesc}"/>",
				"transStatusCode":"<mba:out value="${txn.status}"/>",
				"txnAmount":"${fn:split(totalamount,'\\|')[1]}",
				"txnCurrency":"<mba:out value="${txn.currency}"/>"
			
			}${position.last?'':','}
			</mba:forEach>
			</mba:otherwise>
		</mba:choose>
		],
		
		"approvalsCCPList": [
		<mba:choose>
			<mba:when test="${empty(APPROVALTXNSCCP)}">
			</mba:when>
			<mba:otherwise>
			<mba:forEach items="${APPROVALTXNSCCP}" var="txn" varStatus="position">
			{
			<mba:set var="totalamount"  value="${txn.amount}" />
				"txnName":"Card Payment",
				"txnType":"<mba:out value="${txn.transType}"/>",
				"txnReferenceId":"<mba:out value="${txn.refId}"/>",
				"txnIndex":"<mba:out value="${position.index}"/>",
				"orderByDate":"<mba:out value="${txn.txnDate}"/>",
				"requestedBy":"<mba:out value="${txn.requestedBy}"/>",
				"txnDate":"<mba:out value="${txn.txnDate}"/>",
				"requestedDate":"<mba:out value="${txn.requestDate}"/>",
				"requestDateTime":"<mba:out value="${txn.requestDateTime}"/>",
				"frequencyType":"<mba:out value="${txn.freqType}"/>",
				"approvalReason":"<mba:out value="${txn.approvalReasonDesc}"/>",
				"transStatusCode":"<mba:out value="${txn.status}"/>",
				"txnAmount":"${fn:split(totalamount,'\\|')[1]}",
				"txnCurrency":"<mba:out value="${txn.currency}"/>"
			
			}${position.last?'':','}
			</mba:forEach>
			</mba:otherwise>
		</mba:choose>
		],
		"approvalsLAPList": [
		<mba:choose>
			<mba:when test="${empty(APPROVALTXNSLAP)}">
			</mba:when>
			<mba:otherwise>
			<mba:forEach items="${APPROVALTXNSLAP}" var="txn" varStatus="position">
			{
			<mba:set var="totalamount"  value="${txn.amount}" />
				"txnName":"Loan Repayment",
				"txnType":"<mba:out value="${txn.transType}"/>",
				"txnReferenceId":"<mba:out value="${txn.refId}"/>",
				"txnIndex":"<mba:out value="${position.index}"/>",
				"orderByDate":"<mba:out value="${txn.txnDate}"/>",
				"requestedBy":"<mba:out value="${txn.requestedBy}"/>",
				"txnDate":"<mba:out value="${txn.txnDate}"/>",
				"requestedDate":"<mba:out value="${txn.requestDate}"/>",
				"requestDateTime":"<mba:out value="${txn.requestDateTime}"/>",
				"frequencyType":"<mba:out value="${txn.freqType}"/>",
				"approvalReason":"<mba:out value="${txn.approvalReasonDesc}"/>",
				"transStatusCode":"<mba:out value="${txn.status}"/>",
				"txnAmount":"${fn:split(totalamount,'\\|')[1]}",
				"txnCurrency":"<mba:out value="${txn.currency}"/>"
			
			}${position.last?'':','}
			</mba:forEach>
			</mba:otherwise>
		</mba:choose>
		],
		"approvalsPABList": [
		<mba:choose>
			<mba:when test="${empty(APPROVALTXNSPAB)}">
			</mba:when>
			<mba:otherwise>
			<mba:forEach items="${APPROVALTXNSPAB}" var="txn" varStatus="position">
			{
			<mba:set var="totalamount"  value="${txn.amount}" />
				"txnName":"Adhoc Bill Payment",
				"txnType":"<mba:out value="${txn.transType}"/>",
				"txnReferenceId":"<mba:out value="${txn.refId}"/>",
				"txnIndex":"<mba:out value="${position.index}"/>",
				"requestedBy":"<mba:out value="${txn.requestedBy}"/>",
				"txnDate":"<mba:out value="${txn.txnDate}"/>",
				"orderByDate":"<mba:out value="${txn.txnDate}"/>",
				"requestedDate":"<mba:out value="${txn.requestDate}"/>",
				"requestDateTime":"<mba:out value="${txn.requestDateTime}"/>",
				"frequencyType":"<mba:out value="${txn.freqType}"/>",
				"approvalReason":"<mba:out value="${txn.approvalReasonDesc}"/>",
				"transStatusCode":"<mba:out value="${txn.status}"/>",
				"txnAmount":"${fn:split(totalamount,'\\|')[1]}",
				"txnCurrency":"<mba:out value="${txn.currency}"/>"
			
			}${position.last?'':','}
			</mba:forEach>
			</mba:otherwise>
		</mba:choose>
		],
		"approvalsBPRList": [
		<mba:choose>
			<mba:when test="${empty(APPROVALTXNSBPR)}">
			</mba:when>
			<mba:otherwise>
			<mba:forEach items="${APPROVALTXNSBPR}" var="txn" varStatus="position">
			{
			<mba:set var="totalamount"  value="${txn.amount}" />
				"txnName":"Presented Bill",
				"txnType":"<mba:out value="${txn.transType}"/>",
				"txnReferenceId":"<mba:out value="${txn.refId}"/>",
				"txnIndex":"<mba:out value="${position.index}"/>",
				"requestedBy":"<mba:out value="${txn.requestedBy}"/>",
				"txnDate":"<mba:out value="${txn.txnDate}"/>",
				"orderByDate":"<mba:out value="${txn.txnDate}"/>",
				"requestedDate":"<mba:out value="${txn.requestDate}"/>",
				"requestDateTime":"<mba:out value="${txn.requestDateTime}"/>",
				"frequencyType":"<mba:out value="${txn.freqType}"/>",
				"approvalReason":"<mba:out value="${txn.approvalReasonDesc}"/>",
				"transStatusCode":"<mba:out value="${txn.status}"/>",
				"txnAmount":"${fn:split(totalamount,'\\|')[1]}",
				"txnCurrency":"<mba:out value="${txn.currency}"/>"
			
			}${position.last?'':','}
			</mba:forEach>
			</mba:otherwise>
		</mba:choose>
		],
		"approvalsBillerList": [
		<mba:choose>
			<mba:when test="${empty(REGBILLTXNS)}">
			</mba:when>
			<mba:otherwise>
			<mba:forEach items="${REGBILLTXNS}" var="bill" varStatus="position">
			{
				"txnName":"<mba:out value="${bill.billerName}"/>",
				"txnNickName":"<mba:out value="${bill.billerNickname}"/>",
				"txnType":"BIL",
				"requestType":"<mba:out value="${bill.requestType}"/>",
				"subscriptionId":"<mba:out value="${bill.subscriptionId}"/>",
				"txnIndex":"<mba:out value="${position.index}"/>",
				"orderByDate":"<mba:out value="${bill.requestDate}"/>",
				"transStatusCode":"<mba:out value="${bill.approvalStatus}"/>",
				"approvalReason":"<mba:out value="${bill.actionDesc}"/>",
				"requestedBy":"<mba:out value="${bill.actionBy}"/>",
				"requestedDate":"<mba:out value="${bill.requestDate}"/>",
				"txnDate":"<mba:out value="${bill.requestDate}"/>",
				"requestDateTime":"<mba:out value="${bill.requestDateTime}"/>"
			
			}${position.last?'':','}
			</mba:forEach>
			</mba:otherwise>
		</mba:choose>
		],
		
		"approvalsBeneficiaryList": [
		<mba:choose>
			<mba:when test="${empty(REGCPTYTXNS)}">
			</mba:when>
			<mba:otherwise>
			<mba:forEach items="${REGCPTYTXNS}" var="benf" varStatus="position">
			{
				"txnName":"<mba:out value="${benf.cptyNickname}"/>",
				"txnType":"CPT",
				"requestType":"<mba:out value="${benf.funcCode}"/>",
				"approvalReason":"<mba:out value="${benf.funcCodeDesc}"/>",
				"counterPartyId":"<mba:out value="${benf.cptyId}"/>",
				"txnIndex":"<mba:out value="${position.index}"/>",
				"transStatusCode":"<mba:out value="${benf.approvalStatus}"/>",
				"benfNetwork":"<mba:out value="${benf.network}"/>",
				"orderByDate":"<mba:out value="${benf.creationTime}"/>",
				"requestedBy":"<mba:out value="${benf.actionBy}"/>",
				"requestedDate":"<mba:out value="${benf.creationTime}"/>",
				"txnDate":"<mba:out value="${benf.creationTime}"/>",
				"requestDateTime":"<mba:out value="${benf.creationDateTime}"/>"
			
			}${position.last?'':','}
			</mba:forEach>
			</mba:otherwise>
		</mba:choose>
		],
		
		"approvalsSRList":[
		<mba:choose>
			<mba:when test="${empty(SRAPPROVALTXNS)}">
			</mba:when>
			<mba:otherwise>
			<mba:forEach items="${SRAPPROVALTXNS}" var="sr" varStatus="position">
			{
				"txnName":"<mba:out value="${sr.REQUESTENTITYTYPE}"/>",
				"txnType":"SR",
				"transStatusCode":"PMA",
				"txnSubType":"<mba:out value="${sr.SERVICEREQUEST}"/>",
				"requestSerialNumber":"<mba:out value="${sr.REQUESTSERIALNUMBER}"/>",
				"requestAccount":"<mba:out value="${sr.REQUESTACCOUNT}"/>",
				"orderByDate":"<mba:out value="${sr.dateMilliseconds}"/>",
				"txnIndex":"<mba:out value="${position.index}"/>",
				"requestedBy":"<mba:out value="${sr.REQUESTSUBMITTEDBY}"/>",
				"requestedDate":"<mba:out value="${sr.REQUESTSUBMISSIONDATE}"/>",
				"requestDateTime":"<mba:out value="${sr.REQUESTSUBMISSIONDATE}"/>",
				"nature":"<mba:out value="${sr.REQUESTNATURE}"/>",
				"txnDate":"<mba:out value="${sr.REQUESTSUBMISSIONDATE}"/>"
			
			}${position.last?'':','}
			</mba:forEach>
			</mba:otherwise>
		</mba:choose>
		],
				
		"approvalsStatusList":[
			{
						"textToDisplay":"Pending for Corporate Approval",
						"codeToSend":"PCA"
			},
				
			{
						"textToDisplay":"Pending for My Approval",
						"codeToSend":"PMA"
			},
			{
						"textToDisplay":"ALL",
						"codeToSend":"ALL"
			}

		],
		
			"message":"",
			"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
			"userType":"<mba:out name="USER_TYPE" object="cache" scope="session"/>",
			"mbParam":"<mba:mbparam/>"
			
			
}