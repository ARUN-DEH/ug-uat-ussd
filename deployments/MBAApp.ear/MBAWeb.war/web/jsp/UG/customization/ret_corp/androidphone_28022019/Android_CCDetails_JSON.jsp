<%@ include file="CommonInclude.jsp" %>

<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

{
<mba:choose>
<mba:when test="${empty(ValueObject4)}">
</mba:when>
<mba:otherwise>
<mba:forEach items="${ValueObject4}" var="cc" varStatus="ccPosition">
<mba:set var="creditAccount" value="${cm.cache['CREDIT_ACCOUNT']}"></mba:set>
<mba:set var="cardIndex" value="${ccPosition.index}"></mba:set>
<mba:choose>
<mba:when test="${creditAccount eq cardIndex}">
"creditCardNumber":"<mba:out value="${cc.cardNo}"  entity="CREDITCARDNO"/>",
<%-- "creditCardNickName":"<mba:out value="${cc.accountNickName}" />", --%>
"creditCardNickName":"<mba:out value="${cc.cardHolder}" />",
"cardHolder":"<mba:out value="${cc.cardHolder}" />",
"encodedCardNo":"<mba:out value="${cc.encodedCardNo}" />",
"amountDue":"<mba:out value="${cc.amountDue}" />",
"asOfDate":"<mba:out value="${cc.asOfDate}" />",
"ccAccountType":"<mba:out value="${cc.ccAccountType}" />",
"branchCode":"<mba:out value="${cc.branchCode}" />",
"primaryCreditCard":"<mba:out value="${cc.primaryCreditCard}" />",
"accountCategory":"<mba:out value="${cc.accountCategory}" />",
"totalCashLimit":"<mba:out value="${cc.totalCashLimit}" />",
"totalCreditLimit":"<mba:out value="${cc.totalCreditLimit}" />",
"availableCashLimit":"<mba:out value="${cc.availableCashLimit}" />",
"availableCreditLimit":"<mba:out value="${cc.availableCreditLimit}" />",
"lastBilledAmount":"<mba:out value="${cc.lastBilledAmount}" />",
"currency":"<mba:out value="${cc.currency}" />",
"accountIndex":"<mba:out value="${cc.accountIndex}" />",
"accId":"<mba:out value="${cc.accId}" />",
"accountNickName":"<mba:out value="${cc.accountNickName}" />",


<%-- "statementDate":"<mba:out value="${cc.statementDate}"/>",
"corpName":"<mba:out value="${cc.corpName}"/>",
"billingDate":"<mba:out value="${cc.statementDate}"/>", --%>
"creditCardDetails":"Credit Card Details",
"currencyCode":"${cc.currency}",
"totalOutstandingAmount":"${cc.amountDue}",
"dueDate":"<mba:out value="${cc.asOfDate}"/>",
<%-- "availableCashLimit":"<mba:out value="${cc.availableCashLimit}"/>",
"accountName":"<mba:out value="${cc.accountName}"/>", 
"status":"<mba:out value="${cc.status}"/>",
"cardIssuer":"<mba:out value="${cc.cardIssuer}"/>",
"lastBilledAmount":"<mba:out value="${cc.lastBilledAmount}"/>",
"lastBilledAmountFormatted":"<mba:out value="${cc.lastBilledAmountFormatted}"/>",
"totalCreditLimit":"<mba:out value="${cc.totalCreditLimit}"/>",
"totalCashLimit":"<mba:out value="${cc.totalCashLimit}"/>",
"purchases":"<mba:out value="${cc.purchases}"/>",
"previousBalances":"<mba:out value="${cc.previousBalances}"/>",
"cashAdvance":"<mba:out value="${cc.cashAdvance}"/>",
"paymentCredit":"<mba:out value="${cc.paymentCredit}"/>",
"latePaymentCharges":"<mba:out value="${cc.latePaymentCharges}"/>",
"serviceCharges":"<mba:out value="${cc.serviceCharges}"/>",
"rewardPointsClosingBalance":"<mba:out value="${cc.rewardPoints}"/>",
"minAmtDue":"<mba:out value="${cc.minAmtDue}"/>",
"minAmtDueFormatted":"<mba:out value="${cc.minAmtDueFormatted}"/>",
"totalOutstandingAmount":"${cc.totalAmountDue}", 
"totalOutstandingAmountFormatted":"${cc.totalAmountDueFormatted}",
"cardType":"<mba:out value="${cc.cardType}"/>",
"cardtypeIndicator":"<mba:out value="${cc.cardtypeIndicator}"/>",
"dueDate":"<mba:out value="${cc.dueDate}"/>",
"availableCreditLimit":"<mba:out value="${cc.availableCreditLimit}"/>",
"availableCreditLimitFormatted":"<mba:out value="${cc.availableCreditLimitFormatted}"/>",
"rewardPoints":"<mba:out value="${cc.rewardPoints}"/>",
"earnedPoints":"<mba:out value="${cc.earnedPoints}"/>",
"redeemedPoints":"<mba:out value="${cc.redeemedPoints}"/>",
"index":"${index}",--%>
</mba:when>
<mba:otherwise>
</mba:otherwise>
</mba:choose>
</mba:forEach>
</mba:otherwise>
</mba:choose>
"currencyList":[
<mba:forEach items="${CURRENCY_CODE}" var="crnCocd" varStatus="position">
	{
		"currencyCode":"${crnCocd.code}"
	}${!position.last ? ',' : ''}
</mba:forEach>
],
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
"mbParam":"<mba:mbparam/>"
}