<%@ include file="CommonInclude.jsp" %>

<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

{
<mba:choose>
<mba:when test="${empty(ValueObject5)}">
</mba:when>
<mba:otherwise>
<mba:forEach items="${ValueObject5}" var="InMcc" varStatus="InMccPosition">
<mba:set var="InMPrepaidAccount" value="${cm.cache['CREDIT_ACCOUNT']}"></mba:set>
<mba:set var="cardIndex" value="${InMccPosition.index}"></mba:set>
<mba:choose>
<mba:when test="${InMPrepaidAccount eq cardIndex}">
"InMPrepaidCardNumber":"<mba:out value="${InMcc.cardNo}"  entity="PREPAIDCARDNO"/>",
"InMPrepaidCardNickName":"<mba:out value="${InMcc.cardHolder}" />",
"cardHolder":"<mba:out value="${InMcc.cardHolder}" />",
"encodedCardNo":"<mba:out value="${InMcc.encodedCardNo}" />",
"amountDue":"<mba:out value="${InMcc.amountDue}" />",
"asOfDate":"<mba:out value="${InMcc.asOfDate}" />",
"ccAccountType":"<mba:out value="${InMcc.ccAccountType}" />",
"branchCode":"<mba:out value="${InMcc.branchCode}" />",
"primaryInMPrepaidCard":"<mba:out value="${InMcc.primaryCreditCard}" />",
"accountCategory":"<mba:out value="${InMcc.accountCategory}" />",
"totalCashLimit":"<mba:out value="${InMcc.totalCashLimit}" />",
"totalInMPrepaidLimit":"<mba:out value="${InMcc.totalCreditLimit}" />",
"availableCashLimit":"<mba:out value="${InMcc.availableCashLimit}" />",
"availableInMPrepaidLimit":"<mba:out value="${InMcc.availableCashLimit}" />",
"lastBilledAmount":"<mba:out value="${InMcc.lastBilledAmount}" />",
"currency":"<mba:out value="${InMcc.currency}" />",
"accountIndex":"<mba:out value="${InMcc.accountIndex}" />",
"accId":"<mba:out value="${InMcc.accId}" />",
"accountNickName":"<mba:out value="${InMcc.accountNickName}" />",

"InMPrepaidCardDetails":"Prepaid Card Details",
"currencyCode":"${InMcc.currency}",
"totalOutstandingAmount":"${InMcc.amountDue}",
"dueDate":"<mba:out value="${InMcc.asOfDate}"/>"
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