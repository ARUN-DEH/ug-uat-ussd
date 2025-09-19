<%@include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
{

		        "folderId":"<mba:out name="FOLDER_ID" object="cache"/>",
				"successMsg":"<mba:out name="SUCCESS_MSG" object="cache"/>",
				
		        "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	            "mbParam":"<mba:mbparam/>"
	
	
}
