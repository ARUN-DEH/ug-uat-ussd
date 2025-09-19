<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<%@ taglib prefix="mfn"  uri="/mbafns.tld"  %>
{
				<mba:set var="counter" value="0" />
     			<mba:set var="ownAccountScheduledTxnListRECSize" value="${fn:length(ownAccountScheduledTxnListREC)}" />
				<mba:set var="creditCardPaymentScheduledTxnListRECSize" value="${fn:length(creditCardPaymentScheduledTxnListREC)}" />
				<mba:set var="billerScheduledTxnListRECSize" value="${fn:length(billerScheduledTxnListREC)}" />
				<mba:set var="beneficiaryScheduledTxnListRECSize" value="${fn:length(beneficiaryScheduledTxnListREC)}" />
				<mba:set var="adhocBillerScheduledTxnListRECSize" value="${fn:length(adhocBillerScheduledTxnListREC)}" />
				<mba:set var="adhocBeneficiaryScheduledTxnListRECSize" value="${fn:length(adhocBeneficiaryScheduledTxnListREC)}" />
				<mba:set var="ArraySize" value="${ownAccountScheduledTxnListRECSize + creditCardPaymentScheduledTxnListRECSize + billerScheduledTxnListRECSize
				+beneficiaryScheduledTxnListRECSize + adhocBillerScheduledTxnListRECSize + adhocBeneficiaryScheduledTxnListRECSize}" />

		<mba:set var="frequencyDesc" value="${mfn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'MDMF','O')}" />

	"scheduleList":[
				<mba:forEach items="${ownAccountScheduledTxnListREC}" var="txnRecords" varStatus="position">
				{
							"toAccount":"<mba:out value="${txnRecords.destinationDetail}"/>",
							"billBeneficiaryName":"",
							"fromAccount":"<mba:out value="${txnRecords.initiatorsAccountId}" entity="ACCOUNTID" />",
							"transDate":"<mba:out value="${txnRecords.transactionDateInMilli}"/>",
							"transAmount":"<mba:out value="${txnRecords.totalAmount}"/>",
							"txnCurrency":"<mba:out value="${txnRecords.transactionCurrency}"/>",
							"transStatusDesc":"<mba:out value="${txnRecords.transactionStatusDescription}"/>",
							"referenceID":"<mba:out value="${txnRecords.referenceId}"/>",
							"txnFrequency":"${frequencyDesc}",
							"index":"<mba:out value="${txnRecords.index}"/>",
							"type": "SL",
							"existingFreqType":"O",
							"transactionDate":"${txnRecords.transactionDate}",
							"destinationAccountCardNum":"<mba:out value="${txnRecords.destinationAccountId}" entity="ACCOUNTID"/>",
							"destDetail":"<mba:out value="${txnRecords.destinationDetail}"/>",
							"frequencyType":"<mba:out value="${frequencyDesc}"/>",
							"txnType":"<mba:out value="${txnRecords.txnTypeDesc}"/>",
							"txnTypeCode":"<mba:out value="${txnRecords.transactionType}"/>",
							"destinationEntityType":"<mba:out value="${txnRecords.destinationEntityType}"/>",
							"billerLogo":"",
							"consumerCode" : ""
							<mba:set var="counter" value="${counter + 1}" />
				}${counter eq ArraySize ? '' : ','}
				</mba:forEach>
			
				<mba:forEach items="${creditCardPaymentScheduledTxnListREC}" var="txnRecords" varStatus="position">
				{
			
							"toAccount":"<mba:out value="${txnRecords.destinationDetail}"/>",
							"billBeneficiaryName":"",
							"fromAccount":"<mba:out value="${txnRecords.initiatorsAccountId}" entity="ACCOUNTID" />",
							"transDate":"<mba:out value="${txnRecords.transactionDateInMilli}"/>",
							"transAmount":"<mba:out value="${txnRecords.totalAmount}"/>",
							"txnCurrency":"<mba:out value="${txnRecords.transactionCurrency}"/>",
							"transStatusDesc":"<mba:out value="${txnRecords.transactionStatusDescription}"/>",
							"referenceID":"<mba:out value="${txnRecords.referenceId}"/>",
							"txnFrequency":"${frequencyDesc}",
							"index":"<mba:out value="${txnRecords.index}"/>",
							"type": "CC",
							"existingFreqType":"O",
							"transactionDate":"${txnRecords.transactionDate}",
							"destinationAccountCardNum":"<mba:out value="${txnRecords.destinationAccountId}" entity="CREDITCARDNO"/>",
							"destDetail":"<mba:out value="${txnRecords.destinationDetail}"/>",
							"frequencyType":"<mba:out value="${frequencyDesc}"/>",
							"txnType":"<mba:out value="${txnRecords.txnTypeDesc}"/>",
							"txnTypeCode":"<mba:out value="${txnRecords.transactionType}"/>",
							"destinationEntityType":"<mba:out value="${txnRecords.destinationEntityType}"/>",
							"billerLogo":"",
							"consumerCode" : ""
							<mba:set var="counter" value="${counter + 1}" />
				}${counter eq ArraySize ? '' : ','}
			
				</mba:forEach>
				
				<mba:forEach items="${billerScheduledTxnListREC}" var="txnRecords" varStatus="position">
				{
			
							"toAccount":"",
							"billBeneficiaryName":"<mba:out value="${txnRecords.destinationDetail}"/>",
							"fromAccount":"<mba:out value="${txnRecords.initiatorsAccountId}" entity="ACCOUNTID" />",
							"transDate":"<mba:out value="${txnRecords.transactionDateInMilli}"/>",
							"transAmount":"<mba:out value="${txnRecords.totalAmount}"/>",
							"txnCurrency":"<mba:out value="${txnRecords.transactionCurrency}"/>",
							"transStatusDesc":"<mba:out value="${txnRecords.transactionStatusDescription}"/>",
							"referenceID":"<mba:out value="${txnRecords.referenceId}"/>",
							"txnFrequency":"${frequencyDesc}",
							"index":"<mba:out value="${txnRecords.index}"/>",
							"type": "BL",
							"existingFreqType":"O",
							"transactionDate":"${txnRecords.transactionDate}",
							"destinationAccountCardNum":"<mba:out value="${txnRecords.destinationAccountId}" entity="ACCOUNTID"/>",
							"destDetail":"<mba:out value="${txnRecords.destinationDetail}"/>",
							"frequencyType":"<mba:out value="${frequencyDesc}"/>",
							"txnType":"<mba:out value="${txnRecords.txnTypeDesc}"/>",
							"txnTypeCode":"<mba:out value="${txnRecords.transactionType}"/>",
							"destinationEntityType":"<mba:out value="${txnRecords.destinationEntityType}"/>",
							"billerLogo":"<mba:out value="${txnRecords.billerLogo}"/>",
							"consumerCode" : ""
							<mba:set var="counter" value="${counter + 1}" />
				}${counter eq ArraySize ? '' : ','}
				</mba:forEach>
				
				<mba:forEach items="${beneficiaryScheduledTxnListREC}" var="txnRecords" varStatus="position">
				{
							"toAccount":"",
							"billBeneficiaryName":"<mba:out value="${txnRecords.destinationDetail}"/>",
							"fromAccount":"<mba:out value="${txnRecords.initiatorsAccountId}" entity="ACCOUNTID" />",
							"transDate":"<mba:out value="${txnRecords.transactionDateInMilli}"/>",
							"transAmount":"<mba:out value="${txnRecords.totalAmount}"/>",
							"txnCurrency":"<mba:out value="${txnRecords.transactionCurrency}"/>",
							"transStatusDesc":"<mba:out value="${txnRecords.transactionStatusDescription}"/>",
							"referenceID":"<mba:out value="${txnRecords.referenceId}"/>",
							"txnFrequency":"${frequencyDesc}",
							"index":"<mba:out value="${txnRecords.index}"/>",
							"type": "BN",
							"existingFreqType":"O",
							"transactionDate":"${txnRecords.transactionDate}",
							"destinationAccountCardNum":"<mba:out value="${txnRecords.destinationAccountId}" entity="ACCOUNTID"/>",
							"destDetail":"<mba:out value="${txnRecords.destinationDetail}"/>",
							"frequencyType":"<mba:out value="${frequencyDesc}"/>",
							"txnType":"<mba:out value="${txnRecords.txnTypeDesc}"/>",
							"txnTypeCode":"<mba:out value="${txnRecords.transactionType}"/>",
							"destinationEntityType":"<mba:out value="${txnRecords.destinationEntityType}"/>",
							"billerLogo":"",
							"consumerCode" : ""
							<mba:set var="counter" value="${counter + 1}" />
				}${counter eq ArraySize ? '' : ','}
				</mba:forEach>
				
				<mba:forEach items="${adhocBillerScheduledTxnListREC}" var="txnRecords" varStatus="position">
				{
							"toAccount":"",
							"billBeneficiaryName":"<mba:out value="${txnRecords.destinationDetail}"/>",
							"fromAccount":"<mba:out value="${txnRecords.initiatorsAccountId}" entity="ACCOUNTID" />",
							"transDate":"<mba:out value="${txnRecords.transactionDateInMilli}"/>",
							"transAmount":"<mba:out value="${txnRecords.totalAmount}"/>",
							"txnCurrency":"<mba:out value="${txnRecords.transactionCurrency}"/>",
							"transStatusDesc":"<mba:out value="${txnRecords.transactionStatusDescription}"/>",
							"referenceID":"<mba:out value="${txnRecords.referenceId}"/>",
							"txnFrequency":"${frequencyDesc}",
							"index":"<mba:out value="${txnRecords.index}"/>",
							"type": "ABL",
							"existingFreqType":"O",
							"transactionDate":"${txnRecords.transactionDate}",
							"destinationAccountCardNum":"<mba:out value="${txnRecords.destinationAccountId}" entity="ACCOUNTID"/>",
							"destDetail":"<mba:out value="${txnRecords.destinationDetail}"/>",
							"frequencyType":"<mba:out value="${frequencyDesc}"/>",
							"txnType":"<mba:out value="${txnRecords.txnTypeDesc}"/>",
							"txnTypeCode":"<mba:out value="${txnRecords.transactionType}"/>",
							"destinationEntityType":"<mba:out value="${txnRecords.destinationEntityType}"/>",
							"billerLogo":"<mba:out value="${txnRecords.billerLogo}"/>",
							"consumerCode" : ""
							<mba:set var="counter" value="${counter + 1}" />
				}${counter eq ArraySize ? '' : ','}
				</mba:forEach>
				
				<mba:forEach items="${adhocBeneficiaryScheduledTxnListREC}" var="txnRecords" varStatus="position">
				{
							"toAccount":"",
							"billBeneficiaryName":"<mba:out value="${txnRecords.destinationDetail}"/>",
							"fromAccount":"<mba:out value="${txnRecords.initiatorsAccountId}" entity="ACCOUNTID" />",
							"transDate":"<mba:out value="${txnRecords.transactionDateInMilli}"/>",
							"transAmount":"<mba:out value="${txnRecords.totalAmount}"/>",
							"txnCurrency":"<mba:out value="${txnRecords.transactionCurrency}"/>",
							"transStatusDesc":"<mba:out value="${txnRecords.transactionStatusDescription}"/>",
							"referenceID":"<mba:out value="${txnRecords.referenceId}"/>",
							"txnFrequency":"${frequencyDesc}",
							"index":"<mba:out value="${txnRecords.index}"/>",
							"type": "ABN",
							"existingFreqType":"O",
							"transactionDate":"${txnRecords.transactionDate}",
							"destinationAccountCardNum":"<mba:out value="${txnRecords.destinationAccountId}" entity="ACCOUNTID"/>",
							"destDetail":"<mba:out value="${txnRecords.destinationDetail}"/>",
							"frequencyType":"<mba:out value="${frequencyDesc}"/>",
							"txnType":"<mba:out value="${txnRecords.txnTypeDesc}"/>",
							"txnTypeCode":"<mba:out value="${txnRecords.transactionType}"/>",
							"destinationEntityType":"<mba:out value="${txnRecords.destinationEntityType}"/>",
							"billNumber":"${txnRecords.billReferenceId}",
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