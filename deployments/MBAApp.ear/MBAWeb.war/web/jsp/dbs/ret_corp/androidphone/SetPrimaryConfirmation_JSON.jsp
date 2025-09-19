<%@ include file="CommonInclude.jsp" %>

{
<mba:set var="index" value="${ACCOUNT_IDX}"/>
<mba:choose>
<mba:when test="${ACCOUNT_IDX eq 'NONE'}">

"accountNumber":"",
"accountNickName":"",
"subAccountType": "",

</mba:when>
<mba:otherwise>
<mba:set var="accountNumber" value="${VO_FILTERED_ACCT_LIST[index].accountNumber}"/>

"accountNumber":"<mba:out value="${accountNumber}" entity="ACCOUNTID"/>",
"accountNickName":"${VO_FILTERED_ACCT_LIST[index].accountNickName}",
"subAccountType": "${VO_FILTERED_ACCT_LIST[index].subAccountTypeToDescription}",
</mba:otherwise>
</mba:choose>
	
 "auth":"<mba:authorization/>",		
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
"mbParam":"<mba:mbparam/>"

}