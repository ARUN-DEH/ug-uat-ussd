<%@ include file="CommonInclude.jsp" %>

	
	
	{
	
	"checkList":[

	<mba:forEach items="${RDC_CHEQUE_DETAILS}" var="tranCheques" varStatus="position">
		<mba:choose>
			<mba:when test='${position.last}'>
			{
						"checkSubmitDate":"<mba:out value="${tranCheques.submitDate}" />",

						"checkTransId":"<mba:out value="${tranCheques.transactionId}" />",
						"userEnteredAmount":"<mba:out value="${tranCheques.userEnteredAmount}" />",

						"checkTransStatus":"<mba:out value="${tranCheques.transactionStatus}"/>",
						"userAccountNumber":"<mba:out value="${tranCheques.userAccountNumber}"/>",
						"index":"<mba:out value="${position.index}" />"
			}
			</mba:when>
				<mba:otherwise>
		{

						"checkSubmitDate":"<mba:out value="${tranCheques.submitDate}" />",
					
						"checkTransId":"<mba:out value="${tranCheques.transactionId}" />",
						"userEnteredAmount":"<mba:out value="${tranCheques.userEnteredAmount}" />",
						"checkTransStatus":"<mba:out value="${tranCheques.transactionStatus}" />",
						"userAccountNumber":"<mba:out value="${tranCheques.userAccountNumber}"/>",						
						"index":"<mba:out value="${position.index}" />"
						
		},
					
	</mba:otherwise>
</mba:choose>
	</mba:forEach>
	],
	
	"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"
	
	}