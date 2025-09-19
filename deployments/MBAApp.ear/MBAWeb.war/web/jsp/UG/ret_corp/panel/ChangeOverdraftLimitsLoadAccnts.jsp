<%@ include file="CommonInclude.jsp"%><Viewcontainer
	bgimagesrc="marker_default.png" id="ChangeOverdraftLimitsLoadAccnts"
	pagetype="new" styleclass="clsFMBViewcontainer">
<Panel id="pnl_master" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header" styleclass="clsFMBModuleHeaderPanel">
<Panel id="pnl_modulelabel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
		key="Panel.Label.OverDraftLimits" /></Label></Panel>
<Panel id="pnl_fav" styleclass="clsFMBFavPanel">
<mba:favorite /></Panel>
<Panel id="pnl_help" styleclass="clsFMBHelpPanel">
<mba:Help /></Panel></Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">
<Panel id="Panel_accounts" styleclass="clsFMBRowStyle">
<Panel id="accounts1" styleclass="clsFMBElementStyle1">
<Label id="accountNumberLabel" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.AccountNo" /></Label></Panel>
<Panel id="account_input" styleclass="clsFMBElementStyle2">
<Select entity="ACCOUNTID" id="odaccount_input" name="odaccount_input"
	styleclass="clsFMBFromAcctDropDown" viewmode="picker">
	<mba:set var="index" value="0"></mba:set>
	<mba:forEach
		items="${OVERDRAFTACCTLIST}" var="variable" varStatus="position">
		<Option value="<mba:out value="${position.index}"  />">
		<mba:out value="${variable.accountNumber}" entity="ACCOUNTID" /></Option>
	</mba:forEach>
</Select></Panel></Panel>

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