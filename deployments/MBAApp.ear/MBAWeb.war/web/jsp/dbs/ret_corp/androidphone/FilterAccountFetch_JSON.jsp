<%@ include file="CommonInclude.jsp" %>
{
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
"accountNumberList":[
<mba:forEach items="${cm.cache['VO_FILTERED_ACCT_LIST']}" var="accounts" varStatus="position">
{
"accountNumber":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
"accountNickName":"<mba:out value="${accounts.accountNickName}" />",
"subAccountType":"<mba:out value="${accounts.subAccountTypeToDescription}" />",
"isPrimary":"<mba:out value="${accounts.isPrimary}" />",
"index":"<mba:out value="${position.index}"/>"
}
<mba:if test='${!position.last}'>
,
</mba:if>
</mba:forEach>
],
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
"mbParam":"<mba:mbparam/>"
}