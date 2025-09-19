<%@ include file="CommonInclude.jsp"%><Viewcontainer id="Panel_Deposit"
	pagetype="New" styleclass="clsFMBViewcontainer">
<Panel id="master_panel" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include file="Panel_Header.jsp"%></Panel>
<Panel id="module_header_panel" styleclass="clsFMBModuleHeaderPanel">
<Panel id="module_panel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message key="Panel.Button.Da" /></Label>
</Panel>
</Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">
<Pivot detailsheight="90%" id="PivotId" selectedpivot="0" styleclass="abc" summaryheight="10%" type="pivotsegment">

<c:set var="FDRFlag"  value="${FDR_FLAG}" />
<c:set var="FDBFlag"  value="${FDB_FLAG}" />
<c:set var="FDRenewal"  value="${FD_RENEWAL}" />
<c:set var="FDBreak"  value="${FD_BREAK}" />
<c:set var="FDOFlag"  value="${FDO_FLAG}" />
<c:set var="FDOpen"  value="${FD_OPEN}" />
	
<mba:if test="${(FDOFlag == '1' and FDOpen eq 'Y')}">	
	<Pivotview id="Seg1" styleclass="abc">
	<Summary id="SummaryId1" itemwidth="280px" styleclass="abc">
	<Label id="Seg1" name="Seg1" styleclass="clsFMBPivotCreditCardsSummaryLabel"><mba:message key="Panel.Label.OFD" /></Label>
	</Summary>
	<Details id="Seg1_Details" styleclass="abc">
	<Panel id="Seg1_Panel" styleclass="clsFMBMainList" widget-id="PUsername_prathamesh_r">
	<Panel id="amount_panel" styleclass="clsFMBRowStyle" widget-id="FMBDATE_sumalatha_kotturu">
	<Panel id="amount_label" styleclass="clsFMBElementStyle1">
	<Label id="amount" styleclass="clsFMBLabel"><mba:message key="Panel.Label.Depositamount" /></Label>
	</Panel>
	<Panel id="amount_value" styleclass="clsFMBElementStyle2">
	<Input id="AMOUNT" name="AMOUNT" styleclass="clsFMBAmountTextbox" type="number"></Input>
	</Panel>
	</Panel>
	<Panel id="period_panel" styleclass="clsFMBRowStyle" widget-id="FMBAMOUNT_sumalatha_kotturu">
	<Panel id="period_display" styleclass="clsFMBElementStyle1">
	<Label id="period_label" styleclass="clsFMBLabel"><mba:message key="Panel.Label.Period" /></Label>
	</Panel>
	<Panel id="period_value" styleclass="clsFMBElementStyle3">
	<Input id="depositDurationMonths" name="depositDurationMonths"
		placeholder="months" styleclass="clsFMBSmallTextbox" type="number"></Input>
	<Input id="depositDurationDays" name="depositDurationDays"
		placeholder="days" styleclass="clsFMBSmallTextbox" type="number"></Input>
	</Panel>
	</Panel>
	<Panel id="acc_panel" styleclass="clsFMBRowStyle"
		widget-id="FMBSELECTCURRENCYDROPDOWN_sumalatha_kotturu">
	<Panel id="acc_display" styleclass="clsFMBElementStyle1">
	<Label id="acc_label" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.AccountNo" /></Label>
	</Panel>
	<Panel id="acc_value" styleclass="clsFMBElementStyle2">
	<Select id="Debit_Account" name="Debit_Account"
		styleclass="clsFMBSelectCurrFreqDropDown" viewmode="picker">
		<mba:forEach items="${ValueObject1}" var="variable"
			varStatus="position">
			<Option value="<mba:out value="${variable.accountNumber}"  />"
				<mba:if test="${variable.accountNumber  eq PRIMARY_ACCOUNTID}">selected="1"</mba:if>><mba:out
				value="${variable.accountNumber}" entity="ACCOUNTID" />-<mba:out
				value="${variable.accountBalance}" /></Option>
		</mba:forEach>
	</Select>
	</Panel>
	</Panel>
	<Panel id="date_panel" styleclass="clsFMBRowStyle"
		widget-id="FMBACCOUNTNO_sumalatha_kotturu">
	<Panel id="date_display" styleclass="clsFMBElementStyle1">
	<Label id="date_label" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.Date" /></Label>
	</Panel>
	<Panel id="date_value" styleclass="clsFMBElementStyle2">
	<Date format="${MBPanel_DateFormat}" id="DATE" name="DATE"
		styleclass="clsFMBDatePicker"> ${fn:parseCurrentDateWithFormat(cm, MBPanel_DateFormat)}
	</Date>
	</Panel>
	</Panel>
	<Panel id="id_panel" styleclass="clsFMBRowStyle"
		widget-id="FMBSELECTCURRENCYDROPDOWN_sumalatha_kotturu">
	<Panel id="id_display" styleclass="clsFMBElementStyle1">
	<Label id="id_label" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.Identificationnumber" /></Label>
	</Panel>
	<Panel id="id_value" styleclass="clsFMBElementStyle2">
	<Input id="IDNO" name="IDNO" styleclass="clsFMBTextbox" type="text"></Input>
	</Panel>
	</Panel>
	<Panel id="branch_panel" styleclass="clsFMBRowStyle"
		widget-id="FMBUSERNAME_prathamesh_r">
	<Panel id="branch_display" styleclass="clsFMBElementStyle1">
	<Label id="branch_label" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.Branch" /></Label>
	</Panel>
	<Panel id="branch_value" styleclass="clsFMBElementStyle2">
	<Select id="BRANCH" name="BRANCH"
		styleclass="clsFMBSelectCurrFreqDropDown" viewmode="picker">
		<mba:forEach items="${ValueObject7}" var="variable" varStatus="position">
			<Option value="<mba:out value="${position.index}"/>"><mba:out value="${variable.branchName}" /></Option>
		</mba:forEach>
	</Select>
	</Panel>
	</Panel>
	<Panel id="tax_panel" styleclass="clsFMBVerticalRadioPanel">
		<Label id="taxop_display" styleclass="clsFMBRadioLabel"><mba:message
			key="Panel.Label.Taxoperative" /></Label>
		<Panel id="TaxOperative_panel1" styleclass="clsFMBRadioWidget">
			<Input checked="1" id="rd1" name="TaxOperative" styleclass="clsFMBRadio"
				type="radio" value="No"></Input>
			<Label id="lbl_rd1" styleclass="clsFMBLabel"><mba:message
				key="Panel.Label.No" /></Label>
		</Panel>
		<Panel id="TaxOperative_panel2" styleclass="clsFMBRadioWidget">
		<Input id="rd2" name="TaxOperative" styleclass="clsFMBRadio"
			type="radio" value="Yes"></Input>
		<Label id="lbl_rd2" styleclass="clsFMBLabel"><mba:message
			key="Panel.Label.Yes" /></Label>
		</Panel>
	</Panel>
	<Panel id="instruction_panel" styleclass="clsFMBVerticalPanel"
		widget-id="PPassword_prathamesh_r">
	<Label id="rri_label" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.RRinstructions" /></Label>
	</Panel>
	<Panel id="transfer_panel" styleclass="clsFMBVerticalRadioPanel">
		<Label id="transfer_label" styleclass="clsFMBRadioLabel"><mba:message
			key="Panel.Label.Transferproceedsto" /></Label>
		<Panel id="transfer_value1" styleclass="clsFMBRadioWidget">
		<Input checked="1" id="rd3" name="TRANSFERTYPE" styleclass="clsFMBRadio"
			type="radio" value="MyAcc"></Input>
		<Label id="lbl_rd3" styleclass="clsFMBLabel"><mba:message
			key="Panel.Label.Account" /></Label>
		</Panel>
		<Panel id="transfer_value2" styleclass="clsFMBRadioWidget">
		<Input id="rd4" name="TRANSFERTYPE" styleclass="clsFMBRadio"
			type="radio" value="Cheque"></Input>
		<Label id="lbl_rd4" styleclass="clsFMBLabel"><mba:message
			key="Panel.Label.Cheque" /></Label>
		</Panel>
	</Panel>
	<Panel id="principle_panel" styleclass="clsFMBVerticalRadioPanel">
		<Label id="principle_label" styleclass="clsFMBRadioLabel"><mba:message
			key="Panel.Label.Principlematurity" /></Label>
		<Panel id="principle_value1" styleclass="clsFMBRadioWidget">
		<Input checked="1" id="rd5" name="PrincipalMaturity"
			styleclass="clsFMBRadio" type="radio" value="Renew"></Input>
		<Label id="lbl_rd5" styleclass="clsFMBLabel"><mba:message
			key="Open.Deposit.Account.Renew" /></Label>
		</Panel>
		<Panel id="principle_value2" styleclass="clsFMBRadioWidget">
		<Input id="rd6" name="PrincipalMaturity" styleclass="clsFMBRadio"
			type="radio" value="Redeem"></Input>
		<Label id="lbl_rd6" styleclass="clsFMBLabel"><mba:message
			key="Open.Deposit.Account.Redeem" /></Label>
		</Panel>
	</Panel>
	<Panel id="interest_panel" styleclass="clsFMBVerticalRadioPanel_four">
		<Label id="interest_label" styleclass="clsFMBRadioLabel"><mba:message
			key="Panel.Label.Interestinstructions" /></Label>
		<Panel id="interest_value1" styleclass="clsFMBRadioWidget">
		<Input checked="1" id="r1" name="InstructType" styleclass="clsFMBRadio"
			type="radio" value="RenInt"></Input>
		<Label id="lbl_r1" styleclass="clsFMBLabel"><mba:message
			key="Open.Deposit.Account.Renew" /></Label>
		</Panel>
		<Panel id="inflow_panel" styleclass="clsFMBElementStyle2">
		<Select id="Inflow" name="Inflow" styleclass="clsFMBFromAcctDropDown"
			viewmode="picker">
			<mba:forEach items="${ValueObject5}" var="variable"
				varStatus="position">
				<Option value="<mba:out value="${variable.code}"  />"><mba:out
					value="${variable.description}" /></Option>
			</mba:forEach>
		</Select>
		</Panel>
		<Panel id="interest_value2" styleclass="clsFMBRadioWidget">
		<Input id="r2" name="InstructType" styleclass="clsFMBRadio" type="radio"
			value="RedInt"></Input>
		<Label id="lbl_r2" styleclass="clsFMBLabel"><mba:message
			key="Open.Deposit.Account.Redeem" /></Label>
		</Panel>
		<Panel id="outflow_panel" styleclass="clsFMBElementStyle2">
		<Select id="Outflow" name="Outflow" styleclass="clsFMBFromAcctDropDown"
			viewmode="picker">
			<mba:forEach items="${ValueObject5}" var="variable"
				varStatus="position">
				<Option value="<mba:out value="${variable.code}"  />"><mba:out
					value="${variable.description}" /></Option>
			</mba:forEach>
		</Select>
		</Panel>
	</Panel>
	
	<Panel id="button_panel" styleclass="clsFMBFormTwoButton"
		widget-id="FMBFormTwoButton_sivanagaraju_k">
	<Button anchor="Panel_ServiceRqs" id="Cancel" name="Cancel"
		styleclass="clsFMBButtonCancel" type="button"><mba:message
		key="Panel.Button.Cancel" /></Button>
	<Button id="NextRq" name="NextRq" styleclass="clsFMBContinueButton"
		type="submit"><mba:message key="Panel.Button.Continue" /></Button>
	</Panel>
	</Panel>
	</Details>
	</Pivotview>
</mba:if>

<mba:if test="${(FDRFlag == '1' and FDRenewal eq 'Y')}">
<Pivotview id="Seg2" styleclass="abc">
<Summary id="SummaryId2" itemwidth="340px" styleclass="abc">
<Label id="Seg2" name="Seg2"
	styleclass="clsFMBPivotCreditCardsSummaryLabel"><mba:message
	key="Panel.Label.RFD" /></Label>
</Summary>
<Details id="Seg2_Details" styleclass="abc">
<Panel id="Seg2_Panel" styleclass="clsFMBMainList"
	widget-id="PUsername_prathamesh_r">
<Panel id="debitacc_panel" styleclass="clsFMBRowStyle"
	widget-id="FMBACCOUNTNO_sumalatha_kotturu">
<Panel id="debitacc_display" styleclass="clsFMBElementStyle1">
<Label id="dep_renew_panel" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.Depositaccount" /></Label>
</Panel>
<Panel id="depacc_value" styleclass="clsFMBElementStyle2">
<Select id="Deposit_Account" name="Deposit_Account"
	styleclass="clsFMBFromAcctDropDown" viewmode="picker">
	<mba:forEach items="${ValueObject2}" var="variable"
		varStatus="position">
		<Option value="<mba:out value="${variable.accountNumber}"  />"><mba:out
			value="${variable.accountNumber}" entity="ACCOUNTID" /></Option>
	</mba:forEach>
</Select>
</Panel>
</Panel>
<Panel id="type_panel" styleclass="clsFMBRowStyle"
	widget-id="FMBACCOUNTNO_sumalatha_kotturu">
<Panel id="renew_display" styleclass="clsFMBElementStyle1">
<Label id="type_label" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.Type" /></Label>
</Panel>
<Panel id="renew_value" styleclass="clsFMBElementStyle2">
<Select id="RENEWAL" name="RENEWAL" styleclass="clsFMBFromAcctDropDown"
	viewmode="picker">
	<mba:forEach items="${ValueObject4}" var="variable"
		varStatus="position">
		<Option value="<mba:out value="${variable.code}"  />"><mba:out
			value="${variable.description}" /></Option>
	</mba:forEach>
</Select>
</Panel>
</Panel>
<Panel id="redeem_acc_panel" styleclass="clsFMBRowStyle"
	widget-id="FMBACCOUNTNO_sumalatha_kotturu">
<Panel id="redeem_acc_display" styleclass="clsFMBElementStyle1">
<Label id="redeem_acc_label" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.Redeemaccountno" /></Label>
</Panel>
<Panel id="redeem_acc_value" styleclass="clsFMBElementStyle2">
<Select id="Redeem_Account" name="Redeem_Account"
	styleclass="clsFMBFromAcctDropDown" viewmode="picker">
	<mba:forEach items="${ValueObject1}" var="variable"
		varStatus="position">
		<Option value="<mba:out value="${variable.accountNumber}"  />"><mba:out
			value="${variable.accountNumber}" entity="ACCOUNTID" /></Option>
	</mba:forEach>
</Select>
</Panel>
</Panel>
<Panel id="renew_period_panel" styleclass="clsFMBRowStyle"
	widget-id="FMBAMOUNT_sumalatha_kotturu">
<Panel id="renew_period_display" styleclass="clsFMBElementStyle1">
<Label id="renew_period_label" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.Period" /></Label>
</Panel>
<Panel id="renew_period_value" styleclass="clsFMBElementStyle3">
<Input id="depositDurationMonths" name="depositDurationMonths"
	placeholder="months" styleclass="clsFMBSmallTextbox" type="number"></Input>
<Input id="depositDurationDays" name="depositDurationDays"
	placeholder="days" styleclass="clsFMBSmallTextbox" type="number"></Input>
</Panel>
</Panel>


<Panel id="interest_renew_panel" styleclass="clsFMBVerticalRadioPanel_four">

	<Label id="renew_interest_label" styleclass="clsFMBRadioLabel"><mba:message key="Panel.Label.Interestinstructions" /></Label>

	<Panel id="renew_value_interest1" styleclass="clsFMBRadioWidget">
		<Input checked="1" id="rd9" name="InstructType" styleclass="clsFMBRadio" type="radio" value="CalculateInflow"></Input>
		<Label id="lbl_rd9" styleclass="clsFMBLabel"><mba:message key="Panel.Label.Reinvest" /></Label>
	</Panel>

	<Panel id="Inflow_renew_panel" styleclass="clsFMBElementStyle2">
		<Select id="Inflow_renew" name="Inflow" styleclass="clsFMBFromAcctDropDown" viewmode="picker">
			<mba:forEach items="${ValueObject5}" var="variable" varStatus="position">
				<Option value="<mba:out value="${variable.code}"/>"><mba:out value="${variable.description}" /></Option>
			</mba:forEach>
		</Select>
	</Panel>

	<Panel id="renew_value_interest2" styleclass="clsFMBRadioWidget">
		<Input id="rd10" name="InstructType" styleclass="clsFMBRadio" type="radio" value="CalculateOutflow"></Input>
		<Label id="lbl_rd10" styleclass="clsFMBLabel"><mba:message key="Open.Deposit.Account.Redeem" /></Label>
	</Panel>

	<Panel id="outflow_renew_panel" styleclass="clsFMBElementStyle2">
		<Select id="Outflow_renew" name="Outflow" styleclass="clsFMBFromAcctDropDown" viewmode="picker">
			<mba:forEach items="${ValueObject6}" var="variable" varStatus="position">
				<Option value="<mba:out value="${variable.code}"/>"><mba:out value="${variable.description}" /></Option>
			</mba:forEach>
		</Select>
	</Panel>
</Panel>
<Panel id="button_panel_renew" styleclass="clsFMBFormTwoButton"
	widget-id="FMBFormTwoButton_sivanagaraju_k">
<Button anchor="Panel_ServiceRqs" id="Cancel_renew" name="Cancel"
	styleclass="clsFMBButtonCancel" type="button"><mba:message
	key="Panel.Button.Cancel" /></Button>
<Button id="Confirm_renew" name="Confirm_renew"
	styleclass="clsFMBContinueButton" type="submit"><mba:message
	key="Panel.Button.Continue" /></Button>
</Panel>
</Panel>
</Details>
</Pivotview>
</mba:if>

<mba:if test="${(FDBFlag == '1' and FDBreak eq 'Y')}">
<Pivotview id="Seg3" styleclass="abc">
<Summary id="SummaryId3" itemwidth="340px" styleclass="abc">
<Label id="Seg3" name="Seg3"
	styleclass="clsFMBPivotCreditCardsSummaryLabel"><mba:message
	key="Panel.Label.BFD" /></Label>
</Summary>
<Details id="Seg3_Details" styleclass="abc">
<Panel id="Seg3_Panel" styleclass="clsFMBMainList"
	widget-id="PUsername_prathamesh_r">
<Panel id="account_fdbreak_panel" styleclass="clsFMBRowStyle"
	widget-id="FMBACCOUNTNO_sumalatha_kotturu">
<Panel id="account_label_panel" styleclass="clsFMBElementStyle1">
<Label id="acc_break_label" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.Depositaccount" /></Label>
</Panel>
<Panel id="acc_select_panel" styleclass="clsFMBElementStyle2">
<Select id="Deposit_Account_break" name="Deposit_Account"
	styleclass="clsFMBFromAcctDropDown" viewmode="picker">
	<mba:forEach items="${ValueObject2}" var="variable"
		varStatus="position">
		<Option value="<mba:out value="${variable.accountNumber}"  />"><mba:out
			value="${variable.accountNumber}" entity="ACCOUNTID" /></Option>
	</mba:forEach>
</Select>
</Panel>
</Panel>
<Panel id="fdbreakamountpanel" styleclass="clsFMBRowStyle"
	widget-id="FMBAMOUNT_sumalatha_kotturu">
<Panel id="amountbrk_panel" styleclass="clsFMBElementStyle1">
<Label id="amount_brk_label" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.Amounttobebroken" /></Label>
</Panel>
<Panel id="amount_value_break" styleclass="clsFMBElementStyle2">
<Input id="AMOUNT_fdb" name="AMOUNT" styleclass="clsFMBAmountTextbox"
	type="number"></Input>
</Panel>
</Panel>
<Panel id="datefdb_panel" styleclass="clsFMBRowStyle"
	widget-id="FMBDATE_sumalatha_kotturu">
<Panel id="fdb_date_panel" styleclass="clsFMBElementStyle1">
<Label id="date_label_fdb" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.Date" /></Label>
</Panel>
<Panel id="date_value_panel" styleclass="clsFMBElementStyle2">
<Date format="${MBPanel_DateFormat}" id="DATE_fdb" name="DATE"
	styleclass="clsFMBDatePicker"> ${fn:parseCurrentDateWithFormat(cm, MBPanel_DateFormat)}
</Date>
</Panel>
</Panel>
<Panel id="transfer_break_panel" styleclass="clsFMBVerticalRadioPanel">
<Label id="transfer_brklabel" styleclass="clsFMBRadioLabel"><mba:message
	key="Panel.Label.Transferproceedsto" /></Label>
<Panel id="transfer_brk_value1" styleclass="clsFMBRadioWidget">
<Input checked="1" id="rd11" name="TRANSFERTYPE"
	styleclass="clsFMBRadio" type="radio" value="account"></Input>
<Label id="lbl_rd11" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.Account" /></Label>
</Panel>
<Panel id="transfer_brk_value2" styleclass="clsFMBRadioWidget">
<Input id="rd12" name="TRANSFERTYPE" styleclass="clsFMBRadio"
	type="radio" value="cheque"></Input>
<Label id="lbl_rd12" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.Cheque" /></Label>
</Panel>
</Panel>
<Panel id="fdbdep_acc_panel" styleclass="clsFMBRowStyle"
	widget-id="FMBSELECTCURRENCYDROPDOWN_sumalatha_kotturu">
<Panel id="fdb_acc_label_panel" styleclass="clsFMBElementStyle1">
<Label id="fdb_acc_label" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.AccountNo" /></Label>
</Panel>
<Panel id="fdb_acc_value" styleclass="clsFMBElementStyle2">
<Select id="DEPSITACCOUNT" name="DEPSITACCOUNT"
	styleclass="clsFMBSelectCurrFreqDropDown" viewmode="picker">
	<mba:forEach items="${ValueObject1}" var="variable"
		varStatus="position">
		<Option value="<mba:out value="${variable.accountNumber}"  />"><mba:out
			value="${variable.accountNumber}" entity="ACCOUNTID" /></Option>
	</mba:forEach>
</Select>
</Panel>
</Panel>
<Panel id="button_panel_break" styleclass="clsFMBFormTwoButton"
	widget-id="FMBFormTwoButton_sivanagaraju_k">
<Button anchor="Panel_ServiceRqs" id="Cancel_break" name="Cancel"
	styleclass="clsFMBButtonCancel" type="button"><mba:message
	key="Panel.Button.Cancel" /></Button>
<Button id="Confirm_break" name="Confirm_break"
	styleclass="clsFMBContinueButton" type="submit"><mba:message
	key="Panel.Button.Continue" /></Button>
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