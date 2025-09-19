<%@ include file="CommonInclude.jsp"%><Viewcontainer
	id="Panel_AlreadyEbankConfirm" pagetype="New"
	styleclass="clsFMBViewcontainer">
<Panel id="master_panel" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_HeaderNonLoggedIn.jsp"%></Panel>
<Panel id="module_header" styleclass="clsFMBModuleHeaderPanel">
<Panel id="module_panel" styleclass="clsFMBModulecontentpnl_login">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
	key="Panel.Label.Welcomelabel" /></Label>
</Panel>
<Panel id="help_panel" styleclass="clsFMBHelpPanel">
<mba:Help />
</Panel>
</Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">
<mba:set var="channels" value="${INDIVIDUAL_IDS}" />
<mba:choose>
	<mba:when test="${channels['G']}">
		<Panel id="existingmessage_panel" styleclass="clsFMBRowStyle">
		<Label id="existingmessage_label" styleclass="clsFMBLabelMedium_mails"><mba:message
			key="Panel.Label.ExistingMessage" /></Label>
		</Panel>
		<mba:choose>
		<mba:when  test="${buildtype eq 'Pwd'}">	
		<Panel id="button_panel" styleclass="clsFMBSingleButtonPanel">
				<Button anchor="Panel_LoginRq" id="SelfEnrollAlrdyEbankNoRegister" name="SelfEnrollAlrdyEbankNoRegister" 
				styleclass="clsFMBSingleButtonSelfEnroll" type="button"><mba:message
			key="Button.success" /></Button>
		</Panel>
		</mba:when>
		<mba:otherwise>	
		<Panel id="button_panel" styleclass="clsFMBSingleButtonPanel">
				<Button anchor="Panel_LoginRq_UserPwd" id="SelfEnrollAlrdyEbankNoRegister" name="SelfEnrollAlrdyEbankNoRegister" 
				styleclass="clsFMBSingleButtonSelfEnroll" type="button"><mba:message
			key="Button.success" /></Button>
		</Panel>
		</mba:otherwise>
		</mba:choose>
	</mba:when>
	<mba:otherwise>
		<Panel id="mbenrollmessage_panel" styleclass="clsFMBRowStyle">
		<Label id="mbenrollmessage_label" styleclass="clsFMBLabelMedium_mails"><mba:message
			key="Panel.Label.MBEnrollMessage" /></Label>
		</Panel>
		<Panel id="button_panel" styleclass="clsFMBFormTwoButton">
		<mba:choose>
		<mba:when  test="${buildtype eq 'Pwd'}">	
		<Button anchor="Panel_LoginRq_UserPwd" id="SelfEnrollAlrdyEbankNoRegister" name="SelfEnrollAlrdyEbankNoRegister"
			styleclass="clsFMBButtonCancel" type="button"><mba:message
			key="Button.No" /></Button>
		</mba:when>
		<mba:otherwise>
		<Button anchor="Panel_LoginRq" id="SelfEnrollAlrdyEbankNoRegister" name="SelfEnrollAlrdyEbankNoRegister"
			styleclass="clsFMBButtonCancel" type="button"><mba:message
			key="Button.No" /></Button>
		</mba:otherwise>
		</mba:choose>	
		<Button id="SelfEnrollAlrdyEbankRegister" name="SelfEnrollAlrdyEbankRegister"
			styleclass="clsFMBContinueButton" type="submit"><mba:message
			key="Button.Yes" /></Button>
		</Panel>
	</mba:otherwise>
</mba:choose>

</Panel>
</Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" />
</SessKey>
<mba:mbparam />
</Viewcontainer>