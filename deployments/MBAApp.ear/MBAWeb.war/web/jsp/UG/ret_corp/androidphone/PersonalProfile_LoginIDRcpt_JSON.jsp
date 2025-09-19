<%@ include file="CommonInclude.jsp"%>
{

 <mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="cache"></mba:set>

"CHANNEL_ID":"<mba:out name="CHANNEL_ID" object="cache" />",
"USER_ID":"<mba:out name="USER_ID" object="cache" />",
"successMessage":"<mba:out name="MESSAGE_SUCCESS" object="cache" />",
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
"mbParam":"<mba:mbparam/>"

}