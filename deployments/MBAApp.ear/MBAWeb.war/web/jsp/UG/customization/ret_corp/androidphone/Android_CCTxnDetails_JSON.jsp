
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>


<mba:set var="index" value="${CREDIT_ACCOUNT}"/>

{
"creditCardNo":"<mba:out name="CREDIT_ACCOUNT" object="cache"/>",
"currency":"",
"amountDue":"<mba:out name="CCD_TOTAL_AMOUNT_DUE" object="cache"/>",
"minAmtDue":"<mba:out name="CCD_MINIMUM_AMOUNT_DUE" object="cache"/>",
"dueDate":"",
"accountNickName":"<mba:out name="CCD_ACCT_NAME" object="cache"/>",
"availableCashLimit":"<mba:out name="CCD_AVAILABLE_CASH_LIMIT" object="cache"/>",
"rewardPoints": "",
"earnedPoint": "",
"redeemedPoints":"",
"corpName": "<mba:out name="CCD_AVAILABLE_CASH_LIMIT" object="cache"/>",
"cardtypeIndicator": "<mba:out name="CCD_CARD_TYPE" object="cache"/>",
"totalOutstandingAmount": "<mba:out name="CCD_TOTAL_CREDIT_LIMIT" object="cache"/>",
"creditCardDetails": "<mba:out name="CCD_PRODUCT_TYPE" object="cache"/>",                       
"previousBalances": "<mba:out name="CCD_PREVIOUS_BALANCE" object="cache"/>",
"statusCode": 200,
"lastBilledAmount": "<mba:out name="CCD_LAST_BILLED_AMOUNT" object="cache"/>",
"availableCreditLimit": "<mba:out name="CCD_AVAILABLE_CREDIT_LIMIT" object="cache"/>",
"totalCreditLimit": "<mba:out name="CCD_TOTAL_CREDIT_LIMIT" object="cache"/>",
"isSuccessful": true,
"cardIssuer": "<mba:out name="CCD_CARD_NETWORK" object="cache"/>",
"currencyCode": "", 
"rewardPointsClosingBalance": "", 
"creditCardNumber": "<mba:out name="CREDIT_ACCOUNT" object="cache" entity="CREDITCARDNO" />",
"purchases": "",
"serviceCharges": "",
"paymentCredit": "",
"status": "<mba:out name="CCD_CARD_STATUS" object="cache"  />",                        
"billingDate": "<mba:out name="CCD_BILLING_DATE" object="cache"  />",
"cardType": "<mba:out name="CCD_PRODUCT_TYPE" object="cache"/>", 
"totalCashLimit": "<mba:out name="CCD_TOTAL_CASH_LIMIT" object="cache"/>", 
"latePaymentCharges": "",
"accountName": "<mba:out name="CCD_ACCT_NAME" object="cache"/>",                        
"cashAdvance": "",
"statusReason": "OK",
"maxDateRangeForTransHistory":"<mba:out value="${MaxDateRangeTransHistory}"/>",
"ccTxnDetailsList":[  
      <mba:forEach items="${CREDIT_CARD_DETAILS_STATEMENT}" var="ccTxnDetails" varStatus="loop">

      <mba:choose>
      
      <mba:when test='${loop.last}'>
 {
				"txnDate":"<mba:out value="${ccTxnDetails.txnDate}"/>",
				"valueDate":"<mba:out value="${ccTxnDetails.valueDate}"/>",
				"date":"<mba:out value="${ccTxnDetails.txnDate}"/>",
				"dateTime":"<mba:out value="${ccTxnDetails.txnDate}"/>",
				"txnNo":"<mba:out value="${ccTxnDetails.txnNo}"/>",
				"referenceID":"<mba:out value="${ccTxnDetails.txnNo}"/>",
				"amountType":"<mba:out value="${ccTxnDetails.txnTypeDesc}"/>",
				"txnTypeDesc":"<mba:out name="CREDIT_CARD_TYPE_DESCRIPTION" object="cache"/>",
				"txnTypeDescCode":"<mba:out value="${ccTxnDetails.txnTypeDesc}"/>",
                "remarks":"<mba:out value="${ccTxnDetails.txnRemarks}"/>",
				"originalAmt":"<mba:out value="${ccTxnDetails.originalAmt}"/>",
				"amount":"<mba:out value="${ccTxnDetails.originalAmt}"/>",
				"billingAmount":"<mba:out value="${ccTxnDetails.billingAmount}"/>",
				"index":"<mba:out value="${loop.index}"/>"
							
     }
	</mba:when>

<mba:otherwise>
 {
				"txnDate":"<mba:out value="${ccTxnDetails.txnDate}"/>",
				"valueDate":"<mba:out value="${ccTxnDetails.valueDate}"/>",
				"date":"<mba:out value="${ccTxnDetails.txnDate}"/>",
				"dateTime":"<mba:out value="${ccTxnDetails.txnDate}"/>",
				"txnNo":"<mba:out value="${ccTxnDetails.txnNo}"/>",
				"referenceID":"<mba:out value="${ccTxnDetails.txnNo}"/>",
				"amountType":"<mba:out value="${ccTxnDetails.txnTypeDesc}"/>",
				"txnTypeDesc":"<mba:out name="CREDIT_CARD_TYPE_DESCRIPTION" object="cache"/>",
				"txnTypeDescCode":"<mba:out value="${ccTxnDetails.txnTypeDesc}"/>",
                "remarks":"<mba:out value="${ccTxnDetails.txnRemarks}"/>",
				"originalAmt":"<mba:out value="${ccTxnDetails.originalAmt}"/>",
				"amount":"<mba:out value="${ccTxnDetails.originalAmt}"/>",
				"billingAmount":"<mba:out value="${ccTxnDetails.billingAmount}"/>",
				"index":"<mba:out value="${loop.index}"/>"
							
     },

</mba:otherwise>
	
	</mba:choose>
  </mba:forEach>
  ],
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}