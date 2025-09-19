<%@ include file="CommonInclude.jsp"%><Viewcontainer
	bgimagesrc="marker_default.png" id="Panel_RequestATMPin" pagetype="new"
	styleclass="clsFMBViewcontainer">
<Panel id="pnl_master" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header" styleclass="clsFMBModuleHeaderPanel">
<Panel id="pnl_modulelabel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
	key="Panel.Label.ReissueATMPin" /></Label>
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
<Label entity="ACCOUNTID" id="accountNumberValue"
	styleclass="clsFMBLabelMedium"><mba:out
	name="account_input_atmpin" object="cache" entity="ACCOUNTID"/></Label>
</Panel>
</Panel>
<Panel id="debit_panel" styleclass="clsFMBRowStyle"
	widget-id="FMBACCOUNTNO_sumalatha_kotturu">
<Panel id="debit_display" styleclass="clsFMBElementStyle1">
<Label id="debit_text" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.DebitCardNo" /></Label>
</Panel>
<Panel id="card_number_panel" styleclass="clsFMBElementStyle2">

<Input id="card_number_input_atm" name="card_number_input_atm" styleclass="clsFMBTextbox"
	type="text"></Input>
</Panel>
</Panel>
<Panel id="Reason_panel" styleclass="clsFMBRowStyle"
	widget-id="FMBACCOUNTNO_sumalatha_kotturu">
<Panel id="Reason_display" styleclass="clsFMBElementStyle1">
<Label id="Reason_text" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.ReasonForReissue" /></Label>
</Panel>
<Panel id="reason_panel" styleclass="clsFMBElementStyle2">
<Select id="reason_input_atmpin" name="reason_input_atmpin"
	styleclass="clsFMBFromAcctDropDown" viewmode="picker">
	<mba:forEach items="${PINR}" var="variable" varStatus="position">
		<Option value="<mba:out value="${position.index}"  />"><mba:out
			value="${variable.description}" /></Option>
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
<Panel id="button_seg3_panel" styleclass="clsFMBFormTwoButton"
	widget-id="FMBFormTwoButton_sivanagaraju_k">
<Button id="Cancel" name="Cancel" styleclass="clsFMBButtonCancel"
	type="button"><mba:message key="Panel.Button.Cancel" /></Button>
<Button id="continue_ndp" name="continue_ndp"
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