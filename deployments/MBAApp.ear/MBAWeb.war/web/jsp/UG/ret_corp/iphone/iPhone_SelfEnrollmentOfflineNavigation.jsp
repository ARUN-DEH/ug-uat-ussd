<%@ include file="CommonInclude.jsp" %>


			<mba:cget name="SECTIONID" var="flag" />
	          <mba:choose>
		       <mba:when test="${flag eq 'LGOTP' }">
			   <jsp:forward page="iPhone_InquireRegistrationStatusOTP.jsp"></jsp:forward>
		       </mba:when>
		       <mba:when test="${flag eq 'LGCC' }">
			   <jsp:forward page="iPhone_InquireRegistrationStatusCredit.jsp"></jsp:forward>
		       </mba:when>
		
		       <mba:when test="${flag eq 'LGDC' }">
			   <jsp:forward page="iPhone_InquireRegistrationStatusDebit.jsp"></jsp:forward>
		       </mba:when>
		
		       <mba:otherwise>		
		       </mba:otherwise>
	         </mba:choose>	         


