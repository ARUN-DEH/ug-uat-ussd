<%@ include file="CommonInclude.jsp"%><Viewcontainer id="Panel_Loan"
	pagetype="New" styleclass="clsFMBViewcontainer">
<Panel id="master_panel" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header_panel" styleclass="clsFMBModuleHeaderPanel">
<Panel id="module_panel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
	key="Panel.Button.La" /></Label>
</Panel>
<Panel id="help_panel" styleclass="clsFMBHelpPanel">
<mba:Help />
</Panel>
</Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">
<Pivot detailsheight="90%" id="PivotId" selectedpivot="0"
	styleclass="abc" summaryheight="10%" type="pivotsegment">
<c:set var="LAO_FLAG"  value="${LAO_FLAG}" />
<c:set var="LAO_OPEN"  value="${LAO_OPEN}" />
<mba:if test="${(LAO_FLAG == '1' and LAO_OPEN eq 'Y')}">	
<Pivotview id="Seg1" styleclass="abc">
<Summary id="SummaryId1"  styleclass="pivotpanel_IMPS">
<Label id="Seg1" name="Seg1"
	styleclass="clsFMBPivotTransfersSummaryLabel"><mba:message
	key="Panel.Label.acl" /></Label>
</Summary>
<Details id="Seg1_Details" styleclass="abc">
<Panel id="Seg1_Panel" styleclass="clsFMBMainList"
	widget-id="PUsername_prathamesh_r">
<Panel id="loan_panel" styleclass="clsFMBRowStyle"
	widget-id="FMBDATE_sumalatha_kotturu">
<Panel id="loan_amt_panel" styleclass="clsFMBElementStyle1">
<Label id="loan_label" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.loanamount" /></Label>
</Panel>
<Panel id="loan_value" styleclass="clsFMBElementStyle2">
<Input id="USERENTEREDAMOUNT" name="USERENTEREDAMOUNT"
	styleclass="clsFMBAmountTextbox" type="number"></Input>
</Panel>
</Panel>
<Panel id="currency_panel" styleclass="clsFMBRowStyle"
	widget-id="FMBSELECTCURRENCYDROPDOWN_sumalatha_kotturu">
<Panel id="currency_display_panel" styleclass="clsFMBElementStyle1">
<Label id="currency_label" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.Currency" /></Label>
</Panel>
<Panel id="currency_value" styleclass="clsFMBElementStyle2">
<Select id="USERCHOSENCURRENCY" name="USERCHOSENCURRENCY"
	styleclass="clsFMBSelectCurrFreqDropDown" viewmode="picker">
	<mba:forEach items="${ValueObject5}" var="variable"
		varStatus="position">
		<Option
			value="<mba:out value="${variable.description}"  />|<mba:out value="${variable.code}"  />"
			<mba:if test="${variable.defaultValue  eq true}">selected="1"</mba:if>><mba:out
			value="${variable.description}" /></Option>
	</mba:forEach>
</Select>
</Panel>
</Panel>
<Panel id="date_panel" styleclass="clsFMBRowStyle"
	widget-id="FMBACCOUNTNO_sumalatha_kotturu">
<Panel id="date_display_panel" styleclass="clsFMBElementStyle1">
<Label id="date_label" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.Date" /></Label>
</Panel>
<Panel id="date_value_panel" styleclass="clsFMBElementStyle2">
<Date format="${MBPanel_DateFormat}" id="LOAN_START_DATE"
	name="LOAN_START_DATE" styleclass="clsFMBDatePicker">
${fn:parseCurrentDateWithFormat(cm, MBPanel_DateFormat)}
</Date>
</Panel>
</Panel>
<Panel id="dm_panel" styleclass="clsFMBVerticalRadioPanel">
<Label id="dm_label" styleclass="clsFMBRadioLabel"><mba:message
	key="Panel.Label.Disbursementmode" /></Label>
<Panel id="dm_value_panel1" styleclass="clsFMBRadioWidget">
<Input checked="1" id="rd1" name="DISBURSEMENT_MODE"
	styleclass="clsFMBRadio" type="radio"
	value="<mba:out value="Credit to Account" />"></Input>
<Label id="lbl_dm1" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.Account" /></Label>
</Panel>
<Panel id="dm_value_panel2" styleclass="clsFMBRadioWidget">
<Input id="rd2" name="DISBURSEMENT_MODE" styleclass="clsFMBRadio"
	type="radio" value="<mba:out value="By Cheque" />"></Input>
<Label id="lbl_dm2" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.Cheque" /></Label>
</Panel>
</Panel>
<Panel id="acc_panel" styleclass="clsFMBRowStyle"
	widget-id="FMBSELECTCURRENCYDROPDOWN_sumalatha_kotturu">
<Panel id="acc_display_panel" styleclass="clsFMBElementStyle1">
<Label id="acc_label" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.AccountNo" /></Label>
</Panel>
<Panel id="acc_value_panel" styleclass="clsFMBElementStyle2">
<Select id="USERCHOSENACCID_LOAN" name="USERCHOSENACCID_LOAN"
	styleclass="clsFMBSelectCurrFreqDropDown" viewmode="picker">
	<mba:forEach items="${ValueObject1}" var="variable"
		varStatus="position">
		<Option value="<mba:out value="${variable.accountNumber}"  />"><mba:out
			value="${variable.accountNumber}" /></Option>
	</mba:forEach>
</Select>
</Panel>
</Panel>
<Panel id="interest_panel" styleclass="clsFMBRowStyle"
	widget-id="FMBAMOUNT_sumalatha_kotturu">
<Panel id="rate_display_panel" styleclass="clsFMBElementStyle1">
<Label id="interest_rate" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.interestrate" /></Label>
</Panel>
<Panel id="interest_value" styleclass="clsFMBElementStyle2">
<Label id="INTEREST_RATE_VALUE_D" name="INTEREST_RATE_VALUE_D"
	styleclass="clsFMBLabelMedium"><mba:out
	name="INTEREST_RATE_VALUE" object="cache" /></Label>
</Panel>
</Panel>
<Panel id="purpose_panel" styleclass="clsFMBRowStyle"
	widget-id="FMBSELECTCURRENCYDROPDOWN_sumalatha_kotturu">
<Panel id="purpose_display" styleclass="clsFMBElementStyle1">
<Label id="purpose_text" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.Purpose" /></Label>
</Panel>
<Panel id="purpose_value" styleclass="clsFMBElementStyle2">
<Input id="PURPOSE" name="PURPOSE" styleclass="clsFMBTextbox"
	type="text"></Input>
</Panel>
</Panel>
<Panel id="repay_panel" styleclass="clsFMBRowStyle"
	widget-id="PPassword_prathamesh_r">
<Label id="repayopts_label" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.repayopts" /></Label>
</Panel>
<Panel id="paymentmode_panel" styleclass="clsFMBVerticalRadioPanel">
<Label id="payment_label" styleclass="clsFMBRadioLabel"><mba:message
	key="Panel.Label.ppm" /></Label>
<Panel id="payment_value" styleclass="clsFMBRadioWidget">
<Input checked="1" id="pm1" name="PRINCIPAL_PAY_MODE"
	styleclass="clsFMBRadio" type="radio"
	value="<mba:out value="Debit to Account" />"></Input>
<Label id="lbl_pm1" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.Account" /></Label>
</Panel>
<Panel id="dm_value_panel2" styleclass="clsFMBRadioWidget">
<Input id="pm2" name="PRINCIPAL_PAY_MODE" styleclass="clsFMBRadio"
	type="radio" value="<mba:out value="By Cheque" />"></Input>
<Label id="lbl_pm2" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.Cheque" /></Label>
</Panel>
</Panel>
<Panel id="payacc_panel" styleclass="clsFMBRowStyle"
	widget-id="FMBUSERNAME_prathamesh_r">
<Panel id="payacc_display" styleclass="clsFMBElementStyle1">
<Label id="payacc_label" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.AccountNo" /></Label>
</Panel>
<Panel id="payacc_value" styleclass="clsFMBElementStyle2">
<Select id="PRIN_PAY_ACC" name="PRIN_PAY_ACC"
	styleclass="clsFMBSelectCurrFreqDropDown" viewmode="picker">
	<mba:forEach items="${ValueObject1}" var="variable"
		varStatus="position">
		<Option value="<mba:out value="${variable.accountNumber}"  />"><mba:out
			value="${variable.accountNumber}" /></Option>
	</mba:forEach>
</Select>
</Panel>
</Panel>
<Panel id="interestmode_panel" styleclass="clsFMBVerticalRadioPanel">
<Label id="ipm" styleclass="clsFMBRadioLabel"><mba:message
	key="Panel.Label.ipm" /></Label>
<Panel id="interestpay_value" styleclass="clsFMBRadioWidget">
<Input checked="1" id="ipm1" name="INTEREST_PAY_MODE"
	styleclass="clsFMBRadio" type="radio"
	value="<mba:out value="Debit to Account" />"></Input>
<Label id="lbl_ipm1" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.Account" /></Label>
</Panel>
<Panel id="dm_value_panel2" styleclass="clsFMBRadioWidget">
<Input id="ipm2" name="INTEREST_PAY_MODE" styleclass="clsFMBRadio"
	type="radio" value="<mba:out value="By Cheque" />"></Input>
<Label id="lbl_ipm2" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.Cheque" /></Label>
</Panel>
</Panel>
<Panel id="intacc_panel" styleclass="clsFMBRowStyle"
	widget-id="FMBUSERNAME_prathamesh_r">
<Panel id="intacc_display" styleclass="clsFMBElementStyle1">
<Label id="intacc_label" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.AccountNo" /></Label>
</Panel>
<Panel id="int_acc_value" styleclass="clsFMBElementStyle2">
<Select id="INT_PAY_ACC" name="INT_PAY_ACC"
	styleclass="clsFMBSelectCurrFreqDropDown" viewmode="picker">
	<mba:forEach items="${ValueObject1}" var="variable"
		varStatus="position">
		<Option value="<mba:out value="${variable.accountNumber}"  />"><mba:out
			value="${variable.accountNumber}" /></Option>
	</mba:forEach>
</Select>
</Panel>
</Panel>
<Panel hidden="1" id="pnl_hidden" styleclass="abc">
<Input id="INTEREST_RATE_VALUE" name="INTEREST_RATE_VALUE"
	styleclass="abc" type="text"
	value="<mba:out value="${INTEREST_RATE_VALUE}" />">
${INTEREST_RATE_VALUE}
</Input>
</Panel>
<Panel id="button_panel" styleclass="clsFMBFormTwoButton"
	widget-id="FMBFormTwoButton_sivanagaraju_k">
<Button anchor="Panel_ServiceRqs" id="Cancel" name="Cancel"
	styleclass="clsFMBButtonCancel" type="button"><mba:message
	key="Panel.Button.Cancel" /></Button>
<Button id="Confirm" name="Confirm" styleclass="clsFMBContinueButton"
	type="submit"><mba:message key="Panel.Button.Continue" /></Button>
</Panel>
</Panel>
</Details>
</Pivotview>
</mba:if>
</Pivot>
</Panel>
</Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" />
</SessKey>
<mba:mbparam />
</Viewcontainer>