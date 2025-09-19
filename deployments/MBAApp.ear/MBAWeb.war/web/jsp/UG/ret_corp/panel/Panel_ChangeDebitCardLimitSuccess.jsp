<%@ include file="CommonInclude.jsp"%><Viewcontainer
	bgimagesrc="marker_default.png" id="Panel_ChangeDebitCardLimitSuccess"
	pagetype="New" styleclass="clsFMBViewcontainer">
<Panel id="pnl_master" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header" styleclass="clsFMBModuleHeaderPanel">
<Panel id="pnl_modulelabel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
		key="Panel.Label.changeLimits" /></Label></Panel></Panel>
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
	styleclass="clsFMBLabelMedium"><mba:out name="ACCOUNTID"
		object="cache" entity="ACCOUNTID"/></Label></Panel></Panel>
<Panel id="name_on_card_panel" styleclass="clsFMBRowStyle">
<Panel id="name_on_card_panel_label" styleclass="clsFMBElementStyle1">
<Label id="name_on_card_label" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.DebitCardNo" /></Label></Panel>
<Panel id="name_on_card_val" styleclass="clsFMBElementStyle2">
<Label id="NAMEONCARD" name="NAMEONCARD" styleclass="clsFMBLabelMedium"><mba:out
		name="CARDNUMBER" object="cache" entity="DEBITCARDNO"/></Label></Panel></Panel>

<mba:forEach items="${NEWLIMTSMAP }" var="variable" varStatus="position">
<Panel id="cardPinPanel" styleclass="clsFMBRowStyle">
<Panel id="cardPin_panel_display" styleclass="clsFMBElementStyle1">
<Label id="cardPin" styleclass="clsFMBLabel">${variable.key }</Label></Panel>
<Panel id="cardPinPanel" styleclass="clsFMBElementStyle2">
<Label id="cardPindisplay" styleclass="clsFMBLabelMedium">${variable.value }</Label></Panel></Panel>
		
	</mba:forEach>	

<Panel id="button_panel" styleclass="clsFMBFormTwoButton"
	widget-id="FMBFormTwoButton_sivanagaraju_k">
<Button anchor="Panel_DebitCardMenu" id="ok" name="ok"
	styleclass="clsFMBContinueButton" type="button">
	<mba:message key="Panel.Button.Ok" />
</Button>
</Panel></Panel></Panel>
<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam /></Viewcontainer>