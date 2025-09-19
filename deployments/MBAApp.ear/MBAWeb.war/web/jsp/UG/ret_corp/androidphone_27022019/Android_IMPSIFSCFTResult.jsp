<%@ include  file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<mba:choose>
<mba:when  test="${cm.cache['TransactionDetails'].npciTxnResponseCode eq '91'}">
<jsp:include page="Android_IMPSIFSCFTInprogress.jsp"></jsp:include>
</mba:when>
<mba:otherwise>
<jsp:include page="Android_IMPSIFSCFTSuccess.jsp"></jsp:include>
</mba:otherwise>
</mba:choose>
