<%@ include file="CommonInclude.jsp"%><Viewcontainer
	bgimagesrc="marker_default.png"
	id="Panel_PersonalProfile_UpdateLoginIDContd" pagetype="new"
	styleclass="clsFMBViewcontainer">
<Panel id="pnl_master" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header" styleclass="clsFMBModuleHeaderPanel">
<Panel id="pnl_modullabel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
		key="UserProfile.UpdateChannelLoginID.Header" /></Label></Panel>
<Panel id="pnl_help" styleclass="clsFMBHelpPanel"></Panel></Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">
<Panel id="pnl_masterID" styleclass="clsFMBRowStyle">
<Panel id="pnllbl_MasterID" styleclass="clsFMBElementStyle1">
<Label id="lbl_MasterID" styleclass="clsFMBLabel"><mba:message
		key="UserProfile.UpdateChannelLoginID.MasterId" /></Label></Panel>
<Panel id="pnlval_masterID" styleclass="clsFMBElementStyle2">
<Label id="lblval_MasterID" styleclass="clsFMBLabel"><mba:out
		name="USER_ID" object="cache" scope="session" /></Label></Panel></Panel>
<Panel id="pnl_Channel" styleclass="clsFMBRowStyle">
<Panel id="pnllbl_Channel" styleclass="clsFMBElementStyle1">
<Label id="lbl_Channel" styleclass="clsFMBLabel"><mba:message
		key="UserProfile.UpdateChannelLoginID.Channel" /></Label></Panel>
<Panel id="pnlval_channel" styleclass="clsFMBElementStyle2">
<%-- <mba:hook
	key="LABEL|#document.Panel_PersonalProfile_UpdateLoginIDContd.pnl_master.body_panel.pnl_Channel.pnlval_channel.lblval_channel"
	pageName="Panel_PersonalProfile_UpdateLoginIDContd" /> --%>
	<Label id="lblval_channel" styleclass="clsFMBLabel" textalignment="left" fontcolor="#000000" >
	${valueObject7[position].LINKEDCHANNEL}</Label></Panel></Panel>
<Panel id="pnl_UserID" styleclass="clsFMBRowStyle">
<Panel id="pnllbl_UserID" styleclass="clsFMBElementStyle1">
<Label id="lbl_UserID" styleclass="clsFMBLabel"><mba:message
		key="UserProfile.UpdateChannelLoginID.UserId" /></Label></Panel>
<Panel id="pnlval_UserID" styleclass="clsFMBElementStyle2">
<%-- <mba:hook
	key="INPUT|#document.Panel_PersonalProfile_UpdateLoginIDContd.pnl_master.body_panel.pnl_UserID.pnlval_UserID.USER_ID"
	pageName="Panel_PersonalProfile_UpdateLoginIDContd" /> --%>
	<Input id="USER_ID" name="USER_ID" type="text" styleclass="clsFMBTextbox" fontsize="16" value= "${valueObject7[position].CHANNELUSERID}"></Input></Panel></Panel>
<Panel id="module_auth_panel" styleclass="clsFMBAuthPanel">
<mba:authorization /></Panel>
<Panel id="pnl_buttons" styleclass="clsFMBFormTwoButton">
<Button anchor="Panel_PersonalProfile" id="CancelRq"
	styleclass="clsFMBButtonCancel">
	<mba:message key="UserProfile.UpdateChannelLoginID.CancelButton" />
</Button>
<Button id="UpdateChannelLoginID" name="UpdateChannelLoginID"
	styleclass="clsFMBContinueButton" type="submit">
	<mba:message key="UserProfile.UpdateChannelLoginID.SubmitButton" />
</Button>
</Panel>
<Panel hidden="1" id="pnl_MB_TXN_TYPE" styleclass="clsFMBLabel">
<Input hidden="1" id="MB_TXN_TYPE" name="MB_TXN_TYPE"
	styleclass="clsFMBLAbel" type="text">MB_TXN_TYPE</Input></Panel></Panel></Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam /></Viewcontainer>