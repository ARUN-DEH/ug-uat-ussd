<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
	{
	
			"openFixedDipositeResponse":"<mba:out name="SUCCESS_MESSAGE" object="cache" />",
			
							

					"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
					
 					 "mbParam":"<mba:mbparam/>"
  
  }
	