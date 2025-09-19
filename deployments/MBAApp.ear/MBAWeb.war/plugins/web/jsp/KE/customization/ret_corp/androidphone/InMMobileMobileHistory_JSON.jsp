<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{
	"completeTransferList":[
				<mba:forEach items="${CompleteTxnListREC}" var="txnRecords" varStatus="position">
				{
							"toAccount":"<mba:out value="${txnRecords.destinationAccount}" entity="ACCOUNTID"/>",
							"nickName":"<mba:out value="${txnRecords.creditorNickName}"/>",
							"fromAccount":"<mba:out value="${txnRecords.sourceAccount}" entity="ACCOUNTID" />",
							"txnDate":"<mba:out value="${txnRecords.txnDate}"/>",
							"txnAmount":"<mba:out value="${txnRecords.txnAmount}"/>",
							"txnCurrency":"<mba:out value="${txnRecords.txnCurrency}"/>",
							"txnStatus":"<mba:out value="${txnRecords.txnStatus}"/>",
							"txnReferenceId":"<mba:out value="${txnRecords.referenceId}"/>",
							"txnFrequency":"<mba:out value="${txnRecords.freqType}"/>",
							"txnNoInstallments":"",
							"message":"",
							"index":"<mba:out value="${txnRecords.index}"/>",
							"transactionDate":"<mba:out value="${txnRecords.transactionDate}"/>",
							"destDetail":"<mba:out value="${txnRecords.creditorNickName}"/>",
							"frequencyType":"<mba:out value="${txnRecords.freqType}"/>",
							"txnType":"<mba:out value="${txnRecords.txnTypeDesc}"/>",
							"txnTypeCode":"<mba:out value="${txnRecords.txnType}"/>",
							"destinationEntityType":"<mba:out value="${txnRecords.destinationEntityType}"/>",
							"billerLogo":"<mba:out value="${txnRecords.billerLogo}"/>",
							"consumerCode" : ""
				}
					${!position.last ? ',' : ''}	
				</mba:forEach>
				],	

"userDateFormat":"<mba:out name="USER_DATE_FORMAT" object="cache" scope="session"/>",
"ServerDate":"${SERVER_BUSINESS_DATE}",
"dateRange":"<mba:out name="dateRange" object="cache"/>",	
"fromDate":"<mba:out name="FROM_DATE_IN_MILLI" object="cache"/>",	
"toDate":"<mba:out name="TO_DATE_IN_MILLI" object="cache"/>",
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
"mbParam":"<mba:mbparam/>"
}

	
	

	