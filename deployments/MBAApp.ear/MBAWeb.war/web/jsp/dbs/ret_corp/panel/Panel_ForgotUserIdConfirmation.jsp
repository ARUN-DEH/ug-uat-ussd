<%@ include file="CommonInclude.jsp"%><Viewcontainer
	id="Panel_ForgotUserIdConfirmation" pagetype="New"
	styleclass="clsFMBViewcontainer">
<Panel id="master_panel" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include	file="Panel_HeaderNonLoggedIn.jsp"%></Panel>
<Panel id="module_header_panel" styleclass="clsFMBModuleHeaderPanel">
<Panel id="module_header_label_panel"	styleclass="clsFMBModuleHeaderLabelPanel">
<Label id="module_header_label" styleclass="clsFMBModuleLabel"><mba:message	key="ForgotUserid.Label.module" /></Label></Panel>
<Panel id="help_panel" styleclass="clsFMBHelpPanel"><mba:Help /></Panel></Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">

<Panel id="customerIdPanel" styleclass="clsFMBRowStyle"	widget-id="FMBAMOUNT_sumalatha_kotturu">
<Panel id="customerIdLabelPanel" styleclass="clsFMBElementStyle1">
<Label id="customerIdLabel" styleclass="clsFMBLabel"><mba:message key="ForgotUserid.act_no" /></Label></Panel>
<Panel id="customerIdValuePanel" styleclass="clsFMBElementStyle2">
<Label id="customerIdValue" name="customerIdValue"	styleclass="clsFMBLabelMedium"><mba:out name="AccountId"
		object="cache" /></Label></Panel></Panel>
		
		
		
<Panel id="accountNumberPanel" styleclass="clsFMBRowStyle"	widget-id="PPassword_prathamesh_r">
<Panel id="accountNumberLabelPanel" styleclass="clsFMBElementStyle1">
<Label id="accountNumberLabel" styleclass="clsFMBLabel"><mba:message key="ForgotUserid.cardno" /></Label></Panel>
<Panel id="accountNumberValuePanel" styleclass="clsFMBElementStyle2">
<Label id="accountNumberValue" name="accountNumberValue" styleclass="clsFMBLabelMedium"><mba:out name="CardNo"	object="cache" /></Label></Panel></Panel>


<Panel id="genderPanel" styleclass="clsFMBRowStyle"	widget-id="PPassword_prathamesh_r">
<Panel id="genderLabelPanel" styleclass="clsFMBElementStyle1">
<Label id="genderLabel" styleclass="clsFMBLabel"><mba:message	key="ForgotUserid.firstname" /></Label></Panel>
<Panel id="genderValuePanel" styleclass="clsFMBElementStyle2">
<Label id="genderValue" name="genderValue"	styleclass="clsFMBLabelMedium"><mba:out name="FirstName"	object="cache" /></Label></Panel></Panel>


<Panel id="genderPanel" styleclass="clsFMBRowStyle"	widget-id="PPassword_prathamesh_r">
<Panel id="genderLabelPanel" styleclass="clsFMBElementStyle1">
<Label id="genderLabel" styleclass="clsFMBLabel"><mba:message	key="ForgotUserid.lastname" /></Label></Panel>
<Panel id="genderValuePanel" styleclass="clsFMBElementStyle2">
<Label id="genderValue" name="genderValue"	styleclass="clsFMBLabelMedium"><mba:out name="LastName"	object="cache" /></Label></Panel></Panel>



<Panel id="dob_panel" styleclass="clsFMBRowStyle"	widget-id="FMBACCOUNTNO_sumalatha_kotturu">
<Panel id="dob_display" styleclass="clsFMBElementStyle1">
<Label id="dob_label" styleclass="clsFMBLabel"><mba:message		key="ForgotUserid.dateofbirth" /></Label></Panel>
<Panel id="dob_val" styleclass="clsFMBElementStyle2">
<Label id="dateOfBirthValue" name="dateOfBirthValue" styleclass="clsFMBLabelMedium"><mba:out name="DateOfBirth"		object="cache" /></Label></Panel></Panel>


<Panel id="genderPanel" styleclass="clsFMBRowStyle"	widget-id="PPassword_prathamesh_r">
<Panel id="genderLabelPanel" styleclass="clsFMBElementStyle1">
<Label id="genderLabel" styleclass="clsFMBLabel"><mba:message	key="ForgotUserid.mothermaidenname" /></Label></Panel>
<Panel id="genderValuePanel" styleclass="clsFMBElementStyle2">
<Label id="genderValue" name="genderValue"	styleclass="clsFMBLabelMedium"><mba:out name="MothersMaidenName"	object="cache" /></Label></Panel></Panel>


<Panel id="emailPanel" styleclass="clsFMBRowStyle"	widget-id="PPassword_prathamesh_r">
<Panel id="emailLabelPanel" styleclass="clsFMBElementStyle1">
<Label id="emailLabel" styleclass="clsFMBLabel"><mba:message		key="ForgotUserid.email" /></Label></Panel>
<Panel id="emailValueLabel" styleclass="clsFMBElementStyle2">
<Label id="emailLabelValue" name="emailLabelValue"	styleclass="clsFMBLabelMedium"><mba:out name="EmailId"		object="cache" /></Label></Panel></Panel>


<Panel id="mobileNumberPanel" styleclass="clsFMBRowStyle"	widget-id="PPassword_prathamesh_r">
<Panel id="mobileNumberLabelPanel" styleclass="clsFMBElementStyle1">
<Label id="mobileNumberLabel" styleclass="clsFMBLabel"><mba:message		key="ForgotUserid.mobileno" /></Label></Panel>
<Panel id="mobileNumberValuePanel" styleclass="clsFMBElementStyle2">
<Label id="mobileNumberValue" name="mobileNumberValue"	styleclass="clsFMBLabelMedium"><mba:out name="MobileNumber"	object="cache" /></Label></Panel></Panel>


<Panel id="emailPanel" styleclass="clsFMBRowStyle"	widget-id="PPassword_prathamesh_r">
<Panel id="emailLabelPanel" styleclass="clsFMBElementStyle1">
<Label id="emailLabel" styleclass="clsFMBLabel"><mba:message		key="ForgotUserid.commaddr" /></Label></Panel>
<Panel id="emailValueLabel" styleclass="clsFMBElementStyle2">
<Label id="emailLabelValue" name="emailLabelValue"	styleclass="clsFMBLabelMedium"><mba:out name="CommunicationAddress"		object="cache" /></Label></Panel></Panel>


<Panel id="emailPanel" styleclass="clsFMBRowStyle"	widget-id="PPassword_prathamesh_r">
<Panel id="emailLabelPanel" styleclass="clsFMBElementStyle1">
<Label id="emailLabel" styleclass="clsFMBLabel"><mba:message		key="ForgotUserid.city" /></Label></Panel>
<Panel id="emailValueLabel" styleclass="clsFMBElementStyle2">
<Label id="emailLabelValue" name="emailLabelValue"	styleclass="clsFMBLabelMedium"><mba:out name="City"		object="cache" /></Label></Panel></Panel>


<Panel id="emailPanel" styleclass="clsFMBRowStyle"	widget-id="PPassword_prathamesh_r">
<Panel id="emailLabelPanel" styleclass="clsFMBElementStyle1">
<Label id="emailLabel" styleclass="clsFMBLabel"><mba:message		key="ForgotUserid.state" /></Label></Panel>
<Panel id="emailValueLabel" styleclass="clsFMBElementStyle2">
<Label id="emailLabelValue" name="emailLabelValue"	styleclass="clsFMBLabelMedium"><mba:out name="State"		object="cache" /></Label></Panel></Panel>


<Panel id="emailPanel" styleclass="clsFMBRowStyle"	widget-id="PPassword_prathamesh_r">
<Panel id="emailLabelPanel" styleclass="clsFMBElementStyle1">
<Label id="emailLabel" styleclass="clsFMBLabel"><mba:message		key="ForgotUserid.country" /></Label></Panel>
<Panel id="emailValueLabel" styleclass="clsFMBElementStyle2">
<Label id="emailLabelValue" name="emailLabelValue"	styleclass="clsFMBLabelMedium"><mba:out name="Country"		object="cache" /></Label></Panel></Panel>


<Panel id="emailPanel" styleclass="clsFMBRowStyle"	widget-id="PPassword_prathamesh_r">
<Panel id="emailLabelPanel" styleclass="clsFMBElementStyle1">
<Label id="emailLabel" styleclass="clsFMBLabel"><mba:message		key="ForgotUserid.postalcode" /></Label></Panel>
<Panel id="emailValueLabel" styleclass="clsFMBElementStyle2">
<Label id="emailLabelValue" name="emailLabelValue"	styleclass="clsFMBLabelMedium"><mba:out name="PostalCode"		object="cache" /></Label></Panel></Panel>

<Panel id="pnl_btns" styleclass="clsFMBFormTwoButton"
	widget-id="FMBFORMTWOBUTTONS_sumalatha_kotturu">
<Button anchor="ForgotUserId" id="CancelRq" name="CancelRq" type="button"
	styleclass="clsFMBButtonCancel">
	<mba:message key="Payment.BillPayment.CancelButton" />
</Button>
       <Button id="Confirm" styleclass="clsFMBSingleButton"   type="submit" name="Confirm">
		<mba:message key="ForgotUserid.continue" />
</Button>
</Panel>

</Panel>


</Panel>
	
	
<SessKey>
<mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam /></Viewcontainer>