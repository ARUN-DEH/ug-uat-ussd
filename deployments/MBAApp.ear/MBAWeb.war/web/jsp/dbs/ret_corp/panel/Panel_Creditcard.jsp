<%@ include file="CommonInclude.jsp"%><Viewcontainer
	id="Panel_Creditcard" pagetype="New" styleclass="clsFMBViewcontainer">
<Panel id="master_panel" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header_panel" styleclass="clsFMBModuleHeaderPanel">
<Panel id="module_panel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
		key="Panel.Button.Cc" /></Label></Panel>
<Panel id="help_panel" styleclass="clsFMBHelpPanel">
<mba:Help /></Panel></Panel>
<c:set var="applycc_flag"  value="${requestScope['UI_CACHE_MANAGER'].cache['APCC_FLAG']}" />
<c:set var="apply_cc"  value="${requestScope['UI_CACHE_MANAGER'].cache['APPLY_CC']}" />
<c:set var="LCR_FLAG"  value="${requestScope['UI_CACHE_MANAGER'].cache['LCR_FLAG']}" />
<c:set var="LOST_CC"  value="${requestScope['UI_CACHE_MANAGER'].cache['LOST_CC']}" />
<c:set var="linkcc_flag"  value="${requestScope['UI_CACHE_MANAGER'].cache['LCC_FLAG']}" />
<c:set var="link_cc"  value="${requestScope['UI_CACHE_MANAGER'].cache['LINK_CC']}" />
<c:set var="delinkcc_flag"  value="${requestScope['UI_CACHE_MANAGER'].cache['DLC_FLAG']}" />
<c:set var="delink_cc"  value="${requestScope['UI_CACHE_MANAGER'].cache['DELINK_CC']}" />
<c:set var="ChangeLimtCC_flag"  value="${requestScope['UI_CACHE_MANAGER'].cache['CCL_FLAG']}" />
<c:set var="Limit_CC"  value="${requestScope['UI_CACHE_MANAGER'].cache['CHANGE_CC']}" />
<Panel id="bodypanel" styleclass="clsFMBBodyPanel">

<Pivot detailsheight="90%" id="PivotId" selectedpivot="0"
	styleclass="abc" summaryheight="12%" type="pivotsegment">

 <c:if test="${applycc_flag=='1'}">
<c:if test="${apply_cc=='Y'}">
<Pivotview id="Seg1" styleclass="abc">
<Summary id="SummaryId1" itemwidth="220px" styleclass="abc">
	<Label id="Seg1" name="Seg1"
		styleclass="clsFMBPivotCreditCardsSummaryLabel"><mba:message
			key="Panel.Label.Applynewcc" /></Label>
</Summary>
<Details id="Seg1_Details" styleclass="abc">
	<Panel id="Seg1_Panel" styleclass="clsFMBMainList"
		widget-id="PUsername_prathamesh_r">
	<Panel id="name_panel" styleclass="clsFMBRowStyle"
		widget-id="FMBDATE_sumalatha_kotturu">
	<Panel id="name_display" styleclass="clsFMBElementStyle1">
	<Label id="name_label" styleclass="clsFMBLabel"><mba:message
			key="Panel.Label.Name" /></Label></Panel>
	<Panel id="name_value" styleclass="clsFMBElementStyle2">
	<Input id="NAME" name="NAME" styleclass="clsFMBTextbox" type="text"></Input></Panel></Panel>
	<Panel id="mailingaddr_panel" styleclass="clsFMBRowStyle"
		widget-id="FMBAMOUNT_sumalatha_kotturu">
	<Panel id="mailaddr_display" styleclass="clsFMBElementStyle1">
	<Label id="mailaddr_panel" styleclass="clsFMBLabel"><mba:message
			key="Panel.Label.Mailingaddress" /></Label></Panel>
	<Panel id="mailingadrr_val" styleclass="clsFMBElementStyle2">
	<Input id="MADDR" name="MADDR" styleclass="clsFMBTextArea"
		type="textarea" value=""></Input></Panel></Panel>
	<Panel id="date_panel" styleclass="clsFMBRowStyle"
		widget-id="FMBACCOUNTNO_sumalatha_kotturu">
	<Panel id="date_display" styleclass="clsFMBElementStyle1">
	<Label id="dob_label" styleclass="clsFMBLabel"><mba:message
			key="Panel.Label.dob" /></Label></Panel>
	<Panel id="date_value" styleclass="clsFMBElementStyle2">
	<Date format="${MBPanel_DateFormat}" id="DOB" name="DOB"
		styleclass="clsFMBDatePicker">${fn:parseCurrentDateWithFormat(cm,
	MBPanel_DateFormat)}</Date></Panel></Panel>
	<Panel id="income_panel" styleclass="clsFMBRowStyle"
		widget-id="FMBSELECTCURRENCYDROPDOWN_sumalatha_kotturu">
	<Panel id="income_display" styleclass="clsFMBElementStyle1">
	<Label id="income_label" styleclass="clsFMBLabel"><mba:message
			key="Panel.Label.Incomepermonth" /></Label></Panel>
	<Panel id="income_val" styleclass="clsFMBElementStyle2">
	<Select id="INCOME" name="INCOME"
		styleclass="clsFMBSelectCurrFreqDropDown" viewmode="picker"><mba:forEach
			items="${ValueObject5}" var="variable" varStatus="position">
			<Option
				value="<mba:out value="${variable.description}"  />|<mba:out value="${variable.code}"  />">
				<mba:out value="${variable.description}" />
			</Option>
		</mba:forEach></Select></Panel></Panel>
	<Panel id="occupation_panel" styleclass="clsFMBRowStyle"
		widget-id="FMBUSERNAME_prathamesh_r">
	<Panel id="occup_display" styleclass="clsFMBElementStyle1">
	<Label id="occup_label" styleclass="clsFMBLabel"><mba:message
			key="Panel.Label.Occupation" /></Label></Panel>
	<Panel id="occup_value" styleclass="clsFMBElementStyle2">
	<Select id="OCCUPATION" name="OCCUPATION"
		styleclass="clsFMBSelectCurrFreqDropDown" viewmode="picker"><mba:forEach
			items="${ValueObject6}" var="variable" varStatus="position">
			<Option
				value="<mba:out value="${variable.description}"  />|<mba:out value="${variable.code}"  />">
				<mba:out value="${variable.description}" />
			</Option>
		</mba:forEach></Select></Panel></Panel>
	<Panel id="cardtype_panel" styleclass="clsFMBRowStyle"
		widget-id="PPassword_prathamesh_r">
	<Panel id="cardtype_display" styleclass="clsFMBElementStyle1">
	<Label id="cardtype_label" styleclass="clsFMBLabel"><mba:message
			key="Panel.Label.Typeofcard" /></Label></Panel>
	<Panel id="cardtype_value" styleclass="clsFMBElementStyle2">
	<Select id="CARDTYPE" name="CARDTYPE"
		styleclass="clsFMBFromAcctDropDown" viewmode="picker"><mba:forEach
			items="${ValueObject7}" var="variable" varStatus="position">
			<Option
				value="<mba:out value="${variable.description}"  />|<mba:out value="${variable.code}"  />">
				<mba:out value="${variable.description}" />
			</Option>
		</mba:forEach></Select></Panel></Panel>
	<Panel id="button_panel" styleclass="clsFMBFormTwoButton"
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
</c:if>
</c:if>
<c:if test="${LCR_FLAG=='1'}">
<c:if test="${LOST_CC=='Y'}">
<Pivotview id="Seg2" styleclass="abc">
<Summary id="SummaryId2" itemwidth="220px" styleclass="abc">
	<Label id="Seg2" name="Seg2"
		styleclass="clsFMBPivotCreditCardsSummaryLabel"><mba:message
			key="Panel.Label.reportlostcc" /></Label>
</Summary>
<Details id="Seg2_Details" styleclass="abc">
	<Panel id="Seg2_Panel" styleclass="clsFMBMainList"
		widget-id="PUsername_prathamesh_r">
	<Panel id="card_panel" styleclass="clsFMBRowStyle"
		widget-id="FMBACCOUNTNO_sumalatha_kotturu">
	<Panel id="card_" styleclass="clsFMBElementStyle1">
	<Label id="card_label" styleclass="clsFMBLabel"><mba:message
			key="Panel.Label.Cardno" /></Label></Panel>
	<Panel id="card_val" styleclass="clsFMBElementStyle2">
	<Select id="CARDNO" name="CARDNO" styleclass="clsFMBFromAcctDropDown"
		viewmode="picker"><mba:forEach items="${CREDIT_CARD_VO}"
			var="variable" varStatus="position">
			<Option value="<mba:out value="${position.index}"  />">
				<mba:out value="${variable.accId}" />
			</Option>
		</mba:forEach></Select></Panel></Panel>
	<Panel id="remarks_panel" styleclass="clsFMBRowStyle"
		widget-id="PPassword_prathamesh_r">
	<Panel id="remark_display" styleclass="clsFMBElementStyle1">
	<Label id="remark_label" styleclass="clsFMBLabel"><mba:message
			key="Panel.Label.Remarks" /></Label></Panel>
	<Panel id="remark_val" styleclass="clsFMBElementStyle2">
	<Input id="REMARKS" name="REMARKS" styleclass="clsFMBTextbox"
		type="text"></Input></Panel></Panel>
	<Panel id="panel_button" styleclass="clsFMBFormTwoButton"
		widget-id="FMBFormTwoButton_sivanagaraju_k">
	<Button anchor="Panel_ServiceRqs" id="Cancel_rq" name="Cancel"
		styleclass="clsFMBButtonCancel" type="button">
		<mba:message key="Panel.Button.Cancel" />
	</Button>
	<Button id="ContinueRq" name="ContinueRq"
		styleclass="clsFMBContinueButton" type="submit">
		<mba:message key="Panel.Button.Continue" />
	</Button>
	</Panel></Panel>
</Details></Pivotview>
</c:if>
</c:if>
<c:if test="${linkcc_flag=='1'}">
<c:if test="${link_cc=='Y'}">
<Pivotview id="Seg3" styleclass="abc">
<Summary id="SummaryId3" itemwidth="220px" styleclass="abc">
	<Label id="Seg3" name="Seg3"
		styleclass="clsFMBPivotCreditCardsSummaryLabel"><mba:message
			key="Panel.Label.linkcc" /></Label>
</Summary>
<Details id="Seg3_Details" styleclass="abc">
	<Panel id="Seg3_Panel" styleclass="clsFMBMainList"
		widget-id="PUsername_prathamesh_r">
	<Panel id="cardno_panel" styleclass="clsFMBRowStyle"
		widget-id="FMBAMOUNT_sumalatha_kotturu">
	<Panel id="cardno_display" styleclass="clsFMBElementStyle1">
	<Label id="cardno_label" styleclass="clsFMBLabel"><mba:message
			key="Panel.Label.Cardno" /></Label></Panel>
	<Panel id="cardno_val" styleclass="clsFMBElementStyle2">
	<Input id="CARDNO_1" name="CARDNO" styleclass="clsFMBAmountTextbox"
		type="number"></Input></Panel></Panel>
	<Panel id="mail_addr_panel" styleclass="clsFMBRowStyle"
		widget-id="FMBACCOUNTNO_sumalatha_kotturu">
	<Panel id="mail_addr_display" styleclass="clsFMBElementStyle1">
	<Label id="mail_addr_label" styleclass="clsFMBLabel"><mba:message
			key="Panel.Label.Mailingaddress" /></Label></Panel>
	<Panel id="mail_addr_val" styleclass="clsFMBElementStyle2">
	<Input id="MADDR_1" name="MADDR" styleclass="clsFMBTextArea"
		type="textarea" value=""></Input></Panel></Panel>
	<Panel id="button_panel2" styleclass="clsFMBFormTwoButton"
		widget-id="FMBFormTwoButton_sivanagaraju_k">
	<Button anchor="Panel_ServiceRqs" id="Cancel_2" name="Cancel"
		styleclass="clsFMBButtonCancel" type="button">
		<mba:message key="Panel.Button.Cancel" />
	</Button>
	<Button id="Confirm_1" name="Confirm_1"
		styleclass="clsFMBContinueButton" type="submit">
		<mba:message key="Panel.Button.Continue" />
	</Button>
	</Panel></Panel>
</Details></Pivotview>
</c:if>
</c:if>
 <c:if test="${delinkcc_flag=='1'}">
<c:if test="${delink_cc=='Y'}">
<Pivotview id="Seg4" styleclass="abc">
<Summary id="SummaryId4" itemwidth="220px" styleclass="abc">
	<Label id="Seg4" name="Seg4"
		styleclass="clsFMBPivotCreditCardsSummaryLabel"><mba:message
			key="Panel.Label.delinkcc" /></Label>
</Summary>
<Details id="Seg4_Details" styleclass="abc">
	<Panel id="Seg4_Panel" styleclass="clsFMBMainList"
		widget-id="PUsername_prathamesh_r">
	<Panel id="card_no_panel" styleclass="clsFMBRowStyle"
		widget-id="FMBACCOUNTNO_sumalatha_kotturu">
	<Panel id="card_display_panel" styleclass="clsFMBElementStyle1">
	<Label id="card_displaylabel" styleclass="clsFMBLabel"><mba:message
			key="Panel.Label.Cardno" /></Label></Panel>
	<Panel id="card_no_val_panel" styleclass="clsFMBElementStyle2">
	<Select id="CARDNO_2" name="CARDNO" styleclass="clsFMBFromAcctDropDown"
		viewmode="picker"><mba:forEach items="${ValueObject4}"
			var="variable" varStatus="position">
			<Option
				value="<mba:out value="${variable.accId}"  />|<mba:out value="${variable.accountIndex}"  />">
				<mba:out value="${variable.accId}" />
			</Option>
		</mba:forEach></Select></Panel></Panel>
	<Panel id="remark_panel" styleclass="clsFMBRowStyle"
		widget-id="FMBAMOUNT_sumalatha_kotturu">
	<Panel id="remarks_display_panel" styleclass="clsFMBElementStyle1">
	<Label id="remarks_label" styleclass="clsFMBLabel"><mba:message
			key="Panel.Label.Remarks" /></Label></Panel>
	<Panel id="remarks_val_panel" styleclass="clsFMBElementStyle2">
	<Input id="REMARKS_1" name="REMARKS" styleclass="clsFMBTextbox"
		type="text"></Input></Panel></Panel>
	<Panel id="button_panel_2" styleclass="clsFMBFormTwoButton"
		widget-id="FMBFormTwoButton_sivanagaraju_k">
	<Button anchor="Panel_ServiceRqs" id="Cancel_3" name="Cancel"
		styleclass="clsFMBButtonCancel" type="button">
		<mba:message key="Panel.Button.Cancel" />
	</Button>
	<Button id="Confirm_2" name="Confirm_2"
		styleclass="clsFMBContinueButton" type="submit">
		<mba:message key="Panel.Button.Continue" />
	</Button>
	</Panel></Panel>
</Details></Pivotview>
</c:if>
</c:if>
<c:if test="${ChangeLimtCC_flag=='1'}">
<c:if test="${Limit_CC=='Y'}">
<Pivotview id="Seg5" styleclass="abc">
<Summary id="SummaryId5" itemwidth="220px" styleclass="abc">
	<Label id="Seg5" name="Seg5"
		styleclass="clsFMBPivotCreditCardsSummaryLabel"><mba:message
			key="Panel.Label.changeccl" /></Label>
</Summary>
<Details id="Seg5_Details" styleclass="abc">
	<Panel id="Seg5_Panel" styleclass="clsFMBMainList"
		widget-id="PUsername_prathamesh_r">
	<Panel id="chcard_panel" styleclass="clsFMBRowStyle"
		widget-id="FMBACCOUNTNO_sumalatha_kotturu">
	<Panel id="chcard_display_panel" styleclass="clsFMBElementStyle1">
	<Label id="chcard_label" styleclass="clsFMBLabel"><mba:message
			key="Panel.Label.Cardno" /></Label></Panel>
	<Panel id="chcard_val" styleclass="clsFMBElementStyle2">
	<Select id="CARDNO_3" name="CARDNO" styleclass="clsFMBFromAcctDropDown"
		viewmode="picker"><mba:forEach items="${ValueObject4}"
			var="variable" varStatus="position">
			<Option
				value="<mba:out value="${variable.accId}"  />|<mba:out value="${variable.accountIndex}"  />">
				<mba:out value="${variable.accId}" />
			</Option>
		</mba:forEach></Select></Panel></Panel>
	<Panel id="newlimitval_panel" styleclass="clsFMBRowStyle"
		widget-id="FMBAMOUNT_sumalatha_kotturu">
	<Panel id="newlimit_display" styleclass="clsFMBElementStyle1">
	<Label id="new_limit_label" styleclass="clsFMBLabel"><mba:message
			key="Panel.Label.NewLimit" /></Label></Panel>
	<Panel id="newlimit_panel" styleclass="clsFMBElementStyle2">
	<Input id="NEWLIMIT" name="NEWLIMIT" styleclass="clsFMBAmountTextbox"
		type="number"></Input></Panel></Panel>
	<Panel id="remarksother_panel" styleclass="clsFMBRowStyle"
		widget-id="FMBDATE_sumalatha_kotturu">
	<Panel id="remarksother_display" styleclass="clsFMBElementStyle1">
	<Label id="remarksother_label" styleclass="clsFMBLabel"><mba:message
			key="Panel.Label.Remarks" /></Label></Panel>
	<Panel id="remarksother_val" styleclass="clsFMBElementStyle2">
	<Input id="REMARKS_2" name="REMARKS" styleclass="clsFMBTextArea"
		type="textarea" value=""></Input></Panel></Panel>
	<Panel id="button_panel_3" styleclass="clsFMBFormTwoButton"
		widget-id="FMBFormTwoButton_sivanagaraju_k">
	<Button anchor="Panel_ServiceRqs" id="Cancel3" name="Cancel"
		styleclass="clsFMBButtonCancel" type="button">
		<mba:message key="Panel.Button.Cancel" />
	</Button>
	<Button id="Confirm_3" name="Confirm_3" styleclass="clsFMBContinueButton"
		type="submit">
		<mba:message key="Panel.Button.Continue" />
	</Button>
	</Panel></Panel>
</Details></Pivotview>
</c:if>
</c:if>
</Pivot></Panel></Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam /></Viewcontainer>