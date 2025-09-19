<%@include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_ForgotPasswordSuccess" layout="vertical" bgimagesrc="fb_login_bg.png">

	<Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
    	
    	 <%@include file="AndroidTab_HeaderNonLoggedin.jsp" %>   

		<Panel id="AcOpDet_PNL_Body"  layout="horizontal" width="100%" left="0%" sepspacing="0">

			<%@include file="AndroidTab_NonLoggedinQuicklink.jsp" %>
			

			<Panel id="BodyPanel" bgimagesrc="bg.jpg" sepspacing="0"  height="100%">
				
				<Panel id="WelcomeTXT" layout="vertical"  styleclass="Login_WelcomePanel"  sepspacing="0"  >
					<Label styleclass="Login_BoldLabel1" >
						<mba:message key="ActSuccess.WelcomeLabel"/>
					</Label>
					
					<Label styleclass="Login_BoldLabel2">
						 <mba:message key="ActSuccess.WelcomeLabel1"/>
					</Label>
				</Panel>
				
				<Panel id="PopupPanel" layout="vertical"  styleclass="Login_PopupBox" bgimagesrc="popup_bg.png" sepspacing="0">
					
					<Panel id="Panel1" styleclass="Login_Panel2"  sepspacing="0" >
						<Label id="Label1"  styleclass="Login_Middle_label" >
							<mba:message key="Forgot.Pwd.Success"/>
						</Label>
					</Panel>
					
       			
       			<Panel id="Panel61" styleclass="Login_Panel_SingleButton" sepspacing="0" >
					
					<mba:choose>
						<mba:when test="${BUILD_TYPE eq 'OTP'}">
            		 	<Button id="OK" name="OK" value="OK" type="button" bgimagesrc="primary_action_blue.png" anchor="AndroidTab_LoginRq" styleclass="Success_Ok_Button" >
           	 			</mba:when>
            			<mba:otherwise>
            		 	<Button id="OK" name="OK" value="OK" type="button" bgimagesrc="primary_action_blue.png" anchor="AndroidTab_LoginRqPassword" styleclass="Success_Ok_Button" >
            			</mba:otherwise>
           	 		</mba:choose>
						<mba:message key="Button.OK"/>
					</Button>
				</Panel>
      			
			</Panel>
		</Panel>
		</Panel>
	</Panel>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</Viewcontainer>