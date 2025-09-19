<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
{

"userType":"<mba:out name="USER_TYPE" object="cache" scope="session"/>",
"country":<mba:out name="COUNTRY" object="cache"/>,
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"

}