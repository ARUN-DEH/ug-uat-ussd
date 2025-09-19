<%@ include file="CommonInclude.jsp"%>
{ 
		
		"accountsList" : [
	<mba:forEach items="${ValueObject1}" var="accountsVariable" varStatus="accountsPosition">
			{
				"accountId":"<mba:out value="${accountsPosition.index}"  />",
				"accountNumber":"<mba:out value="${accountsVariable.accountNumber}" entity="ACCOUNTID" />",
				"accountNickName": "<mba:out value="${accountsVariable.accountNickName}"  />",
				<mba:choose>
					<mba:when test="${not empty PRIMARY_ACCOUNTID && accountsVariable.accountNumber  eq PRIMARY_ACCOUNTID}">
						"selected":"true",
					</mba:when>
					<mba:otherwise>
						"selected":"false",
					</mba:otherwise>
				</mba:choose>
				"accountBalance":"<mba:out value="${accountsVariable.accountBalance}" />"
			}${accountsPosition.last?'':',' }
		</mba:forEach>

			],
			
			"regMobileNo":"<mba:out value="${mobileNumber}"/>",
			"selectedPrimaryAccount":"<mba:out value="${selectedPrimaryAccount}"/>",
			"USERCHOSENACCID":"<mba:out value="${USERCHOSENACCID}"/>",
		
	
		
		
		"sessKey":"<mba:out name="SESSION_KEY" object="cache" />",
		"mbParam":"<mba:mbparam />"
}
