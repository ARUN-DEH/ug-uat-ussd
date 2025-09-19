<%@ include file="CommonInclude.jsp"%><Viewcontainer
	bgimagesrc="marker_default.png" id="Panel_CancelDebitCardSelect"
	pagetype="new" styleclass="clsFMBViewcontainer">
<Panel id="pnl_master" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header" styleclass="clsFMBModuleHeaderPanel">
<Panel id="pnl_modulelabel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
		key="Panel.Label.CancelCard" /></Label></Panel>
<Panel id="pnl_fav" styleclass="clsFMBFavPanel">
<mba:favorite /></Panel>
<Panel id="pnl_help" styleclass="clsFMBHelpPanel">
<mba:Help /></Panel></Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">

	
	<Panel id="pbl_FromDetails" styleclass="clsFMBRowStyle">
<Panel id="pnllbl_from" styleclass="clsFMBElementStyle1">
<Label id="lbl_from" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.AccountNo" /></Label></Panel>
<Panel id="pnllbl_fromvalue" styleclass="clsFMBElementStyle2">
<Label id="lbl_fromvalue" styleclass="clsFMBLabel"><mba:out
		value="${ValueObject1[account_input2].accountNumber}" entity="ACCOUNTID" /></Label></Panel></Panel>
	
	
<Panel id="Panel_debitscards" styleclass="clsFMBRowStyle">
<Panel id="debitcards" styleclass="clsFMBElementStyle1">
<Label id="debitcardlabel" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.DebitCardNo" /></Label></Panel>
<Panel id="debit_input" styleclass="clsFMBElementStyle2">
<Select entity="ACCOUNTID" id="debitcard" name="debitcard"
	styleclass="clsFMBFromAcctDropDown" viewmode="picker"><mba:forEach
		items="${ValueObject3}" var="variable" varStatus="position">
		<Option value="<mba:out value="${position.index}"  />"><mba:out
				value="${variable}"  entity="DEBITCARDNO"/></Option>
	</mba:forEach></Select></Panel></Panel>	
	
	
<Panel id="Reason_panel" styleclass="clsFMBRowStyle"
	widget-id="FMBACCOUNTNO_sumalatha_kotturu">
<Panel id="Reason_display" styleclass="clsFMBElementStyle1">
<Label id="Reason_text" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.Reason" /></Label></Panel>
<Panel id="reason_panel" styleclass="clsFMBElementStyle2">
<Select id="reason_input" name="reason_input"
	styleclass="clsFMBFromAcctDropDown" viewmode="picker"><mba:forEach
		items="${RCDC}" var="variable" varStatus="position">
		<Option value="<mba:out value="${position.index}"  />"><mba:out
				value="${variable.description}" /></Option>
	</mba:forEach></Select></Panel></Panel>	
	

<Panel id="chkbxPanel" styleclass="clsFMBCheckBoxPanel">
	<Input id="REGISTER_DEBITCARD" name="REGISTER_DEBITCARD"
		styleclass="clsFMBCheckbox" type="checkbox" value="Y"></Input>
	<Label id="addregdebitcard" styleclass="clsFMBLabelMedium"><mba:message
			key="Panel.Label.RegisterDebitcard" /></Label></Panel>

<Panel id="panel_cancel" styleclass="clsFMBFormTwoButton">
<Button anchor="Panel_DebitCardMenu" id="cancel_buton" name="cancel_buton"
	styleclass="clsFMBButtonCancel" type="Button">
	<mba:message key="Panel.Button.Cancel" />
</Button>
<Button id="Continue" name="Continue"
	styleclass="clsFMBContinueButton" type="submit">
	<mba:message key="Panel.button.Continue" />
</Button>
</Panel>



</Panel></Panel>
<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam /></Viewcontainer>