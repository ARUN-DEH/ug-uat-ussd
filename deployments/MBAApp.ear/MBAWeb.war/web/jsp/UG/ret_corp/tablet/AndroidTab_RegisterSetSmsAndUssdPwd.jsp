<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_RegisterSetSmsAndUssdPwd" layout="vertical" bgimagesrc="fb_login_bg.png">

     
         
 <Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
        
     		
     	
			<%@include file="AndroidTab_HeaderNonLoggedin.jsp" %>	
		
	
	<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
                  
          
			<%@include file="AndroidTab_NonLoggedinQuicklink.jsp" %>	
		
			<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

			<Panel id="from" styleclass="Transfers_Panel_Components">
<Label  styleclass="Label_Middle" halign="center">				
							<mba:message key="PWD.set"/>
						</Label>

</Panel>
					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
					<mba:Help/>
					</Panel>


		



 <PWD_STRENGTH_INDICATOR id="PWD_STRENGTH_INDICATOR" 
	PWD_FIELDS="<mba:out name="PWD_FIELDS" object="cache"/>" />" 
	
	
		<PWD_STRENGTH_RULES_CUSTOM id="PWD_STRENGTH_RULES_CUSTOM"
			WEAK_PWD_RULE="<mba:out name="WEAK_PWD_RULE" object="cache"/>" 
		FAIR_PWD_RULE="<mba:out name="FAIR_PWD_RULE" object="cache"/>" 
		STRONG_PWD_RULE="<mba:out name="STRONG_PWD_RULE" object="cache"/>"
		VSTRONG_PWD_RULE="<mba:out name="VSTRONG_PWD_RULE" object="cache"/>"
		MIN_LENGTH_OF_PASSWORD="<mba:out name="MIN_LENGTH_OF_PASSWORD" object="cache"/>"/> 
						


			

	
					<mba:cget name="NEXT_CHANNEL_PAGE" var="flag" />
					<mba:choose>
		<mba:when test="${flag eq 'SMSUSSD' }">
		<Panel id="from" styleclass="SelfEnrollPanel_third" layout="horizontal">

						<Label styleclass="BEN_LBL_accDetleftBold"><mba:message key="Selfenroll.SMS.msg"/></Label>

						

					</Panel>
					<Panel id="from"  layout="horizontal" styleclass="SelfEnrollPanel_third" >


						<Label styleclass="self_setpws_label"><mba:message key="Selfenroll.newSMS.pwd"/></Label>

						<Input id="LginNewPwd" name="LginNewPwd" type="password" size="25"  styleclass="textbox_small" />
						
						
						 <Label id="PWDIndicatorLabel_loginPwd" styleclass="pwdindicator_label_self"  marginleft="1%">
							<mba:message key="PWD.strength"/>
						</Label>
						
						 <Label id="PWDIndicator_loginPwd"  styleclass="selfEnroll_labelStyle" >
							
						</Label>
						
						<Panel id="from" width="30%" >
						 <PwdCustomIndicatorLoginPwd id="PwdCustomIndicator_loginPwd" value="1"/>    
						</Panel>
		
					</Panel>


	<Panel id="from"  layout="horizontal" styleclass="SelfEnrollPanel_third" >

						<Label styleclass="self_setpws_label"><mba:message key="Selfenroll.confirmSMS.pwd"/></Label>

						<Input id="ConfrmLginNewPwd" name="ConfrmLginNewPwd" type="password" size="25"  styleclass="textbox_small" />
						
					</Panel>

<Panel id="from" styleclass="SelfEnrollPanel_third" layout="horizontal" >

						<Label styleclass="BEN_LBL_accDetleftBold"><mba:message key="Selfenroll.newUSSD.msg"/></Label>

						
					</Panel>
					

 <Panel id="from"  layout="horizontal" styleclass="SelfEnrollPanel_third" >


						<Label styleclass="self_setpws_label"><mba:message key="Selfenroll.newUSSD"/></Label>

						<Input id="USSDPwd" name="USSDPwd" type="password" size="25" styleclass="textbox_small" />
					
					</Panel>


	<Panel id="from" layout="horizontal" styleclass="SelfEnrollPanel_third" >

						<Label styleclass="self_setpws_label"><mba:message key="SelfEnroll.confirmUSSD"/></Label>

						<Input id="cnfrmnewUSSD" name="cnfrmnewUSSD" type="password" size="25"  styleclass="textbox_small" />
						
					</Panel>
					</mba:when>
						
					
<mba:when test="${flag eq 'USSD' }">  

<Panel id="from" styleclass="SelfEnrollPanel_third" layout="horizontal">

						<Label styleclass="BEN_LBL_accDetleftBold"><mba:message key="Selfenroll.newUSSD.msg"/></Label>

						
					</Panel>
					
 
 <Panel id="from"  layout="horizontal" styleclass="SelfEnrollPanel_third" >


						<Label styleclass="self_setpws_label"><mba:message key="Selfenroll.newUSSD"/></Label>

						<Input id="USSDPwd" name="USSDPwd" type="password" size="25" styleclass="textbox_small" />
					
					</Panel>


	<Panel id="from" layout="horizontal" styleclass="SelfEnrollPanel_third" >

						<Label styleclass="self_setpws_label"><mba:message key="SelfEnroll.confirmUSSD"/></Label>

						<Input id="cnfrmnewUSSD" name="cnfrmnewUSSD" type="password" size="25" styleclass="textbox_small" />
						
					</Panel>
</mba:when>







					<mba:when test="${flag eq 'SMS' }">
	<Panel id="from" layout="horizontal"  styleclass="SelfEnrollPanel_third" >

						<Label styleclass="self_setpws_label"><mba:message key="Selfenroll.newSMS.pwd"/></Label>

						<Input id="LginNewPwd" name="LginNewPwd" type="password" size="25" styleclass="textbox_small"/>
						 <Label id="PWDIndicatorLabel_loginPwd" styleclass="pwdindicator_label_self"  marginleft="1%">
								<mba:message key="PWD.strength"/>
						</Label>
						
						 <Label id="PWDIndicator_loginPwd"  styleclass="selfEnroll_labelStyle" >
							
						</Label>
						<Panel id="from" width="30%" >
						 <PwdCustomIndicatorLoginPwd id="PwdCustomIndicator_loginPwd" value="1"/>    
					
				</Panel>	 
					</Panel>

<Panel id="from" layout="horizontal" styleclass="SelfEnrollPanel_third" >

						<Label styleclass="self_setpws_label"><mba:message key="Selfenroll.confirmSMS.pwd"/></Label>

						<Input id="cnfrmnewUSSD" name="cnfrmnewUSSD" type="password" size="25"  styleclass="textbox_small" />
						
					</Panel>


				</mba:when>
				<mba:otherwise>
<jsp:forward page="AndroidTab_RegisterOnlineAccountSelection.jsp"></jsp:forward>
</mba:otherwise>
</mba:choose>

					<Panel id="buttons" styleclass="SelfEnrollPanel_third"
						sepspacing="0" layout="horizontal" >
						<mba:choose>
						  <mba:when test="${BUILD_TYPE eq 'OTP' }">
						<Button id="CancelRq" name="CancelRq" type="button"  value="CancelRq" bgimagesrc="secondary_action_grey.png"
							anchor="AndroidTab_LoginRq" 
							styleclass="Button_rightGrey_TransferMain">
							<mba:message key="Selfenroll.Cancel.Button"/>
							
						</Button>
						</mba:when>
						<mba:otherwise>
						<Button id="CancelRq" name="CancelRq" type="button"  value="CancelRq" bgimagesrc="secondary_action_grey.png"
							anchor="AndroidTab_LoginRqPassword" 
							styleclass="Button_rightGrey_TransferMain">
							</Button>
							<mba:message key="Selfenroll.Cancel.Button"/>
							
						</mba:otherwise>
						</mba:choose>
						<Button id="ContinueRq" name="ContinueRq" type="submit" value="ContinueRq" 
							bgimagesrc="primary_action_blue.png"							
							 styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="Selfenroll.Continue.Button"/>
						</Button>
					</Panel>		
			<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_RegisterSetSmsAndUssdPwd" hidden="1" />
	<Input type="text" name="CLICKED" id="CLICKED" value="LOGIN" hidden="1" /> 		
<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</Panel>

</Panel>
</Panel>			

</Viewcontainer>
