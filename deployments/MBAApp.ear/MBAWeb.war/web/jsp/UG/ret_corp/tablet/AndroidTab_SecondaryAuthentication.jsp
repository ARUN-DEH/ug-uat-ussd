<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_SecondaryAuthentication" layout="vertical" bgimagesrc="fb_login_bg.png">

       <Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
                <%@ include file="AndroidTab_HeaderNonLoggedin.jsp" %>


		<Panel id="AcOpDet_PNL_Body"  layout="horizontal" width="100%" left="0%" sepspacing="0">


			
			 <%@ include file="AndroidTab_NonLoggedinQuicklink.jsp" %>





			<!-- Right Panel Top -->
			<Panel id="BodyPanel" bgimagesrc="bg.jpg" sepspacing="0"  height="100%">
			
			
				<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help isforpassword="true"/>
				</Panel>
				<!-- Panel for Welcome text -->
				
				<Panel id="WelcomeTXT" layout="vertical"  styleclass="Login_WelcomePanel"  sepspacing="0"  >
					
					<Label     styleclass="Login_BoldLabel1" ><mba:message key="ActSuccess.WelcomeLabel"/>
					</Label>
					<Label 
						 styleclass="Login_BoldLabel2">
						 <mba:message key="ActSuccess.WelcomeLabel1"/>
					</Label>
			</Panel>
				

	<!-- Popup bottom panel -->
			<Panel id="PopupPanel" layout="vertical"  styleclass="Login_PopupBox"
						bgimagesrc="popup_bg.png"
						 sepspacing="0">
					
					<!-- Panel for 1st label -->
					<!-- This message is set in SecondaryAuthenticationTag.java fetched from property file mbankingerrormsg.ppts -->
				<Panel id="Panel1" styleclass="Login_Panel2" sepspacing="0" >

						<Label id="Label1"  styleclass="Login_label_Question" >
						<mba:if test="${not empty(AUTH_DISP_MSG)}">
							<mba:out name="AUTH_DISP_MSG" object="cache"/>
						</mba:if>
						</Label>
				</Panel>
				
				<mba:choose>
				<mba:when test="${not empty(SECONDARY_AUTH_MODE) && SECONDARY_AUTH_MODE eq 'SOTP'}">
				<mba:secondaryauthentication/>
				<Panel id="Mode_panel" layout="horizontal" styleclass="Login_Panel4" sepspacing="0">
				<Label id="Mode_lBL" styleclass="Login_label_grey" ><mba:out name="AUTH_MODE_STR" object="cache"/>
				</Label>
				<Input id="SecMode" name="SecMode" type="password" styleclass="Login_TXTBox_Small"/>
				<Button id="GenSMSOTP" type="button" value="GenSMSOTP"  styleclass="Login_BlueButton_Small" bgimagesrc="primary_action_blue.png" anchor="#OTP_dialog">
				<mba:message key="SECONDARYAUTHENTICATION.button.genButton"/>
				</Button>
				</Panel>
				</mba:when>
				<mba:otherwise>
		         <mba:secondaryauthentication/>
                </mba:otherwise>
				</mba:choose>
				
	<Panel id="amount" styleclass="Transfers_Panel_Components">
			
		</Panel>
					
					<!-- for last button -->

						<Panel id="buttons"  layout="horizontal" styleclass="Transfers_Panel_Components"    sepspacing="24"   >
						
					        <Button id="ForceLogoutRq" name="ForceLogoutRq" type="button" value="Login"  styleclass="Button_rightGrey_TransferMain"  anchor="AndroidTab_LoginRq" bgimagesrc="secondary_action_grey.png">
								 <mba:message key="SECONDARYAUTHENTICATION.button.Cancel"/>
							</Button>
					
							<Button id="SecondaryAuthPasswordAndroidRq" name="SecondaryAuthPasswordAndroidRq" type="submit" value="SecondaryAuthPasswordAndroidRq" 
								
								 styleclass="Button_rightGrey_TransferMainRight" bgimagesrc="primary_action_blue.png">
								<mba:message key="SECONDARYAUTHENTICATION.button.Submit"/>
							</Button>
							<!-- </Panel> -->
					 <!-- </Panel>  --> 
				</Panel> 
				
			</Panel>	
				

		</Panel>

		</Panel>
		<Alert id="OTP_dialog"  message="<mba:message key="OTPAlert.Button.msg" />" styleclass="alertStyle"  >
						
							 <Button  id="GenOtp"  name="GenOtp" type="submit"  value="Login" styleclass="AlertButton1"><mba:message key="SECONDARYAUTHENTICATION.button.Ok"/></Button>                    
					             
				       </Alert>
		
	</Panel>

<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
<mba:mbparam/>

</Viewcontainer>
