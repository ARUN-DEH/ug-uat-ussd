 <%@ include file="CommonInclude.jsp" %>
 
 
 <mba:choose>
 <mba:when test="${not empty(SECONDARY_AUTH_MODE)}">
  
  
  <%@ include file="AndroidTab_SecondaryAuthentication.jsp" %>
  
  </mba:when>
  
  <mba:when test="${SEC_QUE_FLAG eq 'Q'}">
  
  
  <%@ include file="AndroidTab_SetSecurityQuestions.jsp" %>
  
  </mba:when>
  
 <mba:when test="${FLAGSET eq 'FALSE'}">
 
 
 <Viewcontainer id="AndroidTab_OpAcDetail" layout="vertical" bgimagesrc="fb_login_bg.png">
 <Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
	<%@ include file="AndroidTab_DashboardHeader.jsp" %>
			
	<Panel id="mainpanel"  sepspacing="0" hscrollable="true" vscrollable="false">
	    
			<Panel id="parentpanel"  layout="vertical" styleclass="Dashparent_Panel"   sepspacing="8"  hscrollable="true"  vscrollable="false">


					
					<mba:menuDisplay page="TabDashboard" buildType="${BUILD_TYPE}"/>

			
		
			</Panel>
	</Panel>
</Panel>

	 <SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
	 <Location id="location" name="mylocation"/> 
</Viewcontainer>

</mba:when>

 <mba:when test="${FLAGSET eq 'TRUE'}">
 <%@ include file="AndroidTab_ForceParamsCheck.jsp" %>
 
 </mba:when>
</mba:choose>