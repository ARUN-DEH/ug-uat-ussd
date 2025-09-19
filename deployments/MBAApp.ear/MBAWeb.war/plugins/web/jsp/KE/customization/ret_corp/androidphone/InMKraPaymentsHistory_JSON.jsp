<%@ include file="CommonInclude.jsp" %>

{

 
	"completeTransferList" : [
	<mba:if test="${ValueObject10==false}">
	<mba:forEach items="${ValueObject2}" var="KraTransactionList" varStatus="position">
	<mba:choose>
			<mba:when test='${position.last}'>
			{                           
			    "eslipnum":"<mba:out value="${KraTransactionList.bankIdentifier}" />",
			    "accountno":"<mba:out value="${KraTransactionList.beneficiaryAccountNumber}" />",	
			    "paymentPeriod":"<mba:out value="${KraTransactionList.bankIdentifier}" />",
			    "transactionDate":"<mba:out value="${KraTransactionList.payeeListId}" />",
			    "refId":"<mba:out value="${KraTransactionList.cpEntityId}" />",
			    "txnAmount":"<mba:out value="" />",
			    "destDetail":"<mba:out value="${KraTransactionList.beneficiaryId}" />",
			    "txnCurrency":"<mba:out value="${KraTransactionList.beneficiaryAccountCurrency}" />",
			    "beneficiaryIndex":"<mba:out value="${position.index}" />",
			     "txnStatus":"<mba:out value="${KraTransactionList.bankType}" />"
            }
			</mba:when>
				<mba:otherwise>
      {                           
     "eslipnum":"<mba:out value="${KraTransactionList.bankIdentifier}" />",
     "accountno":"<mba:out value="${KraTransactionList.beneficiaryAccountNumber}" />",		
	 "paymentPeriod":"<mba:out value="${KraTransactionList.bankIdentifier}" />",
	 "transactionDate":"<mba:out value="${KraTransactionList.payeeListId}" />",
	 "refId":"<mba:out value="${KraTransactionList.cpEntityId}" />",
	 "txnAmount":"<mba:out value="${KraTransactionList.payeeListId}" />",
	 "destDetail":"<mba:out value="${KraTransactionList.beneficiaryId}" />",
	 "txnCurrency":"<mba:out value="${KraTransactionList.beneficiaryAccountCurrency}" />",
	 "beneficiaryIndex":"<mba:out value="${position.index}" />",
	 "txnStatus":"<mba:out value="${KraTransactionList.bankType}" />"
},</mba:otherwise>
</mba:choose>
</mba:forEach>
</mba:if>

 ],
 
"CifIDlist" :  [
	
			{
				"Content":"<mba:out value="${CUST_ID}"/>", 
				"value":"<mba:out value="${CUST_ID}"/>", 
			}
		
			
		
			] ,
 
 <mba:if test= "${isIMPSRequired eq 'Y'}">
      <mba:choose>
      <mba:when test="${empty(ValueObject3)}">
			</mba:when>
		<mba:otherwise>
		"impsBeneficiaryList" : [
	 <mba:forEach items="${ValueObject3}" var="benf" varStatus="position">
	 <mba:choose>
			<mba:when test='${position.last}'>
			{                           
	   "beneficiaryNickname":"<mba:out value="${benf.benNickName}" />",
	   "benfType":"IMPS",
	   "IMPSBenfIndex":"<mba:out value="${position.index}" />"
			}
			</mba:when>
			<mba:otherwise>
 		 	{
 			"beneficiaryNickname":"<mba:out value="${benf.benNickName}" />",
 			 "benfType":"IMPS",
 			 "IMPSBenfIndex":"<mba:out value="${position.index}"/>"
 			},
 			</mba:otherwise>
</mba:choose>
	</mba:forEach>
	],
      </mba:otherwise>
      </mba:choose>
      </mba:if>
      	
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"
	

}
