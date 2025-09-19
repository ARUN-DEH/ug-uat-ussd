<%@ include file="CommonInclude.jsp"%>

{

"accountsList":[
<mba:forEach items="${ValueObject1}" var="variable" varStatus="position">
			{			
				"accountNumber":"<mba:out value="${variable.accountNumber}" entity="ACCOUNTID" />",
				"accountIndex":"${position.index}",
				"accountNickName": "<mba:out value="${variable.accountNickName}"  />",
				<mba:choose>
					<mba:when test="${not empty PRIMARY_ACCOUNTID && accountsVariable.accountNumber  eq PRIMARY_ACCOUNTID}">
						"selected":"true"
					</mba:when>
					<mba:otherwise>
						"selected":"false"
					</mba:otherwise>
				</mba:choose>
			}${position.last?'':',' }	
</mba:forEach>
],

  "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
   "mbParam":"<mba:mbparam/>"
	
	
}
	
