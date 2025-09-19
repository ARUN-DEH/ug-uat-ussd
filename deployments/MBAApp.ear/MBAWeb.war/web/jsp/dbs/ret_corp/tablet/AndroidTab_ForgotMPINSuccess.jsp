<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_ForgotMPINSuccess" layout="vertical" bgimagesrc="fb_login_bg.png">

       <Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
             

 <%@include file="AndroidTab_HeaderNonLoggedin.jsp" %>

		<Panel id="AcOpDet_PNL_Body"  layout="horizontal" width="100%" left="0%" sepspacing="0">


			
			<%@ include file="AndroidTab_NonLoggedinQuicklink.jsp" %>



			<!-- Right Panel Top -->
			<Panel id="BodyPanel" bgimagesrc="bg.jpg" sepspacing="0"  height="100%">
				<!-- Panel for Welcome text -->
				
				<Panel id="WelcomeTXT" layout="vertical"  styleclass="Login_WelcomePanel"  sepspacing="0"  >
					
					<Label     styleclass="Login_BoldLabel1" >Welcome to
					</Label>
					<Label 
						 styleclass="Login_BoldLabel2">
						 Finacle Mobile Banking
					</Label>
				
				</Panel>
				<!-- Popup bottom panel -->
				<Panel id="PopupPanel" layout="vertical"  styleclass="Login_PopupBox"
						bgimagesrc="popup_bg.png"
						 sepspacing="0">
					
					
					<!-- Panel for 1st label -->
				<Panel id="Panel1"  styleclass="Login_Panel2"  sepspacing="0" >

						<Label id="Label1"  styleclass="Login_Middle_label" >
					You will be receiving SMS containing OTP shortly
						</Label>
				</Panel>

					<!-- for username password -->
				
       			<Panel id="Panel6"   styleclass="Login_Panel_SingleButton"  sepspacing="0" >
					
					<mba:choose>
					<mba:when test="${USER_TYPE eq '1'}">
						<Button id="ok_button" name="ok_button" type="button" value="ok_button" anchor="AndroidTab_LoginRq" styleclass="Login_Grey_SingleButton" bgimagesrc="primary_action_blue.png">
							<mba:message key="Button.OK"/>
						</Button>
					</mba:when>
					<mba:otherwise>
						<Button id="ok_button" name="ok_button" type="button" value="ok_button" anchor="AndroidTab_CorpLoginRq" styleclass="Login_Grey_SingleButton" bgimagesrc="primary_action_blueR.png">
							<mba:message key="Button.OK"/>
						</Button>
					</mba:otherwise>
				</mba:choose>
					
					
					<!-- 
					 <Button id="Activate"  type="button" value="login" anchor="FB_Accounts_Savings"  halign="center" valign="middle" height="100%" width="353dp"   ></Button>
                                    <Image  id="QL_imgid_Tab"  halign="center" valign="middle"  height="100%" width="353dp"  imagesrc="primaryactionblue.png" umeenabled="false"/>
                                    <Image  id="QL_imgid_Img1" halign="center" valign="middle"  height="100%" width="353dp"  imagesrc="secondaryactiongrey.png" umeenabled="false"/>
                                    <Label  halign="center" valign="middle"  height="100%" width="353dp" fontcolor="#ffffff" fontsize="12sp"  >Activate </Label> --><!--
					
						 <Button id="ok_button" type="button" value="ok_button" name="ok_button"
						  styleclass="Login_Grey_SingleButton" >
							<mba:choose>
					<mba:when test="${USER_TYPE eq '1'}">
					anchor="AndroidTab_LoginTabRq.xml"
					</mba:when>
					<mba:otherwise>
					anchor="AndroidTab_CorpLoginTabRq.xml"
					</mba:otherwise>
					</mba:choose>
					Login
							</Button>
						
				--></Panel>
      			
				</Panel>



			</Panel>
		</Panel>
	</Panel>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</Viewcontainer>