<%@ include file="CommonInclude.jsp"%>
{

<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="cache"></mba:set>

"successMessage":"<mba:out name="MESSAGE_SUCCESS" object="cache" />",

"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
"mbParam":"<mba:mbparam/>"
}


 


