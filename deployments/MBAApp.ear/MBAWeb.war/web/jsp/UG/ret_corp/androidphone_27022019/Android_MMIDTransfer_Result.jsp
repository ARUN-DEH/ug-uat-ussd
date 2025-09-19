<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<Android_MMIDTransfer_Result>
<mba:choose>
<mba:when test="${cm.cache['TransactionDetails'].npciTxnResponseCode eq '91'}">
<jsp:include page="Android_MMIDTransfer_Inprogress.jsp"></jsp:include>
</mba:when>
<mba:otherwise>
<jsp:include page="Android_MMIDTransfer_Success.jsp"></jsp:include>
</mba:otherwise>
</mba:choose>
<mba:mbparam/>
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
</Android_MMIDTransfer_Result>