<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>

{
<mba:cget name="SELF_ENROLL_ACCOUNT_LIST" var="accountData" />

	"accountList":
[
<mba:forEach items="${accountData}" var="accounts" varStatus="position">
	{
	    "accountNumber":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
        "accountIndex":${position.index},
	    "accountNumberUnmasked":"<mba:out value="${accounts.accountNumber}" />",
		"accountType":"<mba:out value="${accounts.accountType}"/>", 
		"accountStatus":"<mba:out value="${accounts.statusAcc}"/>"
	}${!position.last ? ',' : ''}
</mba:forEach>

],

<mba:if test="${empty accountData || fn:length(accountData) <= 0}">
    "message":"You have registered for Mobile Banking successfully.",
</mba:if>

"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
"mbParam":"<mba:mbparam/>"
}
