<%@ taglib prefix="mba" uri="/mba.tld"%>
<mba:choose> 
	<mba:when test="${sessionScope.loginVO.pwdExpiryDays le 0}"> 
 		<%@ include file="AB_PasswordReset.jsp"%>
	</mba:when>
	<mba:otherwise> 		    
	    <%@ include file="AB_HomePage.jsp"%>    
    </mba:otherwise>
</mba:choose>
