<%@include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_ForgotPassword_NewPassword" layout="vertical" bgimagesrc="fb_login_bg.png">

	<Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
              
    	<%@ include file="AndroidTab_HeaderNonLoggedin.jsp" %>
		       

		<Panel id="AcOpDet_PNL_Body"  layout="horizontal" width="100%" left="0%" sepspacing="0">

			<%@include file="AndroidTab_NonLoggedinQuicklink.jsp" %>
                

			<!-- Right Panel Top -->
			<Panel id="BodyPanel" bgimagesrc="bg.jpg" sepspacing="0"  height="100%">
				
				<Panel id="help" styleclass="Transfers_Panel_Components_Help">
					<mba:Help isforpassword="true"/>
				</Panel>
				
				<Panel id="WelcomeTXT" layout="vertical"  styleclass="Login_WelcomePanel"  sepspacing="0"  >
						<Label styleclass="Login_BoldLabel1">
							<mba:message key="ActSuccess.WelcomeLabel"/>
						</Label>
						
						<Label styleclass="Login_BoldLabel2">
							<mba:message key="ActSuccess.WelcomeLabel1"/>
						</Label>
				</Panel>
				
				<Panel id="PopupPanel" layout="vertical"  styleclass="Login_PopupBox" bgimagesrc="popup_bg.png" sepspacing="0">
					
					<Panel id="Panel1" styleclass="Login_Panel2"  sepspacing="0" >
						<Label id="Label1"  styleclass="Login_label_Question" >
							<mba:message key="Forgot.EnterPwd"/>
						</Label>
					</Panel>
				
				<PWD_STRENGTH_INDICATOR id="PWD_STRENGTH_INDICATOR" 
		PWD_FIELDS="<mba:out name="PWD_FIELDS" object="cache"/>" 
	/>	
					
		
		
		<PWD_STRENGTH_RULES_CUSTOM id="PWD_STRENGTH_RULES_CUSTOM" 
		WEAK_PWD_RULE="<mba:out name="WEAK_PWD_RULE" object="cache"/>" 
		FAIR_PWD_RULE="<mba:out name="FAIR_PWD_RULE" object="cache"/>" 
		STRONG_PWD_RULE="<mba:out name="STRONG_PWD_RULE" object="cache"/>"
		VSTRONG_PWD_RULE="<mba:out name="VSTRONG_PWD_RULE" object="cache"/>"
		MIN_LENGTH_OF_PASSWORD="<mba:out name="MIN_LENGTH_OF_PASSWORD" object="cache"/>"
		/>
					<Panel id="Panel2" layout="horizontal"  styleclass="Login_Panel3"   sepspacing="0">
						<Label id="label2" styleclass="Login_label_grey" >
							<mba:message key="Forgot.Enter.NewPWD"/>
						</Label>

						<Input id="TxnNewPwd" name="TxnNewPwd" type="password"  placeholder="Enter Password" styleclass="Login_TXTBox_Large"/>
				 	</Panel>

<mba:if test="${not empty (DEVICE_TYPE)&& DEVICE_TYPE eq 'androidtab'}">
<Panel id="label-indicator" layout="horizontal"  styleclass="PWD_Panel4"   sepspacing="0">
					    
					    <Label id="PWDIndicatorLabel_Txnpwd" name="PWDIndicatorLabel_Txnpwd" styleclass="Login_label_grey_new">
							Password Strength:
						</Label>
						
					    
					    <Label id="PWDIndicator_Txnpwd" name="PWDIndicator_Txnpwd" styleclass="pwdindicator_labelStyle" >
							
						</Label>
					    
					</Panel>
</mba:if>
				<PwdCustomIndicatorTxnpwd id="PwdCustomIndicator_Txnpwd" value="1"/>
				
					<Panel id="Panel3" layout="horizontal" styleclass="Login_Panel4" sepspacing="0">
						<Label id="label2"  styleclass="Login_label_grey" >
							<mba:message key="Forgot.Enter.NewCnfPWD"/>
						</Label>

						<Input id="TxnNewCnfPwd" name="TxnNewCnfPwd" type="password"  placeholder="Enter Password" styleclass="Login_TXTBox_Large"/>
			 		</Panel>
			 		
			 		<Panel id="Panel3" layout="horizontal" styleclass="Login_Panel4" sepspacing="0">
						<Input id="TxnPwdChk" name="TxnPwdChk" type="text" value="TxnPwd" hidden="1"/>
			 		</Panel>
			 		

					<Panel id="label41"  layout="horizontal" styleclass="Login_Panel5"    sepspacing="0"   >
					
					   <mba:choose>
                             <mba:when test="${BUILD_TYPE eq 'Pwd'}">
						<Button id="Canecl" name="Canecl" type="button" value="Canecl" anchor="AndroidTab_LoginRqPassword" styleclass="Login_GreyButton_Small" bgimagesrc="secondary_action_grey.png">
							<mba:message key="ActSMSOTP.Button.Cancel"/>
						</Button>
					
				
			                 </mba:when>
			                             <mba:otherwise>                                    
			        <Button id="Canecl" name="Canecl" type="button" value="Canecl" anchor="AndroidTab_LoginRq" styleclass="Login_GreyButton_Small" bgimagesrc="secondary_action_grey.png">
							<mba:message key="ActSMSOTP.Button.Cancel"/>
						</Button>
						
						 </mba:otherwise>
                                                                                </mba:choose>
						<Button id="ContinueRq" name="ContinueRq" type="submit" value="ContinueRq" styleclass="Login_BlueButton_Small"  bgimagesrc="primary_action_blue.png">
							<mba:message key="ActMPIN.Button.Submit"/>
						</Button>
					</Panel>
					
				

			</Panel>
		</Panel>
		</Panel>
	</Panel>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</Viewcontainer>