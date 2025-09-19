<%@ include file="CommonInclude.jsp" %>
{	
		"beneficiaryList" : [

<mba:if test="${ValueObject10 eq 'FALSE'}">

<mba:forEach items="${ValueObject2}" var="beneficiaries" varStatus="position">
			{
						"beneficiaryNickname": "<mba:out value="${beneficiaries.beneficiaryNickName}" />",
						"beneficiaryId": "<mba:out value="${beneficiaries.beneficiaryId}" />",
						"beneficiaryAccountNumber":"<mba:out value="${beneficiaries.beneficiaryAccountNumber}"/>",
						"unmaskedAccountNumber":"<mba:out value="${beneficiaries.beneficiaryAccountNumber}"/>",
						"aggregatorId":"<mba:out value="${beneficiaries.cpBankId}" />",
						"accountIndex": "<mba:out value="${position.index}"/>"
			}${!position.last ? ',' : ''}
</mba:forEach>

</mba:if>

],
		"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
		"mbParam":"<mba:mbparam/>"
}