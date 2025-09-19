<%@ include file="CommonInclude.jsp"%><Viewcontainer
	bgimagesrc="marker_default.png" id="Panel_ApplyDebitCardAccounts"
	pagetype="new" styleclass="clsFMBViewcontainer">
<Panel id="pnl_master" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header" styleclass="clsFMBModuleHeaderPanel">
<Panel id="pnl_modulelabel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
	key="Panel.Label.ApplyDebitCard" /></Label>
</Panel>
<Panel id="pnl_fav" styleclass="clsFMBFavPanel">
<mba:favorite />
</Panel>
<Panel id="pnl_help" styleclass="clsFMBHelpPanel">
<mba:Help />
</Panel>
</Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">
<Panel id="Panel_accounts" styleclass="clsFMBRowStyle">
<Panel id="accounts1" styleclass="clsFMBElementStyle1">
<Label id="accountNumberLabel" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.AccountNo" /></Label>
</Panel>
<Panel id="account_input" styleclass="clsFMBElementStyle2">
<Select entity="ACCOUNTID" id="account_input2" name="account_input2"
	styleclass="clsFMBFromAcctDropDown" viewmode="picker"><mba:forEach
		items="${ValueObject1}" var="variable" varStatus="position">
		<Option value="<mba:out value="${variable.accountNumber}"  />">
			<mba:out value="${variable.accountNumber}" entity="ACCOUNTID" />
		</Option>
	</mba:forEach></Select>
</Panel>
</Panel>
<Panel id="panel_name_on_card" styleclass="clsFMBRowStyle">
<Panel id="panel_name_on_card1" styleclass="clsFMBElementStyle1">
<Label id="name_on_card_label" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.NameOnCard" /></Label>
</Panel>
<Panel id="panel_name_on_card_input" styleclass="clsFMBElementStyle2">
<Input id="name_on_card_input" name="name_on_card_input"
	styleclass="clsFMBTextbox" type="text"
	widget-id="HiddenInputsWidget_prathamesh_r"></Input>
</Panel>
</Panel>
<Panel id="panel_card_type" styleclass="clsFMBRowStyle">
<Panel id="panel_card_type1" styleclass="clsFMBElementStyle1">
<Label id="card_type" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.CardType" /></Label>
</Panel>
<Panel id="card_type_panel" styleclass="clsFMBElementStyle2">
<Select id="card_type_input" name="card_type_input"
	styleclass="clsFMBFromAcctDropDown" viewmode="picker"><mba:forEach
		items="${CRTP}" var="variable" varStatus="position">
		<Option value="<mba:out value="${variable.description}"  />">
			<mba:out value="${variable.description}" />
		</Option>
	</mba:forEach></Select>
</Panel>
</Panel>
<Panel id="view_details_panel" styleclass="clsFMBElementStyle2">
<Label id="card_type_label" styleclass="clsFMBLabelLeft85pc"></Label>
<Button bgimagesrc="ic_info.png" id="view_details_button"
	name="view_details_button" styleclass="clsFMBMenuButton" type="submit"></Button>
</Panel>
<Panel id="panel_cancel" styleclass="clsFMBFormTwoButton">
<Button anchor="Panel_DebitCardMenu" id="cancel_buton" name="cancel_buton"
	styleclass="clsFMBButtonCancel" type="Button"><mba:message key="Panel.Button.Cancel" /></Button>
<Button id="continue_button" name="continue_button"
	styleclass="clsFMBContinueButton" type="submit"><mba:message key="Panel.Button.Continue" /></Button>
</Panel>
</Panel>
</Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" />
</SessKey>
<mba:mbparam />
</Viewcontainer>