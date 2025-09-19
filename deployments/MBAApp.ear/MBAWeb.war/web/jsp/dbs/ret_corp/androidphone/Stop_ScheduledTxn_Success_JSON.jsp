<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{
<mba:cget var="checkSingleRec" name="FrequencyType"/>
				
				<mba:choose>
				<mba:when test="${checkSingleRec eq 'R'}">
						<mba:cget var="transactionsList" name="RecurringTxnListREC"/>
				</mba:when>
				<mba:otherwise>
						<mba:cget var="transactionsList" name="ScheduledTxnListREC"/>
				</mba:otherwise>
				</mba:choose>
				
				<mba:cget var="TxnIndex" name="SELECTED_TXN"/>
	
				<mba:set var="txnRecord" value="${transactionsList[TxnIndex]}"/>
				
				<mba:choose>
							<mba:set var="destAccount"  value="${txnRecord.destinationAccountId}" />
							<mba:when test="${fn:contains(destAccount,'|')}">
							"toAccount":"<mba:out value="${fn:split(destAccount,'|')[0]}" entity="ACCOUNTID" />",
							"nickName":"",
							</mba:when>
							<mba:otherwise>
							"nickName":"<mba:out value="${txnRecord.destinationDetail}"/>",
							"toAccount":"",
							</mba:otherwise>
							</mba:choose>
							"fromAccount":"<mba:out value="${txnRecord.initiatorsAccountId}" entity="ACCOUNTID" />",
							"txnDate":"<mba:out value="${txnRecord.transactionDate}"/>",
							"txnAmount":"<mba:out value="${txnRecord.totalAmount}"/>",
							"txnCurrency":"<mba:out value="${txnRecord.transactionCurrency}"/>",
							"txnStatus":"<mba:out value="${txnRecord.transactionStatusDescription}"/>",
							"txnReferenceId":"<mba:out value="${txnRecord.referenceId}"/>",
"message":"<mba:out name="SUCCESS_MESSAGE" object="cache"/>",
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
"mbParam":"<mba:mbparam/>"
	}