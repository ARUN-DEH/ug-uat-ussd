<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
	{
	        
	        <mba:set var="genaretedAccnt" value="${requestScope['UI_CACHE_MANAGER'].cache['GENERATED_ACCOUNT_NUMBER']}" />	        
	        <mba:choose>
	          <mba:when test="${not empty genaretedAccnt}">
	             "openFixedDipositeResponse": "<mba:out name="SUCCESS_MESSAGE" object="cache" />. Generated Deposit Account is ${genaretedAccnt}",
	          </mba:when>
	          <mba:otherwise>
	             "openFixedDipositeResponse":"<mba:out name="SUCCESS_MESSAGE" object="cache" />",
	          </mba:otherwise>
	        </mba:choose>
			"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
			"mbParam":"<mba:mbparam/>"
  
  }
	