<%@ include file="CommonInclude.jsp" %>

{
	  "successMessage":"<mba:out name="SUCCESS_MESSAGE" object="cache" /> Reference Id : <mba:out name="REQ_ID" object="cache" />",
	  "status":"<mba:out name="status" object="cache"/>",
      "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	  "mbParam":"<mba:mbparam/>"
}