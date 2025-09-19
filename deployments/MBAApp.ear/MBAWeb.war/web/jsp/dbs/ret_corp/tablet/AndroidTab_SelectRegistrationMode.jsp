<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_SelectRegistrationMode" layout="vertical" bgimagesrc="fb_login_bg.png">

       <Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
      
     
     		
     	
			<%@include file="AndroidTab_HeaderNonLoggedin.jsp" %>	
	


		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
                  
           
			<%@include file="AndroidTab_NonLoggedinQuicklink.jsp" %>	
		


<Panel id="AcTransfer_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">
			<!-- Right Panel Top -->
				<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style" >

				
					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
					<mba:Help/>
					</Panel>
	<Panel id="from" layout="vertical"  styleclass="selfEnroll_Panel" valign="middle">

<Label halign="center" styleclass="selfEnroll_Label" >
						<mba:message key="Selfenroll.mode"/>
						</Label>
		<mba:choose>
			<!-- SelectRegistrationMode -->
			<mba:when test="${REGISTRATION_MODE eq '2'}">		
				
				
					<Button id="Reset" name="Reset" type="button"   bgimagesrc="disclosure.png"
							anchor="AndroidTab_SelfEnrollmentOnlineDetails&amp;__AUTHENTICATE__=True&amp;AUTHENTICATION_REQUEST=True" 
							styleclass="selfEnroll_button">
							<mba:message key="Selfenroll.online"/>
						</Button>	
			
			<Button id="Reset" name="Reset" type="button"   bgimagesrc="disclosure.png"
							anchor="AndroidTab_SelfEnrollmentOfflineDetails&amp;__AUTHENTICATE__=True&amp;AUTHENTICATION_REQUEST=True" 
							styleclass="selfEnroll_button">
							<mba:message key="Selfenroll.offline"/>
						</Button>	
					<Button id="Reset" name="Reset" type="button"   bgimagesrc="disclosure.png"
							anchor="AndroidTab_SelfEnrollmentInquire&amp;__AUTHENTICATE__=True&amp;AUTHENTICATION_REQUEST=True" 
							styleclass="selfEnroll_button">
							<mba:message key="Selfenroll.status.inq"/>
						</Button>	
				
			</mba:when>	
			<!-- SelfEnrollmentOnlineDetails -->
			<mba:when test="${REGISTRATION_MODE eq '1'}">
				<jsp:forward page="AndroidTab_SelfEnrollmentOnlineDetails.jsp"></jsp:forward>
			</mba:when>
			<!-- SelfEnrollmentOfflineDetails -->
			<mba:otherwise>
				<jsp:forward page="AndroidTab_SelfEnrollmentOfflineDetails.jsp"></jsp:forward>
			</mba:otherwise>
		</mba:choose>
				
		</Panel>
			
				
				</Panel>

		</Panel>
	</Panel>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</Panel>

</Viewcontainer>