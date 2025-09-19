<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_ActivationSMSOTP" layout="vertical" bgimagesrc="fb_login_bg.png">

       <Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
               <%@ include file="AndroidTab_HeaderNonLoggedin.jsp" %>


		<Panel id="AcOpDet_PNL_Body"  layout="horizontal" width="100%" left="0%" sepspacing="0">


			
			 <%@ include file="AndroidTab_NonLoggedinQuicklink.jsp" %>





			<!-- Right Panel Top -->
			<Panel id="BodyPanel" bgimagesrc="bg.jpg" sepspacing="0"  height="100%">
				<Panel id="help" styleclass="Transfers_Panel_Components_Help">
					<mba:Help/>
				</Panel>
			
				<!-- Panel for Welcome text -->
				
				<Panel id="WelcomeTXT" layout="vertical"  styleclass="Login_WelcomePanel"  sepspacing="0"  >
					
					<Label     styleclass="Login_BoldLabel1" >
					<mba:message key="ActSMSOTP.WelcomeLabel"/>
					</Label>
					<Label 
						 styleclass="Login_BoldLabel2">
						<mba:message key="ActSMSOTP.WelcomeLabel1"/>
					</Label>
				
				</Panel>
				<!-- Popup bottom panel -->
				<Panel id="PopupPanel" layout="vertical"  styleclass="Login_PopupBox"
						bgimagesrc="popup_bg.png"
						 sepspacing="0">
					
					
					<!-- Panel for 1st label -->
				<Panel id="Panel1"  styleclass="Login_Panel2"  sepspacing="0" >

						<Label id="Label1"  styleclass="Login_label_Question" >
						<mba:message key="ActSMSOTP.ActSMSOTPLabel"/>
						</Label>
				</Panel>

					<!-- for username password -->
				<Panel id="Panel2" layout="horizontal"  styleclass="Login_Panel4"  sepspacing="0" >
						<Label id="label2"  
							 styleclass="Login_label_grey" >
							 <mba:message key="ActSMSOTP.SMSOTPLabel"/>
						</Label>
						<Input id="SMSOTP" name="SMSOTP" type="number"  styleclass="Login_TXTBox_Large"/>
						</Panel>
        	
       		
      			<Panel id="Panel3"  layout="horizontal"  sepspacing="0" styleclas="Login_Panel_Buttons_Username"    >
						<mba:choose>
						<mba:when test="${USER_TYPE eq '1'}">
							<Button id="Cancel" name="Cancel" type="button" value="Login" 
								anchor="AndroidTab_LoginRq"  
								 styleclass="Login_GreyButton_Small" bgimagesrc="secondary_action_grey.png">
								 </mba:when>
								 <mba:otherwise>
								 <Button id="Cancel" name="Cancel" type="button" value="Login" 
								anchor="AndroidTab_CorpLoginRq"  
								 styleclass="Login_GreyButton_Small" bgimagesrc="secondary_action_grey.png">
								 </mba:otherwise>
								 </mba:choose>
								 <mba:message key="ActSMSOTP.Button.Cancel"/>
								
							</Button>

							<Button id="Submit_SMSOTP" name="Submit_SMSOTP" type="submit" value="Submit_SMSOTP" 								
								 styleclass="Login_BlueButton_Small" bgimagesrc="primary_action_blue.png" >
								 <mba:message key="ActSMSOTP.Button.Proceed"/>
							</Button>
				</Panel>

				</Panel>



			</Panel>
		</Panel>
	</Panel>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</Viewcontainer>
