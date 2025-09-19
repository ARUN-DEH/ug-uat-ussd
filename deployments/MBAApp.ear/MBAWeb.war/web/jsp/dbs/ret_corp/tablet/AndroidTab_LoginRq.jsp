 <%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_LoginRq" layout="vertical" bgimagesrc="fb_login_bg.png">

       <Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
              <Panel id="AcOpDet_PNL_Header" styleclass="Title_PNL_header" sepspacing="0" >                       
                                                              
                            <Image  imagesrc="fb_titlebar.png" umeenabled="false" styleclass="Title_IMG_titleBack" />
                         <Image imagesrc="logo.png" umeenabled="false" styleclass="Title_IMG_Logo" />
                         
                            
              </Panel>


		<Panel id="AcOpDet_PNL_Body"  layout="horizontal" width="100%" left="0%" sepspacing="0">


			
			  <%@ include file="AndroidTab_NonLoggedinQuicklink.jsp" %>




			<!-- Right Panel Top -->
				<Panel id="BodyPanel" bgimagesrc="bg.jpg" sepspacing="0"  height="100%">
				<!-- Panel for Welcome text -->
				
				<Panel id="WelcomeTXT" layout="vertical"  styleclass="Login_WelcomePanel"  sepspacing="0"  >
					
					<Label     styleclass="Login_BoldLabel1" >
						<mba:message key="LoginRq.WelcomeLabel"/>
					</Label>
					<Label 
						 styleclass="Login_BoldLabel2">
						 <mba:message key="LoginRq.WelcomeLabel1"/>
					</Label>
				
				</Panel>
				<!-- Popup bottom panel -->
			<Panel id="PopupPanel" layout="vertical"  styleclass="Login_PopupBox"
						bgimagesrc="popup_bg.png"
						 sepspacing="0">
					
					<!-- Panel for 1st label -->
				<Panel id="Panel1"  styleclass="Login_Panel2" sepspacing="0" >

						<Label id="Label1"  styleclass="Login_label_Question" >
							<mba:message key="LoginRq.UserNameMPINLabel"/>
						</Label>
				</Panel>

					<!-- for username password -->
				<Panel id="Panel2" layout="horizontal" styleclass="Login_Panel3" sepspacing="0">
						<Label id="label2"   
							 styleclass="Login_label_grey" >
							<mba:message key="LoginRq.UserNameLabel"/>							
						</Label>

						<Input id="CorpId" name="CorpId" type="text"  styleclass="Login_TXTBox_Large"/>
        	
       		
      			 
			 </Panel>

					<!-- forMPIN -->
					 <Panel id="Panel3" layout="horizontal" styleclass="Login_Panel4" sepspacing="0">
						<Label id="MPinLabel"  
							 styleclass="Login_label_grey" >
						<mba:message key="LoginRq.MPINLabel"/>
						</Label>
							<Input id="OTP" name="OTP" type="password" 
								   styleclass="Login_TXTBox_Small"/>

							<Button id="__AUTHENTICATE__" name="__AUTHENTICATE__" type="submit" value="__AUTHENTICATE__" 
								  styleclass="Login_BlueButton_Small" bgimagesrc="primary_action_blue.png">
								  <mba:message key="LoginRq.Button.Login"/>								
							</Button>
					</Panel> 


					<!-- For Hyperlink -->
						<Panel id="Panel4" layout="horizontal" styleclass="Login_Panel_Heperlink" sepspacing="0">
					
					<Input id="Rem_User_CheckBox"  name="Rem_User_CheckBox" type="checkbox" styleclass="Chkbox_IMG_login"   />
						<Label id="ACCNO_IFSC" name="ACCNO_IFSC" styleclass="Hyperlink_forgotpassword2"  >Remember User Name</Label>
						</Panel>
						
						<Panel id="Panel4"  styleclass="Login_Panel4_hyperlink"  sepspacing="0">
						<Hyperlink id="FogotMpin" href="AndroidTab_ForgotMpin" 
							styleclass="Login_Hyperlink_Mpin" >							
							<mba:message key="LoginRq.Button.ForgotMPIN"/>
						</Hyperlink>
							
						<Hyperlink id="FogotPassword" href="AndroidTab_ForgotPassword" 
							styleclass="Login_Hyperlink_Password1" >
							
						<mba:message key="LoginRq.Button.ForgotTransPwd"/>													
						</Hyperlink>

                        <!-- MBK_008 : Self-Enrollment enhancement : Existing E-Banking User -->
                        <Hyperlink id="ExistingEBUser" name="ExistingEBUser"
                            href="AndroidTab_ExistingEBUser" styleclass="Login_Hyperlink_ExistingEBUser" >
								Existing E-Banking User?
                        </Hyperlink>
					</Panel>


					<!-- Forline -->
						<Panel id="Panel5"     styleclass="Login_line"  sepspacing="0" >
						<Image id="line" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="Login_BuleSeparator"/>
						</Panel>
					<!-- for last button -->

				
					
					<Panel id="Panel6"   styleclass="Login_Panel_ActivateButton" layout="horizontal" sepspacing="0" >
			
					  <Button id="registrationMode" name="registrationMode"  type="submit"
							    styleclass="Self_Register_Button" bgimagesrc="primary_action_blue.png" halign="right">
							<mba:message key="IMPSTransfer.Register"/>	 
							</Button>
						 <Button id="Activate" name="Activate" type="button" value="Login"
						anchor="AndroidTab_ActivationUser"	styleclass="Login_BlueButton_Small"  bgimagesrc="primary_action_blue.png">
							<mba:message key="LoginRq.Button.Activate"/>							 
						</Button>
						
				

				</Panel>

			<Location id="location" name="mylocation"/>
			 <Input type="text" name="CLICKED" id="CLICKED" value="LOGIN" hidden="1" /> 
			 <Input type="text" id="LOCATE_CLICKED" name="LOCATE_CLICKED" value="LOCATEUS" hidden="1" />  
			  	  <Input type="text" id="type" name="type" value="A" hidden="1" />  
					<Input type="text" id="Language" name="Language" value="en" hidden="1" />
					<Input type="text" name="MBLocale" id="MBLocale" value="en" hidden="1" />
					<Input type="text" id="AUTHENTICATION_REQUEST" name="AUTHENTICATION_REQUEST" value="True" hidden="1" />
						<Input type="text" id="__AUTHENTICATE__" name="__AUTHENTICATE__" value="en" hidden="1" />
			
			</Panel>
		</Panel>
	</Panel>
</Panel>

</Viewcontainer>
