<%@ include file="CommonInclude.jsp"%><Viewcontainer
	bgimagesrc="marker_default.png" id="Panel_ApplyDebitCardSuccess"
	pagetype="New" styleclass="clsFMBViewcontainer">
<Panel id="pnl_master" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header" styleclass="clsFMBModuleHeaderPanel">
<Panel id="pnl_modulelabel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
		key="Panel.Label.ApplyDebitCard" /></Label></Panel></Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">
<Panel id="success_mesg" styleclass="clsFMBMailsDetailsPanel">
<Label id="Display" styleclass="clsFMBLabelMedium"><mba:out
		name="SUCCESS_MESSAGE" object="cache" /></Label></Panel>
<Panel id="account_panel" styleclass="clsFMBRowStyle">
<Panel id="panel_account_module" styleclass="clsFMBElementStyle1">
<Label id="account_label" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.AccountNo" /></Label></Panel>
<Panel id="account_val_panel" styleclass="clsFMBElementStyle2">
<Label entity="ACCOUNTID" id="UACCOUNT" name="UACCOUNT"
	styleclass="clsFMBLabelMedium"><mba:out name="account_input2"
		object="cache" entity="ACCOUNTID"/></Label></Panel></Panel>
<Panel id="name_on_card_panel" styleclass="clsFMBRowStyle">
<Panel id="name_on_card_panel_label" styleclass="clsFMBElementStyle1">
<Label id="name_on_card_label" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.NameOnCard" /></Label></Panel>
<Panel id="name_on_card_val" styleclass="clsFMBElementStyle2">
<Label id="NAMEONCARD" name="NAMEONCARD" styleclass="clsFMBLabelMedium"><mba:out
		name="name_on_card_input" object="cache" /></Label></Panel></Panel>
<Panel id="card_type_panel" styleclass="clsFMBRowStyle">
<Panel id="card_type_panel_display" styleclass="clsFMBElementStyle1">
<Label id="card_type_label" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.CardType" /></Label></Panel>
<Panel id="name_on_card_panel_val" styleclass="clsFMBElementStyle2">
<Label id="UCARDTYPE" name="UCARDTYPE" styleclass="clsFMBLabelMedium"><mba:out
		name="card_type_input" object="cache" /></Label></Panel></Panel>
<Panel id="button_panel" styleclass="clsFMBFormTwoButton"
	widget-id="FMBFormTwoButton_sivanagaraju_k">
<Button anchor="Panel_DebitCardMenu" id="ok" name="ok"
	styleclass="clsFMBContinueButton" type="button">
	<mba:message key="Panel.Button.Ok" />
</Button>
</Panel></Panel></Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" />
</SessKey>
<mba:mbparam />
</Viewcontainer>