<%@ include file="CommonInclude.jsp"%><Viewcontainer
	bgimagesrc="marker_default.png"
	id="Panel_PersonalProfile_UpdateLoginID" pagetype="new"
	styleclass="clsFMBViewcontainer">
<Panel id="pnl_master" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header" styleclass="clsFMBModuleHeaderPanel">
<Panel id="pnl_modulelabel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
		key="UserProfile.UpdateChannelLoginID.Header" /></Label></Panel>
<Panel id="pnl_help" styleclass="clsFMBHelpPanel"></Panel></Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">
<Panel id="pnl_MasterID" styleclass="clsFMBRowStyle">
<Panel id="pnllbl_MasterID" styleclass="clsFMBElementStyle1">
<Label id="lbl_MasterID" styleclass="clsFMBLabel"><mba:message
		key="UserProfile.UpdateChannelLoginID.MasterId" /></Label></Panel>
<Panel id="pnlval_MasterID" styleclass="clsFMBElementStyle2">
<Label id="lblval_MasterID" styleclass="clsFMBLabel"><mba:out
		name="USER_ID" object="cache" scope="session" /></Label></Panel></Panel>
<Panel id="chnllgnidtbl" styleclass="clsFMBoverallTablepanel">
<Panel id="header" styleclass="clsFMBTable">
<Panel id="headerchannellblpnl" styleclass="clsFMBTableHeader50pc">
<Label id="channellbl" styleclass="clsFMBTableHeaderLabel"><mba:message
		key="UserProfile.UpdateChannelLoginID.Channel" /></Label></Panel>
<Panel id="headeruseridlblpnl" styleclass="clsFMBTableHeader50pc">
<Label id="useridlbl" styleclass="clsFMBTableHeaderLabel"><mba:message
		key="UserProfile.UpdateChannelLoginID.UserId" /></Label></Panel></Panel>
<mba:forEach items="${valueObject7}" var="variable" varStatus="position">


<Panel id="pnl_btn1" styleclass="clsFMBVerticalPanel_buttons">
<Button anchor="Panel_PersonalProfile_UpdateLoginID_Contd&amp;position=${position.index}"
	id="Button_01" name="Button_01" styleclass="clsFMBListButtons"
	type="button">${variable.LINKEDCHANNEL}  ${variable.CHANNELUSERID}
</Button>
</Panel>

	
</mba:forEach></Panel></Panel></Panel>
<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam /></Viewcontainer>