<%@ include file="CommonInclude.jsp"%><Viewcontainer
	id="OperativeAccountOpening_Success" pagetype="New"
	styleclass="clsFMBViewcontainer">
<Panel id="master_panel" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header_panel" styleclass="clsFMBModuleHeaderPanel">
<Panel id="module_panel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
	key="Panel.Label.OOA" /></Label>
</Panel>
</Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">
<Panel id="success_mesg_panel" styleclass="clsFMBSummaryLabel">
<Label id="Success_mesg" styleclass="clsFMBLabelMedium"><mba:out
	name="SUCCESS_MESSAGE" object="cache" /></Label>
</Panel>
<mba:if test="${NEWACCOUNTID ne ''}" >
<Panel id="New_acct_id" styleclass="clsFMBRowStyle"
	widget-id="FMBDATE_sumalatha_kotturu">
<Panel id="acctid_label_panel" styleclass="clsFMBElementStyle1">
<Label id="acctid_label" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.AccNbrLbl" /></Label>
</Panel>
<Panel id="acctid_disp_panel" styleclass="clsFMBElementStyle2">
<Label id="acctid_disp_val" name="acctid_disp_val"
	styleclass="clsFMBLabelMedium"><mba:out name="NEWACCOUNTID"
	object="cache" /></Label>
</Panel>
</Panel>
</mba:if>
<Panel id="Date_panel" styleclass="clsFMBRowStyle"
	widget-id="FMBDATE_sumalatha_kotturu">
<Panel id="date_label_panel" styleclass="clsFMBElementStyle1">
<Label id="date_label" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.Date" /></Label>
</Panel>
<Panel id="date_input_panel" styleclass="clsFMBElementStyle2">
<Label id="PROCESS_DATE_P" name="PROCESS_DATE_P"
	styleclass="clsFMBLabelMedium"><mba:out name="PROCESS_DATE"
	object="cache" /></Label>
</Panel>
</Panel>
<Panel id="amount_panel" styleclass="clsFMBRowStyle"
	widget-id="FMBAMOUNT_sumalatha_kotturu">
<Panel id="amount_display" styleclass="clsFMBElementStyle1">
<Label id="amountlabel" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.Amount" /></Label>
</Panel>
<Panel id="amount_value" styleclass="clsFMBElementStyle2">
<Label id="USERENTEREDAMOUNT_P" name="USERENTEREDAMOUNT_P"
	styleclass="clsFMBLabelMedium"><mba:out
	name="USERENTEREDAMOUNT" object="cache" /></Label>
</Panel>
</Panel>
<Panel id="currency_panel" styleclass="clsFMBRowStyle"
	widget-id="FMBSELECTCURRENCYDROPDOWN_sumalatha_kotturu">
<Panel id="currency_label_panel" styleclass="clsFMBElementStyle1">
<Label id="currency_label" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.Currency" /></Label>
</Panel>
<Panel id="currency_value" styleclass="clsFMBElementStyle2">
<Label id="USERCHOSENCURRENCY_P" name="USERCHOSENCURRENCY_P"
	styleclass="clsFMBLabelMedium"><mba:out
	name="USERCHOSENCURRENCYDESC" object="cache" /></Label>
</Panel>
</Panel>
<Panel id="account_panel" styleclass="clsFMBRowStyle"
	widget-id="FMBACCOUNTNO_sumalatha_kotturu">
<Panel id="account_label_panel" styleclass="clsFMBElementStyle1">
<Label id="account_label" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.DebitAccount" /></Label>
</Panel>
<Panel id="account_value" styleclass="clsFMBElementStyle2">
<Label id="USERCHOSENACCID_P" name="USERCHOSENACCID_P"
	styleclass="clsFMBLabelMedium"><mba:out name="USERCHOSENACCID"
	object="cache" /></Label>
</Panel>
</Panel>
<Panel id="operative_branch_panel" styleclass="clsFMBRowStyle"
	widget-id="FMBSELECTCURRENCYDROPDOWN_sumalatha_kotturu">
<Panel id="branch_label_panel" styleclass="clsFMBElementStyle1">
<Label id="branch_label" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.Branch" /></Label>
</Panel>
<Panel id="branch_value" styleclass="clsFMBElementStyle2">
<Label id="OPERATIVEBRANCH_P" styleclass="clsFMBLabelMedium"><mba:out
	name="OPERATIVEBRANCHDESC" object="cache" /></Label>
</Panel>
</Panel>


<Panel id="address_panel" styleclass="clsFMBRowStyle"
	widget-id="FMBUSERNAME_prathamesh_r">
<Panel id="address_label_panel" styleclass="clsFMBElementStyle1">
<Label id="addresslabel" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.Address" /></Label>
</Panel>
<Panel id="addressvalue" styleclass="clsFMBElementStyle2">
<Label id="ADDRESS_P" name="ADDRESS_P" styleclass="clsFMBLabelMedium"><mba:out
	name="ADDRESS" object="cache" /></Label>
</Panel>
</Panel>
<Panel id="button_panel" styleclass="clsFMBFormTwoButton"
	widget-id="FMBFormTwoButton_sivanagaraju_k">
<Button anchor="Panel_ServiceRqs" id="ButtonConfirm"
	name="ButtonConfirm" styleclass="clsFMBContinueButton" type="button"><mba:message
	key="Panel.Button.Ok" /></Button>
</Panel>

<mba:if test="${NEWACCOUNTID ne '' }" >
<Panel id="additional_link_mesg_panel" styleclass="clsFMBSummaryLabel">
<Label id="additional_link_mesg" styleclass="clsFMBLabelMedium"><mba:message
	key="Panel.Label.Operativelink" /></Label>
</Panel>
<Panel id="Account_panel" styleclass="clsFMBVerticalPanel_buttons"
	widget-id="PUsername_prathamesh_r">
<Button anchor="Panel_ApplyDebitCardAccounts" id="acc_button"
	styleclass="clsFMBListButtons" type="button">
	<mba:message key="Panel.applydebitcard" />
</Button>
</Panel>
<Panel id="Acc_stat_req_panel" styleclass="clsFMBVerticalPanel_buttons"
	widget-id="PUsername_prathamesh_r">
<Button anchor="Panel_AccountStatement_main" id="acc_stat_req"
	styleclass="clsFMBListButtons" type="button"><mba:message
	key="Panel.Button.Asr" /></Button>
</Panel>
<Panel id="Change_Overdraft_Limits" styleclass="clsFMBVerticalPanel_buttons"
	widget-id="PUsername_prathamesh_r">
<Button anchor="ChangeOverdraftLimitsLoadAccnts" id="change_overdraft_limits"
	styleclass="clsFMBListButtons" type="button"><mba:message
	key="Panel.Label.OverDraftLimits" /></Button>
</Panel>
<Panel id="Panel_NewChqBookRq" styleclass="clsFMBVerticalPanel_buttons">
<Button anchor="Panel_NewChequeRequest&menuId=CHBKRQ"
	id="NewChequeBookRq" name="NewChequeBookRq"
	styleclass="clsFMBListButtons" type="button"><mba:message
	key="Cheques.NewChequeBookRequestLabel" /></Button>
</Panel>
</mba:if>
</Panel>
</Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" />
</SessKey>
<mba:mbparam />
</Viewcontainer>