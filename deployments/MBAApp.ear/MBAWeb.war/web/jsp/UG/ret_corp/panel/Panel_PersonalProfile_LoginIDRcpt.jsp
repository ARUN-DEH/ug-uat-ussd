<%@ include file="CommonInclude.jsp"%><Viewcontainer
	id="Panel_PersonalProfile_LoginIDRcpt" pagetype="new"
	styleclass="clsFMBViewcontainer">
<Panel id="pnl_master" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header" styleclass="clsFMBModuleHeaderPanel">
<Panel id="pnl_modulelabel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
		key="UserProfile.UpdateChannelLoginID.Header" /></Label></Panel></Panel>
<Panel id="pnl_body" styleclass="clsFMBBodyPanel">
<Panel id="pnl_successMsg" styleclass="clsFMBSummaryLabel">
<Label id="lbl_successmsg" styleclass="clsFMBLabelMedium"><mba:out
		name="messageDesc" object="cache" /></Label></Panel>
<Panel id="pnl_buttons" styleclass="clsFMBButtonPanel">
<Button anchor="PersonalizeMenuPage"
	id="PersonalProfileUpdateLoginIDSuccess"
	styleclass="clsFMBContinueButton" type="button">
	<mba:message key="UserProfile.UpdateChannelLoginID.OkButton" />
</Button>
</Panel></Panel></Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam /></Viewcontainer>