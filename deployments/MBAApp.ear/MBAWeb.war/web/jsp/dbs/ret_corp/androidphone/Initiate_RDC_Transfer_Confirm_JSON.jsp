<%@ include file="CommonInclude.jsp" %>
{
	


	
			"accountNumber":"<mba:out value="${ValueObject1[CREDIT_ACCOUNT].accountNumber}" entity="ACCOUNTID" />",
	
			"accountNickName":"<mba:out value="${ValueObject1[CREDIT_ACCOUNT].accountNickName}"  />",
	
	
			"txnCurrency":"<mba:out value="${TXN_CRN}"  />",
			"amountEntered":"<mba:out value="${ENTRY_AMT}"  />",


	"auth" : "<mba:authorization />",
	

	
					<mba:choose>
						<mba:when test="${BUILD_TYPE eq 'OTP'}">
							
						</mba:when>
            			<mba:otherwise>
            			
            			</mba:otherwise>
           	 		</mba:choose>
				
	
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"
	
}