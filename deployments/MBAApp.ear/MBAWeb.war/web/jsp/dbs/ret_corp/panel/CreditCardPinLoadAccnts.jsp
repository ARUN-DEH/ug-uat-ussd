<%@ include file="CommonInclude.jsp"%><Viewcontainer
	bgimagesrc="marker_default.png" id="CreditCardPinLoadAccnts"
	pagetype="New" styleclass="clsFMBViewContainer">
<Panel id="pnl_master" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header" styleclass="clsFMBModuleHeaderPanel">
<Panel id="pnl_modulelabel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
	key="Panel.Label.CreditCardPin" /></Label>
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
	key="Panel.Label.Cardno" /></Label>
</Panel>
<Panel id="account_input" styleclass="clsFMBElementStyle2">
<Select id="ccaccount_input" name="ccaccount_input"
	styleclass="clsFMBFromAcctDropDown" viewmode="picker">
	<mba:forEach items="${ValueObject4}" var="variable"
		varStatus="position">
		<Option value="<mba:out value="${position.index}"  />"><mba:out
			value="${variable.cardNo}" entity="CREDITCARDNO" /></Option>
	</mba:forEach>
</Select>
</Panel>
</Panel>

<Panel id="Remarks_panel" styleclass="clsFMBRowStyle"
	widget-id="FMBFormTwoButton_sivanagaraju_k">
<Panel id="Reason_display" styleclass="clsFMBElementStyle1">
<Label id="Remarks_text" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.Remarks" /></Label>
</Panel>
<Panel id="Remarks_input_panel" styleclass="clsFMBElementStyle2">
<Input id="Remarks" name="Remarks" styleclass="clsFMBAmountTextbox"
	type="text"></Input>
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