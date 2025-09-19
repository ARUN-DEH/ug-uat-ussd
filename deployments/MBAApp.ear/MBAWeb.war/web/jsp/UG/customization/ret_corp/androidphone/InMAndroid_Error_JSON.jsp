<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<mba:set var="errorMessage"  value="${requestScope['UI_CACHE_MANAGER'].cache['ERROR_MESSAGE']}" />
<mba:choose>
<mba:when test="${errorMessage  eq '91278'}">
{}
</mba:when>
<mba:otherwise>
{
	"errorMessage": "<mba:out value="${ERROR_CODE}-${cfn:replace(ERROR_MESSAGE,'\"','\\'')}"/>",
	"errorCode" : "${ERROR_CODE}",
    "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
    "mbParam":"<mba:mbparam/>"
}
</mba:otherwise>
</mba:choose>