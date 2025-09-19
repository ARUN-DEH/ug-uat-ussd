<%@ include file="CommonInclude.jsp"%>

<Viewcontainer bgimagesrc="marker_default.png" id="Panel_ApplyDebitCardPreviewConf"
	pagetype="new" stylesheet="clsFMBViewcontainer">
<Panel id="pnl_master" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header" styleclass="clsFMBModuleHeaderPanel">
<Panel id="pnl_modulelabel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
		key="Panel.Label.ApplyDebitCard" /></Label></Panel>
<Panel id="pnl_help" styleclass="clsFMBHelpPanel">
<mba:Help /></Panel></Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">
<Panel id="pnl_previewConf" styleclass="clsFMBRowStyle">
<Label id="module_label_preview" styleclass="clsFMBLabelMedium"></Label></Panel>
<Panel id="account_panel" styleclass="clsFMBRowStyle">
<Panel id="panel_account_module" styleclass="clsFMBElementStyle1">
<Label id="account_label" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.AccountNo" /></Label></Panel>
<Panel id="account_val_panel" styleclass="clsFMBElementStyle2">
<Label id="account_id" styleclass="clsFMBLabelMedium"><mba:out
		name="account_input2" object="cache" entity="ACCOUNTID"/></Label></Panel></Panel>
<Panel id="name_on_card_panel" styleclass="clsFMBRowStyle">
<Panel id="name_on_card_panel_label" styleclass="clsFMBElementStyle1">
<Label id="name_on_card_label" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.NameOnCard" /></Label></Panel>
<Panel id="name_on_card_val" styleclass="clsFMBElementStyle2">
<Label id="name_on_card" styleclass="clsFMBLabelMedium"><mba:out
		name="name_on_card_input" object="cache" /></Label></Panel></Panel>
<Panel id="card_type_panel" styleclass="clsFMBRowStyle">
<Panel id="card_type_panel_display" styleclass="clsFMBElementStyle1">
<Label id="card_type_label" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.CardType" /></Label></Panel>
<Panel id="name_on_card_panel_val" styleclass="clsFMBElementStyle2">
<Label id="card_type" styleclass="clsFMBLabelMedium"><mba:out
		name="card_type_input" object="cache" /></Label></Panel></Panel>
<Panel id="module_auth_panel" styleclass="clsFMBAuthPanel">
<mba:authorization /></Panel>
<Panel id="panel_cancel" styleclass="clsFMBFormTwoButton">
<Button anchor="Panel_DebitCardMenu" id="cancel_button" name="Button"
	styleclass="clsFMBButtonCancel" type="button">
	<mba:message key="Panel.Button.Cancel" />
</Button>
<Button id="SubmitToRm" name="SubmitToRm"
	styleclass="clsFMBContinueButton" type="submit">
	<mba:message key="Panel.Button.Submit.RM" />
</Button>
</Panel></Panel></Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam /></Viewcontainer>