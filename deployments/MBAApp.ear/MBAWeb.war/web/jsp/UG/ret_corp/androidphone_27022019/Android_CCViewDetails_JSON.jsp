<%@ include file="CommonInclude.jsp" %>
{	
				
<mba:set var="cc" value="${ValueObject5}"/>



"creditCardNumber":"<mba:out value="${cc.cardNo}"  entity="ACCOUNTID"/>",

"creditCardNickName":"<mba:out value="${cc.accountNickName}" />",											

"statementDate":"<mba:out value="${cc.statementDate}"/>",

"corpName":"<mba:out value="${cc.corpName}"/>",

"billingDate":"<mba:out value="${cc.statementDate}"/>",

"creditCardDetails":"Credit Card Details",									


"accountName":"<mba:out value="${cc.accountName}"/>",


"status":"<mba:out value="${cc.status}"/>",


"cardIssuer":"<mba:out value="${cc.cardIssuer}"/>",


"lastBilledAmount":"<mba:out value="${cc.lastBilledAmount}"/>",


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
											
"totalOutstandingAmount":"${ValueObject5.totalAmountDue}", 
"currencyCode":"${ValueObject5.currencyCode}",


	"cardType":"<mba:out value="${cc.cardType}"/>",
	"cardtypeIndicator":"<mba:out value="${cc.cardtypeIndicator}"/>",


"dueDate":"<mba:out value="${cc.dueDate}"/>",


"availableCreditLimit":"<mba:out value="${cc.availableCreditLimit}"/>",


"availableCashLimit":"<mba:out value="${cc.availableCashLimit}"/>",


"rewardPoints":"<mba:out value="${cc.rewardPoints}"/>",

"index":"${index}",

"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}
