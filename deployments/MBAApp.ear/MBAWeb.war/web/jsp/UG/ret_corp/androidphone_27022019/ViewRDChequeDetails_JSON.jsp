<%@ include file="CommonInclude.jsp" %>
{


	
		"checkTransID":"${SELECTED_CHEQUE.transactionId}",
		
		"checkAmount":"${SELECTED_CHEQUE.userEnteredAmount}",
		
		"checkSubmitDate":"${SELECTED_CHEQUE.submitDate} ",
		"checkSubmitTime":"${SELECTED_CHEQUE.submitTime}",
		
		"userAccountNumber":"${SELECTED_CHEQUE.userAccountNumber}",
		
		"transStatus":"${SELECTED_CHEQUE.transactionStatus}",
		
					"checkFrontImage":"${CHQ_FRONT_IMG}",
					
					"checkBackImage":"${CHQ_BACK_IMG}",
					
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"
	
}