<%@ include file="CommonInclude.jsp"%><Viewcontainer
	bgimagesrc="marker_default.png" id="Panel_BlockDebitCardSuccess"
	pagetype="New" styleclass="clsFMBViewcontainer">
<Panel id="pnl_master" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header" styleclass="clsFMBModuleHeaderPanel">
<Panel id="pnl_modulelabel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
		key="Panel.Label.BlockDebitCard" /></Label></Panel></Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">
<Panel id="success_mesg" styleclass="clsFMBMailsDetailsPanel">
<Label id="Display" styleclass="clsFMBLabelMedium"><mba:out
		name="SUCCESS_MESSAGE" object="cache" /></Label></Panel>
<Panel id="pbl_FromDetails" styleclass="clsFMBRowStyle">
<Panel id="pnl_from" styleclass="clsFMBElementStyle1">
<Label id="lbl_from" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.AccountNo" /></Label></Panel>
<Panel id="pnl_fromvalue" styleclass="clsFMBElementStyle2">
<Label entity="ACCOUNTID" id="account_value"
	styleclass="clsFMBLabelMedium"><mba:out
		name="ACCOUNTID" object="cache" entity="ACCOUNTID"/></Label></Panel></Panel>
<Panel id="pnl_Date" styleclass="clsFMBRowStyle">
<Panel id="pnl_lbldate" styleclass="clsFMBElementStyle1">
<Label id="card_no_label" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.DebitCardNo" /></Label></Panel>
<Panel id="pnl_datevalue" styleclass="clsFMBElementStyle2">
<Label entity="DEBITCARDNO" id="card_no_value"
	styleclass="clsFMBLabelMedium"><mba:out
		value="${ValueObject3[card_number_input] }"  entity="DEBITCARDNO"/></Label></Panel></Panel>
<Panel id="pnl_Amount" styleclass="clsFMBRowStyle">
<Panel id="pnl_lblamt" styleclass="clsFMBElementStyle1">
<Label id="reason_label" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.Reason" /></Label></Panel>
<Panel id="pnl_amtval" styleclass="clsFMBElementStyle2">
<Label id="reason_value" styleclass="clsFMBLabelMedium">${RBAD[reason_input].description }</Label></Panel></Panel>
<Panel id="button_panel" styleclass="clsFMBFormTwoButton"
	widget-id="FMBFormTwoButton_sivanagaraju_k">
<Button anchor="Panel_ServiceRqs" id="ok" name="ok"
	styleclass="clsFMBContinueButton" type="button">
	<mba:message key="Panel.Button.Ok" />
</Button>
</Panel></Panel></Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam /></Viewcontainer>