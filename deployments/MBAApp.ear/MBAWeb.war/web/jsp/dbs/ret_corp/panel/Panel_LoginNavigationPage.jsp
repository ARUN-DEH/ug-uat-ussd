
<%@ include file="CommonInclude.jsp" %>
<mba:choose>
 <mba:when test="${not empty(SECONDARY_AUTH_MODE)}">
  
  
  <%@ include file="Panel_SecondaryAuthentication.jsp" %>
  
  </mba:when>
  
  <mba:when test="${SEC_QUE_FLAG eq 'Q'}">
  
  
  <%@ include file="SetSecurityQuestions.jsp" %>
  
  </mba:when>
  
  
 <mba:when test="${ValueObject10 eq 'FALSE'}">
 
 <%@ include file="Panel_DashboardPageUSERPWD.jsp" %>
 
 </mba:when>
 
 
  <mba:when test="${ValueObject10 eq 'TRUE'}">
 
 <%@ include file="Panel_Change_Password_UserPwd.jsp" %>
 
 </mba:when>
 
 </mba:choose>