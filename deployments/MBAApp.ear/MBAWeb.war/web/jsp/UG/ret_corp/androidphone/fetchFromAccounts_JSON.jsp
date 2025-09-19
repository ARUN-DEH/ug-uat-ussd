<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{
"fromAccountsList" : [	
<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
			{
						"accountNumber": "<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
						"accountNickName": "<mba:out value="${accounts.accountNickName}"/>",
						"accountType": "<mba:out value="${accounts.accountType}"/>",
						"accountBalance": "<mba:out value="${fn:split(accounts.accountBalance,'|')[1]}"/>",
						"accountCurrency":"<mba:out value="${fn:split(accounts.accountBalance,'|')[0]}"/>",
						"currency":"<mba:out value="${fn:split(accounts.accountBalance,'|')[0]}"/>",
						"subAccountTypeDesc": "<mba:out value="${accounts.subAccountTypeToDescription}"/>",
				       	"accountIndex": "<mba:out value="${position.index}"/>"
			}${!position.last ? ',' : ''}
</mba:forEach>
],								
"userType":"<mba:out name="USER_TYPE" object="cache" scope="session"/>",			
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"			
}
