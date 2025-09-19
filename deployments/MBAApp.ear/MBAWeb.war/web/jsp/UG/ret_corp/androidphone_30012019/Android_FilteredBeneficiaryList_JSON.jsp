<%@ include file="CommonInclude.jsp" %>
{

"beneficiarySearchList":[
	<mba:forEach items="${ValueObject4}" var="benfList" varStatus="position"> 
	
	<mba:choose>
			<mba:when test='${position.last}'>
			{
			"beneficiaryNickName":"<mba:out value="${benfList.beneficiaryNickName}" />",
				
			"beneficiaryAccountNumber":"<mba:out value="${benfList.beneficiaryAccountNumber}" entity="ACCOUNTID" />",
			
			"beneficiaryAccountCurrency":"<mba:out value="${benfList.beneficiaryAccountCurrency}" />",
				"beneficiaryIndex":"<mba:out value="${benfList.index}" />"
}
			</mba:when>
				<mba:otherwise>
{
			"beneficiaryNickName":"<mba:out value="${benfList.beneficiaryNickName}" />",
				
			"beneficiaryAccountNumber":"<mba:out value="${benfList.beneficiaryAccountNumber}" entity="ACCOUNTID" />",
			
			"beneficiaryAccountCurrency":"<mba:out value="${benfList.beneficiaryAccountCurrency}" />",
			"beneficiaryIndex":"<mba:out value="${benfList.index}" />"
},
</mba:otherwise>
</mba:choose>
		</mba:forEach>
		],
	
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"
	
}