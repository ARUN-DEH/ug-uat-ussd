<%@ include file="CommonInclude.jsp" %>
{
"accountList":[
			<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
			
				<mba:choose>
				<mba:when test='${position.last}'>
				{
					"accountNumber":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
					"accountNumberValue":"<mba:out value="${accounts.accountNumber}" />",
					"accountNickName":"${accounts.accountNickName}",
					"index":"${position.index}"
					
				}
				</mba:when>
				<mba:otherwise>
				{
					"accountNumber":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
					"accountNumberValue":"<mba:out value="${accounts.accountNumber}" />",
					"accountNickName":"${accounts.accountNickName}",
					"index":"${position.index}"
				},
				</mba:otherwise>
				</mba:choose>
			</mba:forEach>
	
],
	
	"SessKey":"<mba:out name="SESSION_KEY" object="cache" />",
	"mbParam":"<mba:mbparam/>"

}