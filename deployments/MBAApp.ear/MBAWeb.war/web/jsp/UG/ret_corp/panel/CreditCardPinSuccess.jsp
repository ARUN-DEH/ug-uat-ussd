<%@ include file="CommonInclude.jsp"%><Viewcontainer
	bgimagesrc="marker_default.png" id="CreditCardPinSuccess"
	pagetype="New" styleclass="clsFMBViewcontainer">
<Panel id="pnl_master" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header" styleclass="clsFMBModuleHeaderPanel">
<Panel id="pnl_modulelabel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
	key="Panel.Label.CreditCardPin" /></Label>
</Panel>
</Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">
<Panel id="success_mesg" styleclass="clsFMBSummaryLabel">
<Label id="Display" styleclass="clsFMBLabelMedium"><mba:out
	name="SUCCESS_MESSAGE" object="cache" /></Label>
</Panel>
<Panel id="Panel_accounts" styleclass="clsFMBRowStyle">
<Panel id="accounts1" styleclass="clsFMBElementStyle1">
<Label id="accountNumberLabel" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.AccountNo" /></Label>
</Panel>
<Panel id="account_input" styleclass="clsFMBElementStyle2">
<Label entity="ACCOUNTID" id="accountNumberValue"
	styleclass="clsFMBLabelMedium"><mba:out
	name="CREDITCARDACCT" object="cache" entity="CREDITCARDNO"/></Label>
</Panel>
</Panel>

<Panel id="pnl_remarks" styleclass="clsFMBRowStyle">
<Panel id="pnl_message" styleclass="clsFMBElementStyle1">
<Label id="lbl_Message" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.Remarks" /></Label>
</Panel>
<Panel id="pnl_remvalue" styleclass="clsFMBElementStyle2">
<Label id="remarks_input" styleclass="clsFMBLabelMedium"><mba:out
	name="Remarks" object="cache" /></Label>
</Panel>
</Panel>
<Panel id="button_panel" styleclass="clsFMBFormTwoButton"
	widget-id="FMBFormTwoButton_sivanagaraju_k">
<Button anchor="Panel_ServiceRqs" id="ok" name="ok"
	styleclass="clsFMBContinueButton" type="button"><mba:message
	key="Panel.Button.Ok" /></Button>
</Panel>
</Panel>
</Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" />
</SessKey>
<mba:mbparam />
</Viewcontainer>