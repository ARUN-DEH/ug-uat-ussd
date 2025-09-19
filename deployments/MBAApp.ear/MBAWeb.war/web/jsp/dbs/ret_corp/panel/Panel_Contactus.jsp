<%@ include file="CommonInclude.jsp"%>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<mba:choose>
<mba:when test="${ValueObject1=='Home' }">
<jsp:include page="Panel_ContactUsHome.jsp" />
</mba:when>
<mba:when test="${ValueObject1=='Details' }">
<jsp:include page="Panel_ContactUSDetails.jsp" />
</mba:when>

</mba:choose>