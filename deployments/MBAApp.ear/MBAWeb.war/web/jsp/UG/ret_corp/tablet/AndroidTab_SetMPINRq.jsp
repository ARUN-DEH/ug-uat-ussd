<%@ include file="CommonInclude.jsp" %>

<mba:cget name="EXISTING_DEVICE" var="exDev" />
<mba:cget name="CLIENT_ID" var="cdeviceID" />
<mba:cget name="DEVICE_TYPE" var="dtype" />

<Viewcontainer id="AndroidTab_SetMPINRq" layout="vertical" bgimagesrc="fb_login_bg.png">

       <Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
       
      
			<%@include file="AndroidTab_HeaderNonLoggedin.jsp" %>	
		
	
	<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
	
	 	
     	
			<%@include file="AndroidTab_NonLoggedinQuicklink.jsp" %>	
	
	
			<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help" >
					<mba:Help/>
					</Panel>



<Panel id="from" styleclass="Transfers_Panel_Components">
<Label  styleclass="Label_Middle" halign="center">				
							<mba:message key="Selfenroll.msg.Activation"/>
						</Label>

</Panel>
			
			
			 <PWD_STRENGTH_INDICATOR id="PWD_STRENGTH_INDICATOR" 
		PWD_FIELDS="<mba:out name="PWD_FIELDS" object="cache"/>" />" 
	
	
		<PWD_STRENGTH_RULES_CUSTOM id="PWD_STRENGTH_RULES_CUSTOM"
			WEAK_PWD_RULE="<mba:out name="WEAK_PWD_RULE" object="cache"/>" 
		FAIR_PWD_RULE="<mba:out name="FAIR_PWD_RULE" object="cache"/>" 
		STRONG_PWD_RULE="<mba:out name="STRONG_PWD_RULE" object="cache"/>"
		VSTRONG_PWD_RULE="<mba:out name="VSTRONG_PWD_RULE" object="cache"/>"
		MIN_LENGTH_OF_PASSWORD="<mba:out name="MIN_LENGTH_OF_PASSWORD" object="cache"/>"
		/>
		<Panel id="from" layout="horizontal" styleclass="SelfEnrollPanel_third" >

						<Label styleclass="self_setpws_label"><mba:message key="Selfenroll.msg.EnterNewMPIN"/></Label>

						<Input id="Activation_NewMPIN" name="Activation_NewMPIN" type="password" size="25" styleclass="textbox_small"   />
						
						 <mba:if test="${not empty (DEVICE_TYPE)&& DEVICE_TYPE eq 'androidtab'}">
						<Label id="PWDIndicatorLabel_Txnpwd" styleclass="pwdindicator_label_self" >
							<mba:message key="Selfenroll.msg.MPINStrength"/>
						</Label>
						
					   
					    <Label id="PWDIndicator_Txnpwd"  styleclass="pwdindicator_labelStyle" >
							
						</Label>
					    
							<Panel id="from" width="30%" valign="middle">
							
						 <PwdCustomIndicatorTxnpwd id="PwdCustomIndicator_Txnpwd" value="1"/>  
					
					</Panel>
					</mba:if>
		</Panel>

		<Panel id="from" layout="horizontal" styleclass="SelfEnrollPanel_third" >

						<Label styleclass="self_setpws_label"><mba:message key="Selfenroll.msg.ConfirmNewMPIN"/></Label>

						<Input id="Activation_ConfirmMPIN" name="Activation_ConfirmMPIN" type="password" size="25" styleclass="textbox_small" />
						
					</Panel>

										<Panel id="from"  layout="horizontal" styleclass="SelfEnrollPanel_third" >

						<Label styleclass="self_setpws_label"><mba:message key="Selfenroll.msg.DeviceName"/></Label>
						<c:choose>
							<c:when test="${exDev != null}">
								<Input id="Activation_DeviceName" name="Activation_DeviceName" type="text" size="15" value="<mba:out value="${exDev[1]}" />" styleclass="textbox_small" />
							</c:when>
							<c:otherwise>
								<Input id="Activation_DeviceName" name="Activation_DeviceName" type="text" size="15" styleclass="textbox_small"
									value="<mba:out value="${dtype}" />_<mba:out value="${cdeviceID}" />" />
							</c:otherwise>
						</c:choose>		
						
					</Panel>
					
					<Panel id="from" layout="horizontal" styleclass="SelfEnrollPanel_third" >

						<Label styleclass="self_setpws_label"><mba:message key="Selfenroll.msg.DeviceID"/></Label>

						<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
							<mba:out value="${cdeviceID}" />
						</Label>
						
					</Panel>
					
				

					<Panel id="buttons" styleclass="SelfEnrollPanel_third"
						sepspacing="0" layout="horizontal" >
						<mba:choose>
							<mba:when test="${USER_TYPE eq '1'}">
	          					<Button id="Cancel" name="Cancel" type="button"  anchor="AndroidTab_LoginRq"  bgimagesrc="secondary_action_grey.png"
									styleclass="Button_rightGrey_TransferMain">
								<mba:message key="Selfenroll.Cancel.Button"/>	
								</Button>
							</mba:when>
							<mba:otherwise>
								<Button id="Cancel" name="Cancel" type="button"  anchor="AndroidTab_CorpLoginRq" bgimagesrc="secondary_action_grey.png"
									styleclass="Button_rightGrey_TransferMain">
									<mba:message key="Selfenroll.Cancel.Button"/>
								</Button>
							</mba:otherwise>
						</mba:choose>
						<c:set var="SelfMpin"  value="${requestScope['UI_CACHE_MANAGER'].cache['SelfMpin']}" />
           
						<mba:choose>
							<mba:when test="${SelfMpin eq 'Yes'}">	
								<Button id="SelfEnrollMPIN" name="SelfEnrollMPIN" type="submit" value="SelfEnrollMPIN" 
									bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
									<mba:message key="Selfenroll.Continue.Button"/>
								</Button>
							</mba:when>
							<mba:otherwise>
								<Button id="Set_MPIN" name="Set_MPIN" type="submit" value="Set_MPIN" 
									bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
									<mba:message key="Selfenroll.Continue.Button"/>
								</Button>
							</mba:otherwise>
						</mba:choose>
					</Panel>				
					
					
				<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
	<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_SetMPINRq" hidden="1" />	
	
		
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
<Input type="text" name="CLICKED" id="CLICKED" value="LOGIN" hidden="1" /> 
			</Panel>

		

		

</Viewcontainer>