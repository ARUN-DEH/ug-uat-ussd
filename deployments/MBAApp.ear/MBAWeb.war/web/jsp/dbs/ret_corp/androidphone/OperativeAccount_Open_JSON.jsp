<%@ include file="CommonInclude.jsp"%>
{
			<mba:cget name="USERCHOSENCURRENCY" var="USERCHOSENCURRENCY" />
			<mba:set value="${PRIMARY_ACCOUNTID}" var="PRIMARY_ACCOUNTID" scope="session"></mba:set>
			
	"currencyList" : [
	<mba:forEach items="${ValueObject5}" var="currencyVariable" varStatus="currencyPosition">
			{
				"currencyCode":"<mba:out value="${currencyVariable.code}"  />",	
				<mba:choose>
					<mba:when test="${currencyVariable.code  eq USERCHOSENCURRENCY}">
						"selected":"true",
					</mba:when>
					<mba:otherwise>
						"selected":"false",
					</mba:otherwise>
				</mba:choose>
				"currencyDescription":"<mba:out value="${currencyVariable.description}" />"
			}${currencyPosition.last?'':',' }		
		</mba:forEach>
			],

	"accountsList" : [
	<mba:forEach items="${ValueObject1}" var="accountsVariable" varStatus="accountsPosition">
			{
				"accountId":"<mba:out value="${accountsVariable.accountNumber}"  />",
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

	"branchList" : [
	<mba:forEach items="${ValueObject7}" var="branchVariable"   varStatus="branchPosition">
			{
				"branchId":"<mba:out value="${branchVariable.branchId}"  />",
				<mba:choose>
					<mba:when test="${not empty BRANCH_NAME && branchVariable.branchId  eq BRANCH_NAME}">
						"selected":"true",
					</mba:when>
					<mba:otherwise>
						"selected":"false",
					</mba:otherwise>
				</mba:choose>
				"branchName":"<mba:out value="${branchVariable.branchName}"/>"
			}${branchPosition.last?'':',' }
		</mba:forEach>

			],

	"countryList" : [
	<mba:forEach items="${ValueObject6}" var="variable" varStatus="position">
			{
				"countryCode":"<mba:out value="${variable.code}"  />",
				<mba:choose>
					<mba:when test="${not empty COUNTRY && variable.code  eq COUNTRY}">
						"selected":"true",
					</mba:when>
					<mba:otherwise>
						"selected":"false",
					</mba:otherwise>
				</mba:choose>
				"countryName":"<mba:out value="${variable.description}" />"
			}${position.last?'':',' }
		</mba:forEach>
			],

	"userName":"${USERNAME}",
	"userAddress":"${USERADDRESS}",
	"city":"${CITY}",
	
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}