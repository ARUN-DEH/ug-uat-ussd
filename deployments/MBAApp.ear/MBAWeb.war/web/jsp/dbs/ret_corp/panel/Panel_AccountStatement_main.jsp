<%@ include file="CommonInclude.jsp"%><Viewcontainer
	id="Panel_AccountStatement_main" pagetype="New"
	styleclass="clsFMBViewcontainer">
<Panel id="master_panel" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header_panel" styleclass="clsFMBModuleHeaderPanel">
<Panel id="module_panel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
		key="Panel.Label.Accountstatement" /></Label></Panel>
<Panel id="favPanel" styleclass="clsFMBFavPanel">
<mba:favorite /></Panel>
<Panel id="help_panel" styleclass="clsFMBHelpPanel">
<mba:Help /></Panel></Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">
<Panel id="fromacc_panel" styleclass="clsFMBRowStyle"
	widget-id="FMBSELECTCURRENCYDROPDOWN_sumalatha_kotturu">
<Panel id="fromacc" styleclass="clsFMBElementStyle1">
<Label id="acc_label" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.AccNbrLbl" /></Label></Panel>
<Panel id="fromacc_val" styleclass="clsFMBElementStyle2">
<Select id="AccountID" name="AccountID"
	styleclass="clsFMBSelectCurrFreqDropDown" viewmode="picker"><mba:forEach
		items="${ValueObject1}" var="variable" varStatus="position">
		<Option value="<mba:out value="${position.index}"/>"
			<mba:if test="${variable.accountNumber  eq PRIMARY_ACCOUNTID}">selected="1"</mba:if>>
			<mba:out value="${variable.accountNumber}" entity="ACCOUNTID" />-<mba:out value="${variable.accountBalance}" />
		</Option>
	</mba:forEach></Select></Panel></Panel>
<Panel id="freq_panel" styleclass="clsFMBRowStyle"
	widget-id="PPassword_prathamesh_r">
<Panel id="freq_display" styleclass="clsFMBElementStyle1">
<Label id="freq_label" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.FreqLabel" /></Label></Panel>
<Panel id="freq_val" styleclass="clsFMBElementStyle2">
<Select id="StatementFreq" name="StatementFreq"
	styleclass="clsFMBFromAcctDropDown" viewmode="picker"><mba:out
		name="statementfrequency_tablet" object="cache" /></Select></Panel></Panel>
<Panel id="statdate_panel" styleclass="clsFMBRowStyle"
	widget-id="FMBDATE_sumalatha_kotturu">
<Panel id="statdate_display" styleclass="clsFMBElementStyle1">
<Label id="statdate_label" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.StmtDateLbl" /></Label></Panel>
<Panel id="statdate_val" styleclass="clsFMBElementStyle2">
<Date format="${MBPanel_DateFormat}" id="TXN_DATE" name="TXN_DATE"
	styleclass="clsFMBDatePicker">${fn:parseCurrentDateWithFormat(cm,MBPanel_DateFormat)}</Date></Panel></Panel>
<Panel id="dispatch_mode_panel" styleclass="clsFMBRowStyle"
	widget-id="FMBUSERNAME_prathamesh_r">
<Panel id="dispatch_display" styleclass="clsFMBElementStyle1">
<Label id="dispatch_label" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.DispModeLbl" /></Label></Panel>
<Panel id="dispatch_val" styleclass="clsFMBElementStyle2">
<Select id="Dispatch" name="Dispatch"
	styleclass="clsFMBSelectCurrFreqDropDown" viewmode="picker"><mba:out
		name="dispatchmode_tablet" object="cache" /></Select></Panel></Panel>
<Panel id="email_panel" styleclass="clsFMBRowStyle"
	widget-id="FMBSELECTCURRENCYDROPDOWN_sumalatha_kotturu">
<Panel id="email_display" styleclass="clsFMBElementStyle1">
<Label id="email_label" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.EmailLbl" /></Label></Panel>
<Panel id="email_val" styleclass="clsFMBElementStyle2">
<Input id="Email" name="Email" styleclass="clsFMBTextbox" type="text"></Input></Panel></Panel>
<Panel id="button_panel" styleclass="clsFMBFormTwoButton"
	widget-id="FMBFormTwoButton_sivanagaraju_k">
<Button anchor="Panel_ServiceRqs" id="ButtonCancel" name="ButtonCancel"
	styleclass="clsFMBButtonCancel" type="button">
	<mba:message key="Panel.Button.Cancel" />
</Button>
<Button id="SubmitOnlineRq" name="SubmitOnlineRq"
	styleclass="clsFMBContinueButton" type="submit">
	<mba:message key="Panel.Button.Continue" />
</Button>
</Panel></Panel></Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam /></Viewcontainer>