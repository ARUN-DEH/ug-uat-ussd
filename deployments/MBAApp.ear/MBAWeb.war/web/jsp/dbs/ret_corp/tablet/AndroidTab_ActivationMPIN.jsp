<%@ include file="CommonInclude.jsp" %>


<mba:cget name="EXISTING_DEVICE" var="exDev" />
<mba:cget name="CLIENT_ID" var="cdeviceID" />
<mba:cget name="DEVICE_TYPE" var="dtype" />

<Viewcontainer id="AndroidTab_ActivationMPIN" layout="vertical" bgimagesrc="fb_login_bg.png">

       <Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
              
		<%@ include file="AndroidTab_HeaderNonLoggedin.jsp" %>

		<Panel id="AcOpDet_PNL_Body"  layout="horizontal" width="100%" left="0%" sepspacing="0">


			<%@ include file="AndroidTab_NonLoggedinQuicklink.jsp" %>
			 
		
		<Panel id="BodyPanel" bgimagesrc="bg.jpg" sepspacing="0"  height="100%">
				
				<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help isforMpin="true"/>
				</Panel>
				
			<Panel id="WelcomeTXT" layout="vertical"  styleclass="Login_WelcomePanel"  sepspacing="0"  >
					
				<Label     styleclass="Login_BoldLabel1" >
					<mba:message key="ActMPIN.WelcomeLabel"/>
				</Label>
				<Label styleclass="Login_BoldLabel2">
					<mba:message key="ActMPIN.WelcomeLabel1"/>
				</Label>
				
			</Panel>
				
		<Panel id="PopupPanel" layout="vertical"  styleclass="Login_PopupBox_PWDIndicator" bgimagesrc="popup_bg.png" sepspacing="0">
					
			<Panel id="Panel1" styleclass="Login_Panel2"  sepspacing="0" >
				<Label id="Label1"  styleclass="Login_label_mpin" >
					<mba:message key="ActMPIN.ActMPINQLabel"/>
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
					
					<Label id="label2"  styleclass="Login_label_grey" >
						<mba:message key="ActMPIN.EnterNewMPIN"/>
					</Label>

					<Input id="Activation_NewMPIN" name="Activation_NewMPIN" type="password"  placeholder="" styleclass="Login_TXTBox_Large"/>
        	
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
				<PwdCustomIndicatorTxnpwd id="PwdCustomIndicator_Txnpwd" name="PwdCustomIndicator_Txnpwd" value="1"/>
				



				
			<Panel id="Panel3" layout="horizontal" styleclass="Login_Panel4" sepspacing="0">
					
					<Label id="label2"  styleclass="Login_label_grey" >
						<mba:message key="ActMPIN.ConfNewMPIN"/>
					</Label>

					<Input id="Activation_ConfirmMPIN" name="Activation_ConfirmMPIN" type="password"  placeholder="" styleclass="Login_TXTBox_Large"/>
        	
       		</Panel>

			<!--  SUMD -->
			<Panel id="Panel31" layout="horizontal" styleclass="Login_Panel4" sepspacing="0">
					<Label id="label31"  styleclass="Login_label_grey" >
						<mba:message key="ActMPIN.DeviceName"/>
					</Label>
					<c:choose>
						<c:when test="${exDev != null}">
							<Input id="Activation_DeviceName" name="Activation_DeviceName" type="text" maxlength="15" value="${exDev[1]}" placeholder="" styleclass="Login_TXTBox_Large"/>
						</c:when>
						<c:otherwise>
							<Input id="Activation_DeviceName" name="Activation_DeviceName" type="text" maxlength="15" value="${dtype}_${cdeviceID}" placeholder="" styleclass="Login_TXTBox_Large"/>
						</c:otherwise>
					</c:choose>
			</Panel>
			
			 <Panel id="Panel32" layout="horizontal" styleclass="Login_Panel4" sepspacing="0">
						<Label id="label22"  styleclass="Login_label_grey" >
							<mba:message key="ActMPIN.DeviceID"/>
						</Label>
						<Label id="CLIENT_ID" name="CLIENT_ID" styleclass="Login_Device_label">${cdeviceID}</Label>
			 </Panel>
			 

			 <!--  SUMD! -->

			<Panel id="label4"  layout="horizontal" styleclass="Login_Panel5_SUMD" sepspacing="0">
				<mba:choose>
					<mba:when test="${USER_TYPE eq '1'}">
						<Button id="Cancel" name="Cancel" type="button" value="Login" anchor="AndroidTab_LoginRq" styleclass="Login_GreyButton_Small" bgimagesrc="secondary_action_grey.png">
							<mba:message key="ActMPIN.Button.Cancel"/>
						</Button>
					</mba:when>
					<mba:otherwise>
						<Button id="Cancel" name="Cancel" type="button" value="Login" anchor="AndroidTab_CorpLoginRq" styleclass="Login_GreyButton_Small" bgimagesrc="secondary_action_grey.png">
							<mba:message key="ActMPIN.Button.Cancel"/>
						</Button>
					</mba:otherwise>
				</mba:choose>
				
				
				<Button id="Set_MPIN" name="Set_MPIN" type="submit" value="Set_MPIN"  styleclass="Login_BlueButton_Small" bgimagesrc="primary_action_blue.png" >
					<mba:message key="ActMPIN.Button.Submit"/>	
				
				</Button>
				
			</Panel> 

		</Panel>
	

	<License_Data id="license" 
		LICENSE_USERID="<mba:out name="LICENSE_USERID" object="cache"/>" 
		LICENSE_CLIENTID="<mba:out name="LICENSE_CLIENTID" object="cache"/>" 
		LICENSE_SEED="<mba:out name="LICENSE_SEED" object="cache"/>"/>

	<MPINRULES_CUSTOM id="mpin" 
		MIN_LENGTH_OF_MPIN="<mba:out name="MIN_LENGTH_OF_MPIN" object="cache"/>" 
		MAX_LENGTH_OF_MPIN="<mba:out name="MAX_LENGTH_OF_MPIN" object="cache"/>" 
		MPIN_SPECIAL_CHAR_MANDATORY="<mba:out name="MPIN_SPECIAL_CHAR_MANDATORY" object="cache"/>"
		MPIN_SPECIAL_CHARSET="<mba:out name="MPIN_SPECIAL_CHARSET" object="cache"/>"
		MPINDIGITMAND="<mba:out name="MPINDIGITMAND" object="cache"/>"
		MPIN_NUM_CHARACTERS_EXCLUDE="<mba:out name="MPIN_NUM_CHARACTERS_EXCLUDE" object="cache"/>"
		MPINALPHAMAND="<mba:out name="MPINALPHAMAND" object="cache"/>"
		MPIN_CHARACTERS_CASE_TYPE="<mba:out name="MPIN_CHARACTERS_CASE_TYPE" object="cache"/>"
		MPIN_ALPHA_CHARACTERS_EXCLUDE="<mba:out name="MPIN_ALPHA_CHARACTERS_EXCLUDE" object="cache"/>"
		MPINFOURCHARMAND="<mba:out name="MPINFOURCHARMAND" object="cache"/>"
		RET_MAX_MPIN_IN_HISTORY="<mba:out name="RET_MAX_MPIN_IN_HISTORY" object="cache"/>"/>

		</Panel>
		</Panel>
	</Panel>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
</Viewcontainer>