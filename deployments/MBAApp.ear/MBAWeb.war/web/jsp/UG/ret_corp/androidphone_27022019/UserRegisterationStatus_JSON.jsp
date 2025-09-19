<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{
<mba:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
<mba:set var="CorpId"  value="${requestScope['UI_CACHE_MANAGER'].cache['CorpId']}" />
<mba:cget var="isMBUser" name="isMBUser" />

<mba:choose>
	<mba:when test="${not empty isMBUser && isMBUser && fn:containsIgnoreCase(buildtype, 'OTP')}">	
			"whereToNavigate":"Activation",
	</mba:when>	
	<mba:when test="${not empty isMBUser && isMBUser && fn:containsIgnoreCase(buildtype, 'PWD')}">	
			"whereToNavigate":"Login",
	</mba:when>
	<mba:when test="${not empty isMBUser && !isMBUser }">	
			"whereToNavigate":"EB User",
			"userId":"${CorpId}",
	</mba:when>	
			<mba:otherwise>
			</mba:otherwise>
</mba:choose>

"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
"mbParam":"<mba:mbparam/>"
}