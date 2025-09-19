<%@ include file="CommonInclude.jsp"%><Viewcontainer
	id="Panel_SelfEnrollSmsAndUssdPwd" pagetype="New"
	styleclass="clsFMBViewcontainer">
<Panel id="pnl_master" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"
	widget-id="LoggedInHeaderWidget_prathamesh_r"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header" styleclass="clsFMBModuleHeaderPanel">
<Panel id="pnl_modulelable" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
		key="PWD.set" /></Label></Panel>
<Panel id="pnl_Help" styleclass="clsFMBHelpPanel">
<mba:Help /></Panel>
<PWD_STRENGTH_INDICATOR PWD_FIELDS="${PWD_FIELDS}"
	id="PWD_STRENGTH_INDICATOR" styleclass="abc"></PWD_STRENGTH_INDICATOR>
<PWD_STRENGTH_RULES_CUSTOM FAIR_PWD_RULE="${FAIR_PWD_RULE}"
	MIN_LENGTH_OF_PASSWORD="${MIN_LENGTH_OF_PASSWORD}"
	STRONG_PWD_RULE="${STRONG_PWD_RULE}"
	VSTRONG_PWD_RULE="${VSTRONG_PWD_RULE}" WEAK_PWD_RULE="${WEAK_PWD_RULE}"
	id="PWD_STRENGTH_RULES_CUSTOM" styleclass="abc"></PWD_STRENGTH_RULES_CUSTOM></Panel>

<Panel id="body_panel" styleclass="clsFMBBodyPanel">
<mba:cget name="NEXT_CHANNEL_PAGE" var="flag" />
<mba:choose>
<mba:when test="${flag eq 'SMSUSSD' }">
<Panel id="pnl_smspanel" styleclass="clsFMBTwoLabelsPanel">
<Label id="pnl_smslabel" styleclass="clsFMBLabelMedium"><mba:message
		key="Selfenroll.SMS.msg" /></Label></Panel>
<Panel id="pnl_newsmspwd" styleclass="clsFMBRowStyle">
<Panel id="pnl_newsmspwdlabel" styleclass="clsFMBElementStyle1">
<Label id="lbl_newpin" styleclass="clsFMBLabel"><mba:message
		key="Selfenroll.newSMS.pwd" /></Label></Panel>
<Panel id="pnl_newsmspwdvalue" styleclass="clsFMBElementStyle2">
<Input id="LginNewPwd" name="LginNewPwd"
	styleclass="clsFMBPasswordTextbox" type="password"></Input></Panel></Panel>
<Panel hidden="1" id="password_indicator"
	styleclass="clsFMBPasswrdStrngthStyle"
	widget-id="PPassword_prathamesh_r">
<PwdCustomIndicatorLoginPwd id="PwdCustomIndicator_loginPwd"
	name="PwdCustomIndicator_loginPwd" styleclass="abc" value="1"></PwdCustomIndicatorLoginPwd></Panel>
<Panel id="pnl_confirmnewsmspwd" styleclass="clsFMBRowStyle">
<Panel id="pnl_confirmnewsmspwdlabel" styleclass="clsFMBElementStyle1">
<Label id="lbl_confirmNewloginpwdlabel" styleclass="clsFMBLabel"><mba:message
		key="Selfenroll.confirmSMS.pwd" /></Label></Panel>
<Panel id="pnl_confirmnewsmspwdvalue" styleclass="clsFMBElementStyle2">
<Input id="ConfrmLginNewPwd" name="ConfrmLginNewPwd"
	styleclass="clsFMBPasswordTextbox" type="password"></Input></Panel></Panel>
<Panel id="pnl_ussdpanel" styleclass="clsFMBTwoLabelsPanel">
<Label id="pnl_ussdlabel" styleclass="clsFMBLabelMedium"><mba:message
		key="Selfenroll.newUSSD.msg" /></Label></Panel>
<Panel id="pnl_newussdpin" styleclass="clsFMBRowStyle">
<Panel id="pnl_new_ussdpinlabel" styleclass="clsFMBElementStyle1">
<Label id="lbl_new_txnpwd" styleclass="clsFMBLabel"><mba:message
		key="Selfenroll.newUSSD" /></Label></Panel>
<Panel id="pnl_new_ussdpinvalue" styleclass="clsFMBElementStyle2">
<Input id="USSDPwd" name="USSDPwd" styleclass="clsFMBPasswordTextbox"
	type="password"></Input></Panel></Panel>
<Panel id="pnl_ussdconfirmpin" styleclass="clsFMBRowStyle">
<Panel id="pnl_confirm_ussdpin" styleclass="clsFMBElementStyle1">
<Label id="lbl_txn_pwdlabel" styleclass="clsFMBLabel"><mba:message
		key="SelfEnroll.confirmUSSD" /></Label></Panel>
<Panel id="pnl_confirm_ussdpinvalue" styleclass="clsFMBElementStyle2">
<Input id="cnfrmnewUSSD" name="cnfrmnewUSSD"
	styleclass="clsFMBPasswordTextbox" type="password"></Input></Panel></Panel>
</mba:when>
<mba:when test="${flag eq 'USSD' }">
<Panel id="pnl_ussdpanel" styleclass="clsFMBTwoLabelsPanel">
<Label id="pnl_ussdlabel" styleclass="clsFMBLabelMedium"><mba:message
		key="Selfenroll.newUSSD.msg" /></Label></Panel>
<Panel id="pnl_newussdpin" styleclass="clsFMBRowStyle">
<Panel id="pnl_new_ussdpinlabel" styleclass="clsFMBElementStyle1">
<Label id="lbl_new_txnpwd" styleclass="clsFMBLabel"><mba:message
		key="Selfenroll.newUSSD" /></Label></Panel>
<Panel id="pnl_new_ussdpinvalue" styleclass="clsFMBElementStyle2">
<Input id="USSDPwd" name="USSDPwd" styleclass="clsFMBPasswordTextbox"
	type="password"></Input></Panel></Panel>
<Panel id="pnl_ussdconfirmpin" styleclass="clsFMBRowStyle">
<Panel id="pnl_confirm_ussdpin" styleclass="clsFMBElementStyle1">
<Label id="lbl_txn_pwdlabel" styleclass="clsFMBLabel"><mba:message
		key="SelfEnroll.confirmUSSD" /></Label></Panel>
<Panel id="pnl_confirm_ussdpinvalue" styleclass="clsFMBElementStyle2">
<Input id="cnfrmnewUSSD" name="cnfrmnewUSSD"
	styleclass="clsFMBPasswordTextbox" type="password"></Input></Panel></Panel>
</mba:when>
<mba:when test="${flag eq 'SMS' }">
<Panel id="pnl_smspanel" styleclass="clsFMBTwoLabelsPanel">
<Label id="pnl_smslabel" styleclass="clsFMBLabelMedium"><mba:message
		key="Selfenroll.SMS.msg" /></Label></Panel>
<Panel id="pnl_newsmspwd" styleclass="clsFMBRowStyle">
<Panel id="pnl_newsmspwdlabel" styleclass="clsFMBElementStyle1">
<Label id="lbl_newpin" styleclass="clsFMBLabel"><mba:message
		key="Selfenroll.newSMS.pwd" /></Label></Panel>
<Panel id="pnl_newsmspwdvalue" styleclass="clsFMBElementStyle2">
<Input id="LginNewPwd" name="LginNewPwd"
	styleclass="clsFMBPasswordTextbox" type="password"></Input></Panel></Panel>
<Panel hidden="1" id="password_indicator"
	styleclass="clsFMBPasswrdStrngthStyle"
	widget-id="PPassword_prathamesh_r">
<PwdCustomIndicatorLoginPwd id="PwdCustomIndicator_loginPwd"
	name="PwdCustomIndicator_loginPwd" styleclass="abc" value="1"></PwdCustomIndicatorLoginPwd></Panel>
<Panel id="pnl_confirmnewsmspwd" styleclass="clsFMBRowStyle">
<Panel id="pnl_confirmnewsmspwdlabel" styleclass="clsFMBElementStyle1">
<Label id="lbl_confirmNewloginpwdlabel" styleclass="clsFMBLabel"><mba:message
		key="Selfenroll.confirmSMS.pwd" /></Label></Panel>
<Panel id="pnl_confirmnewsmspwdvalue" styleclass="clsFMBElementStyle2">
<Input id="ConfrmLginNewPwd" name="ConfrmLginNewPwd"
	styleclass="clsFMBPasswordTextbox" type="password"></Input></Panel></Panel>
</mba:when>
<mba:otherwise>
<jsp:forward page="Panel_SelfEnrollAccountSelections.jsp"></jsp:forward>
</mba:otherwise>
</mba:choose>
<mba:hook
	key="LABEL|#document.Panel_SelfEnrollSmsAndUssdPwd.pnl_master.body_panel.buttonLabel"
	pageName="Panel_SelfEnrollSmsAndUssdPwd" /></Panel></Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam /></Viewcontainer>