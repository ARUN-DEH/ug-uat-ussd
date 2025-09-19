<%@ include file="CommonInclude.jsp"%>

<Viewcontainer bgimagesrc="marker_default.png" id="Panel_ChangeDebitCardPinConf"
	pagetype="new" stylesheet="clsFMBViewcontainer">
<Panel id="pnl_master" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header" styleclass="clsFMBModuleHeaderPanel">
<Panel id="pnl_modulelabel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
		key="Panel.Label.Changepin" /></Label></Panel>
<Panel id="pnl_help" styleclass="clsFMBHelpPanel">
<mba:Help /></Panel></Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">

<Panel id="account_panel" styleclass="clsFMBRowStyle">
<Panel id="panel_account_module" styleclass="clsFMBElementStyle1">
<Label id="account_label" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.AccountNo" /></Label></Panel>
<Panel id="account_val_panel" styleclass="clsFMBElementStyle2">
<Label id="account_id" styleclass="clsFMBLabelMedium"><mba:out
		name="ACCOUNTID" object="cache" entity="ACCOUNTID"/></Label></Panel></Panel>
<Panel id="debitcardpanel" styleclass="clsFMBRowStyle">
<Panel id="debitcardpanel_panel_label" styleclass="clsFMBElementStyle1">
<Label id="debitcard" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.DebitCardNo" /></Label></Panel>
<Panel id="Panel_debitcarval" styleclass="clsFMBElementStyle2">
<Label id="DebitcardVal" styleclass="clsFMBLabelMedium"><mba:out
		value="${ValueObject3[debitcard] }"  entity="DEBITCARDNO"/></Label></Panel></Panel>
<Panel id="cardPinPanel" styleclass="clsFMBRowStyle">
<Panel id="cardPin_panel_display" styleclass="clsFMBElementStyle1">
<Label id="cardPin" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.newpin" /></Label></Panel>
<Panel id="cardPinPanel" styleclass="clsFMBElementStyle2">
<Label id="cardPindisplay" styleclass="clsFMBLabelMedium"><mba:out
		name="newpin" object="cache" /></Label></Panel></Panel>
<Panel id="module_auth_panel" styleclass="clsFMBAuthPanel">
<mba:authorization /></Panel>
<Panel id="panel_cancel" styleclass="clsFMBFormTwoButton">
<Button anchor="Panel_DebitCardMenu" id="cancel_button" name="Button"
	styleclass="clsFMBButtonCancel" type="button">
	<mba:message key="Panel.Button.Cancel" />
</Button>
<Button id="SubmitToHost" name="SubmitToHost"
	styleclass="clsFMBContinueButton" type="submit">
	<mba:message key="Panel.Label.SubmittoHost" />
</Button>
</Panel>



</Panel></Panel>
<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam /></Viewcontainer>