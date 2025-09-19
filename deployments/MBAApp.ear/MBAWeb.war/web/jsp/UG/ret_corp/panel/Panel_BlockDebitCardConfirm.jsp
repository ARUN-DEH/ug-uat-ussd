<%@ include file="CommonInclude.jsp"%><Viewcontainer
	bgimagesrc="marker_default.png" id="Panel_BlockDebitCardConfirm"
	pagetype="New" styleclass="clsFMBViewcontainer">
<Panel id="pnl_master" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header" styleclass="clsFMBModuleHeaderPanel">
<Panel id="pnl_modulelabel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
		key="Panel.Label.BlockDebitCard" /></Label></Panel>
<Panel id="pnl_help" styleclass="clsFMBHelpPanel">
<mba:Help /></Panel></Panel>

<Panel id="body_panel" styleclass="clsFMBBodyPanel">

<Panel id="pnl_previewConf" styleclass="clsFMBRowStyle">
<Label id="module_label_preview" styleclass="clsFMBLabelMedium"><mba:message
		key="Panel.Label.Preview.Confirmation" /></Label></Panel>
		
<Panel id="pbl_FromDetails" styleclass="clsFMBRowStyle">
<Panel id="pnl_from" styleclass="clsFMBElementStyle1">
<Label id="account_lable" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.AccountNo" /></Label></Panel>
<Panel id="pnl_fromvalue" styleclass="clsFMBElementStyle2">
<Label id="account_value" styleclass="clsFMBLabelMedium"><mba:out
		name="ACCOUNTID" object="cache"  entity="ACCOUNTID"/></Label></Panel></Panel>
		
<Panel id="pnl_Date" styleclass="clsFMBRowStyle">
<Panel id="pnl_lbldate" styleclass="clsFMBElementStyle1">
<Label id="card_no_label" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.DebitCardNo" /></Label></Panel>
<Panel id="pnl_datevalue" styleclass="clsFMBElementStyle2">
<Label id="card_no_value" styleclass="clsFMBLabelMedium"><mba:out
		value="${ValueObject3[card_number_input] }"  entity="DEBITCARDNO"/></Label></Panel></Panel>
		
<Panel id="pnl_CardName" styleclass="clsFMBRowStyle">
<Panel id="pnl_lblname" styleclass="clsFMBElementStyle1">
<Label id="card_name_label" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.NameOnCard" /></Label></Panel>
<Panel id="pnl_nameval" styleclass="clsFMBElementStyle2">
<Label id="name_value" styleclass="clsFMBLabelMedium">${cfn:split(ValueObject4[card_number_input],'|')[0]}</Label></Panel></Panel>

<Panel id="pnl_CardStatus" styleclass="clsFMBRowStyle">
<Panel id="pnl_lblstatus" styleclass="clsFMBElementStyle1">
<Label id="card_status_label" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.Status" /></Label></Panel>
<Panel id="pnl_statusval" styleclass="clsFMBElementStyle2">
<Label id="status_value" styleclass="clsFMBLabelMedium">${cfn:split(ValueObject4[card_number_input],'|')[1]}</Label></Panel></Panel>

<Panel id="pnl_Amount" styleclass="clsFMBRowStyle">
<Panel id="pnl_lblamt" styleclass="clsFMBElementStyle1">
<Label id="reason_label" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.Reason" /></Label></Panel>
<Panel id="pnl_amtval" styleclass="clsFMBElementStyle2">
<Label id="reason_value" styleclass="clsFMBLabelMedium">${RBAD[reason_input].description }</Label></Panel></Panel>



<Panel id="module_auth_panel" styleclass="clsFMBAuthPanel"
	widget-id="FMBPASSWD_prathamesh_r">
<mba:authorization /></Panel>
<Panel id="panel_cancel" styleclass="clsFMBFormTwoButton">
<Button anchor="Panel_ServiceRqs" id="cancel_button" name="Button"
	styleclass="clsFMBButtonCancel" type="button">
	<mba:message key="Panel.Button.Cancel" />
</Button>
<Button id="SubmitToRm" name="SubmitToRm"
	styleclass="clsFMBContinueButton" type="submit">
	<mba:message key="Panel.Button.Submit.RM" />
</Button>
</Panel></Panel></Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam /></Viewcontainer>