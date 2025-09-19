<%@ include file="CommonInclude.jsp"%><Viewcontainer
	id="Panel_OperativeAccountOpening_Confirm" pagetype="New"
	styleclass="clsFMBViewcontainer">
<Panel id="master_panel" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header_panel" styleclass="clsFMBModuleHeaderPanel">
<Panel id="module_panel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
	key="Panel.Label.OOA" /></Label>
</Panel>
<Panel id="help_panel" styleclass="clsFMBHelpPanel">
<mba:Help />
</Panel>
</Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">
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
	key="Panel.Label.AccountNo" /></Label>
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
<Panel id="Personal_detail" styleclass="clsFMBRowStyle">
<Label id="personal_details" styleclass="clsFMBLabelMedium"><mba:message
	key="Panel.Label.Personaldetails" /></Label>
</Panel>
<Panel id="name_panel" styleclass="clsFMBRowStyle"
	widget-id="FMBUSERNAME_prathamesh_r">
<Panel id="name_label_panel" styleclass="clsFMBElementStyle1">
<Label id="name_label" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.Name" /></Label>
</Panel>
<Panel id="name_value" styleclass="clsFMBElementStyle2">
<Label id="USERNAME_P" name="USERNAME_P" styleclass="clsFMBLabelMedium"><mba:out
	name="USERNAME" object="cache" /></Label>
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
<Panel id="city_panel" styleclass="clsFMBRowStyle"
	widget-id="PPassword_prathamesh_r">
<Panel id="city_label_panel" styleclass="clsFMBElementStyle1">
<Label id="citylabel" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.City" /></Label>
</Panel>
<Panel id="city_value" styleclass="clsFMBElementStyle2">
<Label id="CITY_P" name="CITY_P" styleclass="clsFMBLabelMedium"><mba:out
	name="CITY" object="cache" /></Label>
</Panel>
</Panel>
<Panel id="postal_code_panel" styleclass="clsFMBRowStyle"
	widget-id="PPassword_prathamesh_r">
<Panel id="pincode_label" styleclass="clsFMBElementStyle1">
<Label id="pincodelabel" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.Pincode" /></Label>
</Panel>
<Panel id="pincode_value" styleclass="clsFMBElementStyle2">
<Label id="PINCODE_P" name="PINCODE_P" styleclass="clsFMBLabelMedium"><mba:out
	name="PINCODE" object="cache" /></Label>
</Panel>
</Panel>
<Panel id="country_panel" styleclass="clsFMBRowStyle"
	widget-id="PPassword_prathamesh_r">
<Panel id="country_label_panel" styleclass="clsFMBElementStyle1">
<Label id="country_label" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.Country" /></Label>
</Panel>
<Panel id="country_value" styleclass="clsFMBElementStyle2">
<Label id="COUNTRY_P" name="COUNTRY_P" styleclass="clsFMBLabelMedium"><mba:out
	name="COUNTRYNAME" object="cache" /></Label>
</Panel>
</Panel>
<Panel id="auth_panel" styleclass="clsFMBAuthPanel">
<mba:authorization />
</Panel>

<Panel id="panel_cancel" styleclass="clsFMBFormTwoButton">
<Button anchor="Panel_ServiceRqs" id="cancel_button" name="Button"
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
</Panel>
</Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" />
</SessKey>
<mba:mbparam />
</Viewcontainer>