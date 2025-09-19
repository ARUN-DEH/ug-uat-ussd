<%@ include file="CommonInclude.jsp" %>

{

"auth":"<mba:authorization/>",
<jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>

				
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"

}