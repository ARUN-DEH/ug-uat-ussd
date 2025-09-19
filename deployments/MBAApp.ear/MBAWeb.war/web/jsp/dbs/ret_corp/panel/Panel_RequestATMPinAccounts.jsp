<%@ include file="CommonInclude.jsp"%><Viewcontainer
	bgimagesrc="marker_default.png" id="Panel_RequestATMPinAccounts"
	pagetype="New" styleclass="clsFMBViewContainer">
<Panel id="pnl_master" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header" styleclass="clsFMBModuleHeaderPanel">
<Panel id="pnl_modulelabel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
	key="Panel.Label.ReissueATMPin" /></Label>
</Panel>
<Panel id="pnl_help" styleclass="clsFMBHelpPanel">
<mba:Help />
</Panel>
<Panel id="pnl_fav" styleclass="clsFMBFavPanel">
<mba:favorite />
</Panel>
</Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">
<Panel id="account_panel" styleclass="clsFMBRowStyle">
<Panel id="account_display" styleclass="clsFMBElementStyle1">
<Label id="account_text" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.AccountNo" /></Label>
</Panel>
<Panel id="account_input" styleclass="clsFMBElementStyle2">
<Select id="account_input_atmpin" name="account_input_atmpin"
	styleclass="clsFMBFromAcctDropDown" viewmode="picker">
	<mba:forEach items="${ValueObject1}" var="variable"
		varStatus="position">
		<Option value="<mba:out value="${variable.accountNumber}"  />"><mba:out
			value="${variable.accountNumber}" entity="ACCOUNTID" /></Option>
	</mba:forEach>
</Select>
</Panel>
</Panel>
<Panel id="panel_cancel" styleclass="clsFMBFormTwoButton">
<Button anchor="Panel_ServiceRqs" id="cancel_buton" name="cancel_buton"
	styleclass="clsFMBButtonCancel" type="Button"><mba:message
	key="Panel.Button.Cancel" /></Button>
<Button id="continue_button" name="continue_button"
	styleclass="clsFMBContinueButton" type="submit"><mba:message
	key="Panel.Button.Continue" /></Button>
</Panel>
</Panel>
</Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" />
</SessKey>
<mba:mbparam />
</Viewcontainer>