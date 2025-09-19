<%@ include file="CommonInclude.jsp" %>
{
"message" : "<mba:out name="MESSAGE_DESCRIPTION" object="cache"/>",
"status" : "<mba:out name="status" object="cache"/>",
"sessKey" :"<mba:out name="SESSION_KEY" object="cache"/>",
"externalReferenceNumber" :"${EXT_REF_NO}",


"mbParam":"<mba:mbparam/>"
}