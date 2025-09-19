<%@ include file="CommonInclude.jsp" %>
{
			"message":"<mba:out name="SUCCESS_MESSAGE" object="cache" />",
            "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
			"status" : "<mba:out name="status" object="cache"/>",
			"failureReason" : "${ERROR_MESSAGE_REASON}",
			
	        "mbParam":"<mba:mbparam/>"
}