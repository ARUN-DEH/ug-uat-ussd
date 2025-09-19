 <%@ include file="CommonInclude.jsp" %>
{

<mba:set var="stateMode" value="${StateMode}"/>	
<mba:choose>

	<mba:when test="${stateMode!=null}">	
		
		<c:if test='${stateMode eq "N"}'>
		
			"walletRegresponse":"<mba:out name="REG_SUCCESS_MSG" object="cache"/> You could login using the User ID- <mba:out name="USER_PRINCIPAL" object="cache" scope="session"/>",
		
		</c:if>
				
	</mba:when>	
	
			<mba:otherwise>
			
		"walletRegresponse":"<mba:out name="REG_SUCCESS_MSG" object="cache"/>",
			</mba:otherwise>
</mba:choose>


"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}