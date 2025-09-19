<%@ include file="CommonInclude.jsp"%><Viewcontainer
	id="Panel_Operative" pagetype="New" styleclass="clsFMBViewcontainer">
<Panel id="master_panel" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header_panel" styleclass="clsFMBModuleHeaderPanel">
<Panel id="module_panel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
		key="Panel.Label.OperativeAccounts" /></Label></Panel>
<Panel id="help_panel" styleclass="clsFMBHelpPanel">
<mba:Help /></Panel></Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">
<Pivot detailsheight="90%" id="PivotId" selectedpivot="0"
	styleclass="abc" summaryheight="10%" type="pivotsegment">
	
<c:set var="OAO_FLAG"  value="${requestScope['UI_CACHE_MANAGER'].cache['OAO_FLAG']}" />
<c:set var="OA_OPEN"  value="${requestScope['UI_CACHE_MANAGER'].cache['OA_OPEN']}" />
<c:set var="ODRFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['ODR_FLAG']}" />
<c:set var="DEMAND_DRAFT"  value="${requestScope['UI_CACHE_MANAGER'].cache['DEMAND_DRAFT']}" />
<c:if test="${OAO_FLAG=='1'}">
<c:if test="${OA_OPEN=='Y'}">
<Pivotview id="Seg1" styleclass="abc">
<Summary id="SummaryId1" itemwidth="280px" styleclass="abc">
	<Label id="Seg1" name="Seg1"
		styleclass="clsFMBPivotTransfersSummaryLabel"><mba:message
			key="Panel.Label.OOA" /></Label>
</Summary>
<Details id="Seg1_Details" styleclass="abc">
	<Panel id="Seg1_Panel" styleclass="clsFMBMainList"
		widget-id="PUsername_prathamesh_r">
	<Panel id="date_panel" styleclass="clsFMBRowStyle"
		widget-id="FMBDATE_sumalatha_kotturu">
	<Panel id="date_display" styleclass="clsFMBElementStyle1">
	<Label id="date_text" styleclass="clsFMBLabel"><mba:message
			key="Panel.Label.Date" /></Label></Panel>
	<Panel id="date_input" styleclass="clsFMBElementStyle2">
	<Date format="${MBPanel_DateFormat}" id="PROCESS_DATE"
		name="PROCESS_DATE" styleclass="clsFMBDatePicker">${fn:parseCurrentDateWithFormat(cm,MBPanel_DateFormat)}</Date></Panel></Panel>
	<Panel id="amount_panel" styleclass="clsFMBRowStyle"
		widget-id="FMBAMOUNT_sumalatha_kotturu">
	<Panel id="amount_display" styleclass="clsFMBElementStyle1">
	<Label id="amount_text" styleclass="clsFMBLabel"><mba:message
			key="Panel.Label.Amount" /></Label></Panel>
	<Panel id="amount_input" styleclass="clsFMBElementStyle2">
	<Input id="USERENTEREDAMOUNT" name="USERENTEREDAMOUNT"
		styleclass="clsFMBAmountTextbox" type="number"></Input></Panel></Panel>
	<Panel id="currdropdown_panel" styleclass="clsFMBRowStyle"
		widget-id="FMBSELECTCURRENCYDROPDOWN_sumalatha_kotturu">
	<Panel id="currency_display" styleclass="clsFMBElementStyle1">
	<Label id="currency_text" styleclass="clsFMBLabel"><mba:message
			key="Panel.Label.Currency" /></Label></Panel>
	<Panel id="currency_input" styleclass="clsFMBElementStyle2">
	<Select id="USERCHOSENCURRENCY" name="USERCHOSENCURRENCY"
		styleclass="clsFMBSelectCurrFreqDropDown" viewmode="picker"><mba:forEach
			items="${ValueObject5}" var="variable" varStatus="position">
			<Option value="<mba:out value="${variable.description}"  />|<mba:out value="${variable.code}"  />">
			<mba:if test="${variable.code  eq USERCHOSENCURRENCY}">selected="1"</mba:if>><mba:out
			value="${variable.description}" /></Option>
	</mba:forEach>
</Select>
</Panel>
</Panel>
	<Panel id="account_panel" styleclass="clsFMBRowStyle"
		widget-id="FMBACCOUNTNO_sumalatha_kotturu">
	<Panel id="account_display" styleclass="clsFMBElementStyle1">
	<Label id="account_text" styleclass="clsFMBLabel"><mba:message
			key="Panel.Label.AccountNo" /></Label></Panel>
	<Panel id="account_input" styleclass="clsFMBElementStyle2">
	<Select id="USERCHOSENACCID" name="USERCHOSENACCID"
		styleclass="clsFMBFromAcctDropDown" viewmode="picker"><mba:forEach
			items="${ValueObject1}" var="variable" varStatus="position">
			<Option value="<mba:out value="${variable.accountNumber}"  />"
				<mba:if test="${variable.accountNumber  eq PRIMARY_ACCOUNTID}">selected="1"</mba:if>>
				<mba:out value="${variable.accountNumber}" entity="ACCOUNTID" />-<mba:out value="${variable.accountBalance}" />
			</Option>
		</mba:forEach></Select></Panel></Panel>
	<Panel id="branch_panel" styleclass="clsFMBRowStyle"
		widget-id="FMBSELECTCURRENCYDROPDOWN_sumalatha_kotturu">
	<Panel id="branch_display" styleclass="clsFMBElementStyle1">
	<Label id="Opr_branch" styleclass="clsFMBLabel"><mba:message
			key="Panel.Label.Branch" /></Label></Panel>
	<Panel id="branch_input" styleclass="clsFMBElementStyle2">
	<Select id="OPERATIVEBRANCH" name="OPERATIVEBRANCH"
		styleclass="clsFMBSelectCurrFreqDropDown" viewmode="picker"><mba:forEach
			items="${ValueObject7}" var="variable" varStatus="position">
			<Option	value="<mba:out value="${variable.branchName}"  />|<mba:out value="${variable.branchId}"  />">
				<mba:out value="${variable.branchName}" entity="ACCOUNTID" />
			</Option>
		</mba:forEach></Select></Panel></Panel>
	<Panel id="details_panel" styleclass="clsFMBRowStyle">
	<Label id="persoanl_label" styleclass="clsFMBLabel"><mba:message
			key="Panel.Label.Personaldetails" /></Label></Panel>
	<Panel id="name_panel" styleclass="clsFMBRowStyle"
		widget-id="FMBUSERNAME_prathamesh_r">
	<Panel id="name_display" styleclass="clsFMBElementStyle1">
	<Label id="name_text" styleclass="clsFMBLabel"><mba:message
			key="Panel.Label.Name" /></Label></Panel>
	<Panel id="name_input" styleclass="clsFMBElementStyle2">
	<Input id="USERNAME" name="USERNAME" styleclass="clsFMBTextbox"
	type="text" value="${USERNAME}"></Input>
</Panel>
</Panel>
	<Panel id="address_panel" styleclass="clsFMBRowStyle"
		widget-id="FMBUSERNAME_prathamesh_r">
	<Panel id="address_display" styleclass="clsFMBElementStyle1">
	<Label id="address_label" styleclass="clsFMBLabel"><mba:message
			key="Panel.Label.Address" /></Label></Panel>
	<Panel id="address_input" styleclass="clsFMBElementStyle2">
	<Input id="ADDRESS" name="ADDRESS" styleclass="clsFMBTextbox"
	type="textarea" value="${USERADDRESS}"></Input>
</Panel>
</Panel>
	<Panel id="city_panel" styleclass="clsFMBRowStyle"
		widget-id="PPassword_prathamesh_r">
	<Panel id="city_display" styleclass="clsFMBElementStyle1">
	<Label id="city_label" styleclass="clsFMBLabel"><mba:message
			key="Panel.Label.City" /></Label></Panel>
	<Panel id="city_input" styleclass="clsFMBElementStyle2">
<Input id="CITY" name="CITY" styleclass="clsFMBTextbox" type="text" value="${CITY}"></Input>
</Panel>
</Panel>
	<Panel id="pincode_panel" styleclass="clsFMBRowStyle"
		widget-id="PPassword_prathamesh_r">
	<Panel id="pincode_display" styleclass="clsFMBElementStyle1">
	<Label id="pincode_text" styleclass="clsFMBLabel"><mba:message
			key="Panel.Label.Pincode" /></Label></Panel>
	<Panel id="pincode_input" styleclass="clsFMBElementStyle2">
	<Input id="PINCODE" name="PINCODE" styleclass="clsFMBTextbox"
	type="text" value="${POSTALCODE}"></Input>
</Panel>
</Panel>
	<Panel id="country_panel" styleclass="clsFMBRowStyle"
		widget-id="PPassword_prathamesh_r">
	<Panel id="country_display" styleclass="clsFMBElementStyle1">
	<Label id="country_text" styleclass="clsFMBLabel"><mba:message
			key="Panel.Label.Country" /></Label></Panel>
	<Panel id="country_input" styleclass="clsFMBElementStyle2">

<Select id="COUNTRY" name="COUNTRY"
	styleclass="clsFMBSelectCurrFreqDropDown" viewmode="picker">
	<mba:forEach items="${ValueObject6}" var="variable"
		varStatus="position">
		<Option
			value="<mba:out value="${variable.code}"  />"><mba:out
			value="${variable.description}" /></Option>
	</mba:forEach>
</Select>
</Panel>
</Panel>
	<Panel hidden="1" id="pnl_hidden" styleclass="clsFMBVerticalPanel">
	<Input hidden="1" id="RequestId" name="RequestId"
		styleclass="clsFMBLabel" type="text" value="ACO">ACO</Input>
	</Panel>
	<Panel id="button_seg1_panel" styleclass="clsFMBButtonPanel"
		widget-id="FMBFormTwoButton_sivanagaraju_k">
	<Button anchor="Panel_ServiceRqs" id="Cancel" name="Cancel"
		styleclass="clsFMBButtonCancel" type="button">
		<mba:message key="Panel.Button.Cancel" />
	</Button>
	<Button id="Confirm" name="Confirm" styleclass="clsFMBContinueButton"
		type="submit">
		<mba:message key="Panel.Button.Continue" />
	</Button>
	</Panel></Panel>
</Details></Pivotview>
</c:if></c:if>
<c:if test="${ODRFlag=='1'}">
<c:if test="${DEMAND_DRAFT=='Y'}">
<Pivotview id="Seg2" styleclass="abc">
<Summary id="SummaryId2" itemwidth="340px" styleclass="abc">
	<Label id="Seg2" name="Seg2"
		styleclass="clsFMBPivotTransfersSummaryLabel"><mba:message
			key="Panel.Label.RDD" /></Label>
</Summary>
<Details id="Seg2_Details" styleclass="abc">
	<Panel id="Seg2_Panel" styleclass="clsFMBMainList"
		widget-id="PUsername_prathamesh_r">
	<Panel id="acc_panel" styleclass="clsFMBRowStyle"
		widget-id="FMBACCOUNTNO_sumalatha_kotturu">
	<Panel id="acc_label" styleclass="clsFMBElementStyle1">
	<Label id="accountnolabel" styleclass="clsFMBLabel"><mba:message
			key="Panel.Label.AccountNo" /></Label></Panel>
	<Panel id="acc_value" styleclass="clsFMBElementStyle2">
	<Select id="ACCOUNTNO" name="ACCOUNTNO"
		styleclass="clsFMBFromAcctDropDown" viewmode="picker"><mba:forEach
			items="${ValueObject1}" var="variable" varStatus="position">
			<Option value="<mba:out value="${variable.accountNumber}"/>|<mba:out value="${variable.currencyCode}"/>">
				<mba:out value="${variable.accountNumber}"/>
			</Option>
		</mba:forEach></Select></Panel></Panel>
	<Panel id="benif_name_panel" styleclass="clsFMBRowStyle"
		widget-id="FMBUSERNAME_prathamesh_r">
	<Panel id="benif_name" styleclass="clsFMBElementStyle1">
	<Label id="benif_label" styleclass="clsFMBLabel"><mba:message
			key="Panel.Label.Beneficiaryname" /></Label></Panel>
	<Panel id="benif_value" styleclass="clsFMBElementStyle2">
	<Input id="BENIF_NAME" name="BENIF_NAME" styleclass="clsFMBTextbox"
		type="text" value="${BENIF_NAME}"></Input></Panel></Panel>
	<Panel id="rddcity_panel" styleclass="clsFMBRowStyle"
		widget-id="PPassword_prathamesh_r">
	<Panel id="city_label_panel" styleclass="clsFMBElementStyle1">
	<Label id="rdd_city_label" styleclass="clsFMBLabel"><mba:message
			key="Panel.Label.City" /></Label></Panel>
	<Panel id="city_value_panel" styleclass="clsFMBElementStyle2">
	<Input id="CITY_RDD" name="CITY" styleclass="clsFMBTextbox" type="text" value="${CITY}"></Input></Panel></Panel>
	<Panel id="rddamount_panel" styleclass="clsFMBRowStyle"
		widget-id="FMBAMOUNT_sumalatha_kotturu">
	<Panel id="amount_label" styleclass="clsFMBElementStyle1">
	<Label id="label_amount" styleclass="clsFMBLabel"><mba:message
			key="Panel.Label.Amount" /></Label></Panel>
	<Panel id="amount_value" styleclass="clsFMBElementStyle2">
	<Input id="AMOUNT" name="AMOUNT" styleclass="clsFMBAmountTextbox"
		type="number" value="${AMOUNT}"></Input></Panel></Panel>
	<Panel id="rddbranch_panel" styleclass="clsFMBRowStyle"
		widget-id="PPassword_prathamesh_r">
	<Panel id="branchlabel" styleclass="clsFMBElementStyle1">
	<Label id="branchtext" styleclass="clsFMBLabel"><mba:message
			key="Panel.Label.Branch" /></Label></Panel>
	<Panel id="branch_value" styleclass="clsFMBElementStyle7">
	<Input id="BRANCH" name="BRANCH" styleclass="clsFMBPasswordTextbox_OTP" type="text" value="${BRANCH_NAME}"></Input>
	<Button id="lookup" name="lookup" styleclass="clsFMBContinueButton"
		type="submit">
		<mba:message key="Panel.Button.Lookup" />
	</Button>
	</Panel></Panel>
	<Panel hidden="1" id="pnl_hidden1" styleclass="clsFMBVerticalPanel">
	<Input hidden="1" id="RequestId1" name="RequestId1"
		styleclass="clsFMBLabel" type="text" value="ODR">ODR</Input>
	</Panel>
	<Panel id="rdd_button_panel" styleclass="clsFMBButtonPanel"
		widget-id="FMBFormTwoButton_sivanagaraju_k">
	<Button anchor="Panel_ServiceRqs" id="Cancel_rdd" name="Cancel_rdd"
		styleclass="clsFMBButtonCancel" type="button">
		<mba:message key="Panel.Button.Cancel" />
	</Button>
	<Button id="Confirm_rdd" name="Confirm_rdd"
		styleclass="clsFMBContinueButton" type="submit">
		<mba:message key="Panel.Button.Continue" />
	</Button>
	</Panel></Panel>
</Details></Pivotview>
</c:if></c:if>
</Pivot></Panel></Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam /></Viewcontainer>