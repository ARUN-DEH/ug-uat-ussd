<%@ include file="CommonInclude.jsp"%><Viewcontainer
	bgimagesrc="marker_default.png" id="Panel_RequestATMPinSuccess"
	pagetype="New" styleclass="clsFMBViewcontainer">
<Panel id="pnl_master" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header" styleclass="clsFMBModuleHeaderPanel">
<Panel id="pnl_modulelabel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
	key="Panel.Label.ReissueATMPin" /></Label>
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
	name="account_input_atmpin" object="cache" entity="ACCOUNTID"/></Label>
</Panel>
</Panel>
<Panel id="panel_card_number" styleclass="clsFMBRowStyle">
<Panel id="panel_card_number_panel" styleclass="clsFMBElementStyle1">
<Label id="card_number_label" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.DebitCardNo" /></Label>
</Panel>
<Panel id="panel_card_number_input" styleclass="clsFMBElementStyle2">
<Label entity="CREDITCARDNO" id="card_number_input"
	styleclass="clsFMBLabelMedium"><mba:out
	name="card_number_input_atm" object="cache" entity="DEBITCARDNO"/></Label>
</Panel>
</Panel>
<Panel id="panel_reason" styleclass="clsFMBRowStyle">
<Panel id="panel_reason1" styleclass="clsFMBElementStyle1">
<Label id="reason_label" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.ReasonForReissue" /></Label>
</Panel>
<Panel id="reason_panel_input" styleclass="clsFMBElementStyle2">
<Label id="reason_input" styleclass="clsFMBLabelMedium">${PINR[reason_input_atmpin].description }</Label>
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