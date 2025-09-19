<%@ include file="CommonInclude.jsp"%>

<Viewcontainer bgimagesrc="marker_default.png" id="Panel_CancelDebitCardConf"
	pagetype="new" stylesheet="clsFMBViewcontainer">
<Panel id="pnl_master" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header" styleclass="clsFMBModuleHeaderPanel">
<Panel id="pnl_modulelabel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
		key="Panel.Label.CancelCard" /></Label></Panel>
<Panel id="pnl_help" styleclass="clsFMBHelpPanel">
<mba:Help /></Panel></Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">

<Panel id="account_panel" styleclass="clsFMBRowStyle">
<Panel id="panel_account_module" styleclass="clsFMBElementStyle1">
<Label id="account_label" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.AccountNo" /></Label></Panel>
<Panel id="account_val_panel" styleclass="clsFMBElementStyle2">
<Label id="account_id" styleclass="clsFMBLabelMedium"><mba:out
		name="ACCOUNTID" object="cache" entity="ACCOUNTID"/></Label></Panel></Panel>


<Panel id="pnl_Date" styleclass="clsFMBRowStyle">
<Panel id="pnl_lbldate" styleclass="clsFMBElementStyle1">
<Label id="card_no_label" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.DebitCardNo" /></Label></Panel>
<Panel id="pnl_datevalue" styleclass="clsFMBElementStyle2">
<Label id="card_no_value" styleclass="clsFMBLabelMedium"><mba:out
		value="${ValueObject3[debitcard] }"  entity="DEBITCARDNO"/></Label></Panel></Panel>

<Panel id="pnl_CardName" styleclass="clsFMBRowStyle">
<Panel id="pnl_lblname" styleclass="clsFMBElementStyle1">
<Label id="card_name_label" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.NameOnCard" /></Label></Panel>
<Panel id="pnl_nameval" styleclass="clsFMBElementStyle2">
<Label id="name_value" styleclass="clsFMBLabelMedium">${cfn:split(ValueObject4[debitcard],'|')[0]}</Label></Panel></Panel>

<Panel id="pnl_CardStatus" styleclass="clsFMBRowStyle">
<Panel id="pnl_lblstatus" styleclass="clsFMBElementStyle1">
<Label id="card_status_label" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.Status" /></Label></Panel>
<Panel id="pnl_statusval" styleclass="clsFMBElementStyle2">
<Label id="status_value" styleclass="clsFMBLabelMedium">${cfn:split(ValueObject4[debitcard],'|')[1]}</Label></Panel></Panel>

<Panel id="pnl_Amount" styleclass="clsFMBRowStyle">
<Panel id="pnl_lblamt" styleclass="clsFMBElementStyle1">
<Label id="reason_label" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.Reason" /></Label></Panel>
<Panel id="pnl_amtval" styleclass="clsFMBElementStyle2">
<Label id="reason_value" styleclass="clsFMBLabelMedium">${RCDC[reason_input].description }</Label></Panel></Panel>

<mba:if test="${REGISTER_DEBITCARD eq 'Y'}" >
<Panel id="pnl_Amount" styleclass="clsFMBRowStyle_compose">
<Panel id="pnl_lblamt" styleclass="clsFMBElementStyle1">
<Label id="reason_label" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.Address" /></Label></Panel>
<Panel id="pnl_amtval" styleclass="clsFMBElementStyle4">
<Label id="reason_value" styleclass="clsFMBLabelMedium"><mba:out
		name="ADDRESS" object="cache" /></Label></Panel></Panel>

</mba:if>

<Panel id="module_auth_panel" styleclass="clsFMBAuthPanel">
<mba:authorization /></Panel>
<Panel id="panel_cancel" styleclass="clsFMBFormTwoButton">
<Button anchor="Panel_DebitCardMenu" id="cancel_button" name="Button"
	styleclass="clsFMBButtonCancel" type="button">
	<mba:message key="Panel.Button.Cancel" />
</Button>
<mba:if test="${REQUEST_MODE_FLAG eq 'F' ||REQUEST_MODE_FLAG eq 'B' }" >
<Button id="SubmitToRm" name="SubmitToRm"
	styleclass="clsFMBContinueButton" type="submit">
	<mba:message key="Panel.Button.Submit.RM" />
</Button>
</mba:if>
<mba:if test="${REQUEST_MODE_FLAG eq 'O' }" >
<Button id="SubmitToHost" name="SubmitToHost"
		styleclass="clsFMBContinueButton" type="submit">
		<mba:message key="Panel.Label.SubmittoHost" />
	</Button>
</mba:if>
</Panel>


<mba:if test="${REQUEST_MODE_FLAG eq 'B' }" >
<Panel id="pnl_buttons1" styleclass="clsFMBSingleButtonPanel">
	<Button id="SubmitToHost" name="SubmitToHost"
		styleclass="clsFMBSingleButton" type="submit">
		<mba:message key="Panel.Label.SubmittoHost" />
	</Button>
	</Panel>
</mba:if>
</Panel></Panel>
<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam /></Viewcontainer>