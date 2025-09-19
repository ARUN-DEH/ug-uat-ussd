<%@ include file="CommonInclude.jsp"%>

<mba:cget var="devicename" name="Activation_DeviceName" />
<mba:set var="CONFIRM_MPIN_MESSAGE" value="You have been activated successfully for Device ${devicename}. Please login to access the application."/>

<Viewcontainer id="AndroidTab_ActivationSuccess" layout="vertical" bgimagesrc="fb_login_bg.png">

       <Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
          <%@ include file="AndroidTab_HeaderNonLoggedin.jsp" %>


		<Panel id="Activation_Body"  layout="horizontal" width="100%" left="0%" sepspacing="0">


			
			 <%@ include file="AndroidTab_NonLoggedinQuicklink.jsp" %>





			<!-- Right Panel Top -->
			<Panel id="BodyPanel" bgimagesrc="bg.jpg" sepspacing="0"  height="100%">
				<!-- Panel for Welcome text -->
				
				<Panel id="WelcomeTXT" layout="vertical"  styleclass="Login_WelcomePanel"  sepspacing="0"  >
					
					<Label     styleclass="Login_BoldLabel1" >
					<mba:message key="ActSuccess.WelcomeLabel"/>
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
					<!-- <Image imagesrc="popup_bg.png" umeenabled="false" width="100%" 
						height="100%"/> -->

					<!-- Panel for 1st label -->
					 <mba:set var="successMsg" value="${cm.cache['CONFIRM_LICENSE_FLAG']}"/>
					<Panel id="PanelMain"  styleclass="Transfers_Label_PanelMain" layout="horizontal"
			sepspacing="24"  >
					    	    
						<Image id="successimage" imagesrc="success_icon.png" umeenabled="false"  styleclass="LoginSuccess_Image" />
						
						
						<Label id="Label1"  styleclass="LoginSuccess_Label">
						<mba:if test="${(successMsg eq 'TRUE' )}"><mba:message key="ActSuccess.Success"/></mba:if> 
							<mba:if test="${(successMsg ne 'TRUE' )}"> <mba:message key="ActSuccess.Error"/></mba:if> 
						</Label>
						
				 
 </Panel> 
				




					<!-- Forline -->
						<Panel id="label4"   styleclass="LoginSuccess_Line"   sepspacing="0" >
						<Image id="line" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="Login_BuleSeparator"   />
						</Panel>
					<!-- for last button -->

					<!--<Panel id="label4"  styleclass="LoginPanelSuccess_Button"    sepspacing="0" >
						<Button id="Activate" name="Activate" type="button" value="Login" 
							anchor="AndroidTab_Login" 
							  styleclass="Login_BlueButton_Success">
							Login
						</Button>
				</Panel>
				
				-->
				<Panel id="label4"  styleclass="LoginPanelSuccess_Button"    sepspacing="0" >
				
					 		<Button id="Confirm" name="Confirm"  type="button" value="Confirm" 
							anchor="AndroidTab_LoginRq"  styleclass="Login_BlueButton_Success" bgimagesrc="primary_action_blue.png">
								<mba:message key="ActSuccess.Button.Login"/> 
							</Button>
							
				</Panel>

				</Panel>



			</Panel>
		</Panel>
	</Panel>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</Viewcontainer>
