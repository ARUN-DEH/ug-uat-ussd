<%@ include file="CommonInclude.jsp"%><Viewcontainer
	id="Panel_SelfEnrollOtherChannelsSuccess" pagetype="New"
	styleclass="clsFMBViewcontainer">
<Panel id="master_panel" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header" styleclass="clsFMBModuleHeaderPanel">
<Panel id="pnl_modulelable" styleclass="clsFMBModulecontentpnl_login">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
		key="Panel.Register.OtherChannels" /></Label></Panel>
<Panel id="pnl_Help" styleclass="clsFMBHelpPanel">
<mba:Help /></Panel></Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">
<mba:hook
	key="LABEL|#document.Panel_SelfEnrollOtherChannelsSuccess.master_panel.body_panel.channelslabel"
	pageName="Panel_SelfEnrollOtherChannelsSuccess" />
<mba:hook
	key="LABEL|#document.Panel_SelfEnrollOtherChannelsSuccess.master_panel.body_panel.buttonspanel"
	pageName="Panel_SelfEnrollOtherChannelsSuccess" /></Panel></Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam /></Viewcontainer>