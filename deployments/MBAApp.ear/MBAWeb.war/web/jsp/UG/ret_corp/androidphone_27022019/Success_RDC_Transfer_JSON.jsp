<%@ include file="CommonInclude.jsp" %>
{	


		"rdcInitiateResponse":"Cheque deposited successfully",
		"rdcTransactionId":"<mba:out value="${TRANSACTION_ID}"  />",
		
		
		
			"accountNumber":"<mba:out value="${ValueObject1[CREDIT_ACCOUNT].accountNumber}" entity="ACCOUNTID" />",
	
			"accountNickName":"<mba:out value="${ValueObject1[CREDIT_ACCOUNT].accountNickName}"  />",
	
	
			"txnCurrency":"<mba:out value="${TXN_CRN}"  />",
			"amountEntered":"<mba:out value="${ENTRY_AMT}"  />",
	
	
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"
	
}