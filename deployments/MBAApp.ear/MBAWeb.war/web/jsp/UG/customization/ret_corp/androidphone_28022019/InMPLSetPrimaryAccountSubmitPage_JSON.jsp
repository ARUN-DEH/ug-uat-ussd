<%@ include file="CommonInclude.jsp" %>
{
			"messageCode":"<mba:out name="SUCCESS_CODE" object="cache" />",
			"message":"<mba:out name="SUCCESS_MESSAGE" object="cache" />",
            "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
			"status" : "<mba:out name="status" object="cache"/>",
	        "mbParam":"<mba:mbparam/>"
}