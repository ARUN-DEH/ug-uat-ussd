<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{
				<mba:set var="counter" value="0" />
     			<mba:set var="ownAccountRecurringTxnListRECSize" value="${fn:length(ownAccountRecurringTxnListREC)}" />
				<mba:set var="creditCardPaymentRecurringTxnListRECSize" value="${fn:length(creditCardPaymentRecurringTxnListREC)}" />
				<mba:set var="billerRecurringTxnListRECSize" value="${fn:length(billerRecurringTxnListREC)}" />
				<mba:set var="beneficiaryRecurringTxnListRECSize" value="${fn:length(beneficiaryRecurringTxnListREC)}" />
				<mba:set var="adhocBillerRecurringTxnListRECSize" value="${fn:length(adhocBillerRecurringTxnListREC)}" />
				<mba:set var="adhocBeneficiaryRecurringTxnListRECSize" value="${fn:length(adhocBeneficiaryRecurringTxnListREC)}" />
				<mba:set var="ArraySize" value="${ownAccountRecurringTxnListRECSize + creditCardPaymentRecurringTxnListRECSize + billerRecurringTxnListRECSize
				+beneficiaryRecurringTxnListRECSize + adhocBillerRecurringTxnListRECSize + adhocBeneficiaryRecurringTxnListRECSize}" />
				
	"scheduleList":[
				<mba:forEach items="${ownAccountRecurringTxnListREC}" var="txnRecords" varStatus="position">
				{
							"toAccount":"<mba:out value="${txnRecords.destinationDetail}"/> - <mba:out value="${txnRecords.destinationAccountId}" entity="ACCOUNTID"/>",
							"billBeneficiaryName":"",
							"fromAccount":"<mba:out value="${txnRecords.initiatorsAccountId}" entity="ACCOUNTID" />",
							"transDate":"<mba:out value="${txnRecords.transactionDateInMilli}"/>",
							"transAmount":"<mba:out value="${txnRecords.totalAmount}"/>",
							"txnCurrency":"<mba:out value="${txnRecords.transactionCurrency}"/>",
							"transStatusDesc":"<mba:out value="${txnRecords.transactionStatusDescription}"/>",
							"referenceID":"<mba:out value="${txnRecords.referenceId}"/>",
							"txnFrequency":"Future Dated",
							"index":"<mba:out value="${txnRecords.index}"/>",
							"type": "SL",
							"existingFreqType":"R",
							"transactionDate":"${txnRecords.transactionDate}",
							"destinationAccountCardNum":"<mba:out value="${txnRecords.destinationAccountId}" entity="ACCOUNTID"/>",
							"destDetail":"<mba:out value="${txnRecords.destinationDetail}"/>",
							"frequencyType":"<mba:out value="${txnRecords.recurringFrequency}"/>",
							"txnType":"<mba:out value="${txnRecords.txnTypeDesc}"/>",
							"txnTypeCode":"<mba:out value="${txnRecords.transactionType}"/>",
							"destinationEntityType":"<mba:out value="${txnRecords.destinationEntityType}"/>",
							"billerLogo":"",
							"consumerCode" : ""
							<mba:set var="counter" value="${counter + 1}" />
				}${counter eq ArraySize ? '' : ','}
				</mba:forEach>
				
				<mba:forEach items="${creditCardPaymentRecurringTxnListREC}" var="txnRecords" varStatus="position">
				{
							"toAccount":"<mba:out value="${txnRecords.destinationDetail}"/>",
							"billBeneficiaryName":"",
							"fromAccount":"<mba:out value="${txnRecords.initiatorsAccountId}" entity="ACCOUNTID" />",
							"transDate":"<mba:out value="${txnRecords.transactionDateInMilli}"/>",
							"transAmount":"<mba:out value="${txnRecords.totalAmount}"/>",
							"txnCurrency":"<mba:out value="${txnRecords.transactionCurrency}"/>",
							"transStatusDesc":"<mba:out value="${txnRecords.transactionStatusDescription}"/>",
							"referenceID":"<mba:out value="${txnRecords.referenceId}"/>",
							"txnFrequency":"Future Dated",
							"index":"<mba:out value="${txnRecords.index}"/>",
							"type": "CC",
							"existingFreqType":"R",
							"transactionDate":"${txnRecords.transactionDate}",
							"destinationAccountCardNum":"<mba:out value="${txnRecords.destinationAccountId}" entity="CREDITCARDNO"/>",
							"destDetail":"<mba:out value="${txnRecords.destinationDetail}"/>",
							"frequencyType":"<mba:out value="${txnRecords.recurringFrequency}"/>",
							"txnType":"<mba:out value="${txnRecords.txnTypeDesc}"/>",
							"txnTypeCode":"<mba:out value="${txnRecords.transactionType}"/>",
							"destinationEntityType":"<mba:out value="${txnRecords.destinationEntityType}"/>",
							"billerLogo":"",
							"consumerCode" : ""
							<mba:set var="counter" value="${counter + 1}" />
				}${counter eq ArraySize ? '' : ','}
				</mba:forEach>
				
				<mba:forEach items="${billerRecurringTxnListREC}" var="txnRecords" varStatus="position">
				{
							"toAccount":"",
							"billBeneficiaryName":"<mba:out value="${txnRecords.destinationDetail}"/>",
							"fromAccount":"<mba:out value="${txnRecords.initiatorsAccountId}" entity="ACCOUNTID" />",
							"transDate":"<mba:out value="${txnRecords.transactionDateInMilli}"/>",
							"transAmount":"<mba:out value="${txnRecords.totalAmount}"/>",
							"txnCurrency":"<mba:out value="${txnRecords.transactionCurrency}"/>",
							"transStatusDesc":"<mba:out value="${txnRecords.transactionStatusDescription}"/>",
							"referenceID":"<mba:out value="${txnRecords.referenceId}"/>",
							"txnFrequency":"Future Dated",
							"index":"<mba:out value="${txnRecords.index}"/>",
							"type": "BL",
							"existingFreqType":"R",
							"transactionDate":"${txnRecords.transactionDate}",
							"destinationAccountCardNum":"<mba:out value="${txnRecords.destinationAccountId}" entity="ACCOUNTID"/>",
							"destDetail":"<mba:out value="${txnRecords.destinationDetail}"/>",
							"frequencyType":"<mba:out value="${txnRecords.recurringFrequency}"/>",
							"txnType":"<mba:out value="${txnRecords.txnTypeDesc}"/>",
							"txnTypeCode":"<mba:out value="${txnRecords.transactionType}"/>",
							"destinationEntityType":"<mba:out value="${txnRecords.destinationEntityType}"/>",
							"billerLogo":"<mba:out value="${txnRecords.billerLogo}"/>",
							"consumerCode" : ""
							<mba:set var="counter" value="${counter + 1}" />
				}${counter eq ArraySize ? '' : ','}
				</mba:forEach>
				
				<mba:forEach items="${beneficiaryRecurringTxnListREC}" var="txnRecords" varStatus="position">
				{
							"toAccount":"",
							"billBeneficiaryName":"<mba:out value="${txnRecords.destinationDetail}"/>",
							"fromAccount":"<mba:out value="${txnRecords.initiatorsAccountId}" entity="ACCOUNTID" />",
							"transDate":"<mba:out value="${txnRecords.transactionDateInMilli}"/>",
							"transAmount":"<mba:out value="${txnRecords.totalAmount}"/>",
							"txnCurrency":"<mba:out value="${txnRecords.transactionCurrency}"/>",
							"transStatusDesc":"<mba:out value="${txnRecords.transactionStatusDescription}"/>",
							"referenceID":"<mba:out value="${txnRecords.referenceId}"/>",
							"txnFrequency":"Future Dated",
							"index":"<mba:out value="${txnRecords.index}"/>",
							"type": "BN",
							"existingFreqType":"R",
							"transactionDate":"${txnRecords.transactionDate}",
							"destinationAccountCardNum":"<mba:out value="${txnRecords.destinationAccountId}" entity="ACCOUNTID"/>",
							"destDetail":"<mba:out value="${txnRecords.destinationDetail}"/>",
							"frequencyType":"<mba:out value="${txnRecords.recurringFrequency}"/>",
							"txnType":"<mba:out value="${txnRecords.txnTypeDesc}"/>",
							"txnTypeCode":"<mba:out value="${txnRecords.transactionType}"/>",
							"destinationEntityType":"<mba:out value="${txnRecords.destinationEntityType}"/>",
							"billerLogo":"",
							"consumerCode" : ""
							<mba:set var="counter" value="${counter + 1}" />
				}${counter eq ArraySize ? '' : ','}
				</mba:forEach>
				
				<mba:forEach items="${adhocBillerRecurringTxnListREC}" var="txnRecords" varStatus="position">
				{
							"toAccount":"",
							"billBeneficiaryName":"<mba:out value="${txnRecords.destinationDetail}"/>",
							"fromAccount":"<mba:out value="${txnRecords.initiatorsAccountId}" entity="ACCOUNTID" />",
							"transDate":"<mba:out value="${txnRecords.transactionDateInMilli}"/>",
							"transAmount":"<mba:out value="${txnRecords.totalAmount}"/>",
							"txnCurrency":"<mba:out value="${txnRecords.transactionCurrency}"/>",
							"transStatusDesc":"<mba:out value="${txnRecords.transactionStatusDescription}"/>",
							"referenceID":"<mba:out value="${txnRecords.referenceId}"/>",
							"txnFrequency":"Future Dated",
							"index":"<mba:out value="${txnRecords.index}"/>",
							"type": "ABL",
							"existingFreqType":"R",
							"transactionDate":"${txnRecords.transactionDate}",
							"destinationAccountCardNum":"<mba:out value="${txnRecords.destinationAccountId}" entity="ACCOUNTID"/>",
							"destDetail":"<mba:out value="${txnRecords.destinationDetail}"/>",
							"frequencyType":"<mba:out value="${txnRecords.recurringFrequency}"/>",
							"txnType":"<mba:out value="${txnRecords.txnTypeDesc}"/>",
							"txnTypeCode":"<mba:out value="${txnRecords.transactionType}"/>",
							"destinationEntityType":"<mba:out value="${txnRecords.destinationEntityType}"/>",
							"billerLogo":"<mba:out value="${txnRecords.billerLogo}"/>",
							"consumerCode" : ""
							<mba:set var="counter" value="${counter + 1}" />
				}${counter eq ArraySize ? '' : ','}
				</mba:forEach>
				
				<mba:forEach items="${adhocBeneficiaryRecurringTxnListREC}" var="txnRecords" varStatus="position">
				{
							"toAccount":"",
							"billBeneficiaryName":"<mba:out value="${txnRecords.destinationDetail}"/>",
							"fromAccount":"<mba:out value="${txnRecords.initiatorsAccountId}" entity="ACCOUNTID" />",
							"transDate":"<mba:out value="${txnRecords.transactionDateInMilli}"/>",
							"transAmount":"<mba:out value="${txnRecords.totalAmount}"/>",
							"txnCurrency":"<mba:out value="${txnRecords.transactionCurrency}"/>",
							"transStatusDesc":"<mba:out value="${txnRecords.transactionStatusDescription}"/>",
							"referenceID":"<mba:out value="${txnRecords.referenceId}"/>",
							"txnFrequency":"Future Dated",
							"index":"<mba:out value="${txnRecords.index}"/>",
							"type": "ABN",
							"existingFreqType":"R",
							"transactionDate":"${txnRecords.transactionDate}",
							"destinationAccountCardNum":"<mba:out value="${txnRecords.destinationAccountId}" entity="ACCOUNTID"/>",
							"destDetail":"<mba:out value="${txnRecords.destinationDetail}"/>",
							"frequencyType":"<mba:out value="${txnRecords.recurringFrequency}"/>",
							"txnType":"<mba:out value="${txnRecords.txnTypeDesc}"/>",
							"txnTypeCode":"<mba:out value="${txnRecords.transactionType}"/>",
							"destinationEntityType":"<mba:out value="${txnRecords.destinationEntityType}"/>",
							"billerLogo":"",
							"consumerCode" : ""
							<mba:set var="counter" value="${counter + 1}" />
				}${counter eq ArraySize ? '' : ','}
				</mba:forEach>
				],
	"userDateFormat":"<mba:out name="USER_DATE_FORMAT" object="cache" scope="session"/>",
	"ServerDate":"${SERVER_BUSINESS_DATE}",	
	"fromDate":"<mba:out name="FROM_DATE_IN_MILLI" object="cache"/>",	
	"toDate":"<mba:out name="TO_DATE_IN_MILLI" object="cache"/>",			
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
	}