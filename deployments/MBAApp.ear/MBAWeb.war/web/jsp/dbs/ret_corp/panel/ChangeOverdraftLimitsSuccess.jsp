<%@ include file="CommonInclude.jsp"%><Viewcontainer
	bgimagesrc="marker_default.png" id="ChangeOverdraftLimitsSuccess"
	pagetype="New" styleclass="clsFMBViewcontainer">
<Panel id="pnl_master" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header" styleclass="clsFMBModuleHeaderPanel">
<Panel id="pnl_modulelabel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
	key="Panel.Label.OverDraftLimits" /></Label>
</Panel>
</Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">
<Panel id="success_mesg" styleclass="clsFMBSummaryLabel">
<Label id="Display" styleclass="clsFMBLabelMedium"><mba:out
	name="SUCCESS_MESSAGE" object="cache" /></Label>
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