<%@ include file="CommonInclude.jsp"%><Viewcontainer
	bgimagesrc="marker_default.png" id="ChangeOverdraftLimitsLoadLimits" pagetype="new"
	styleclass="clsFMBViewcontainer">
<Panel id="pnl_master" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header" styleclass="clsFMBModuleHeaderPanel">
<Panel id="pnl_modulelabel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
	key="Panel.Label.OverDraftLimits" /></Label>
</Panel>
<Panel id="pnl_fav" styleclass="clsFMBFavPanel">
<mba:favorite />
</Panel>
<Panel id="pnl_help" styleclass="clsFMBHelpPanel">
<mba:Help />
</Panel>
</Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">
<Panel id="Panel_accounts" styleclass="clsFMBRowStyle">
<Panel id="accounts1" styleclass="clsFMBElementStyle1">
<Label id="accountNumberLabel" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.AccountNo" /></Label>
</Panel>
<Panel id="account_input" styleclass="clsFMBElementStyle2">
<Label entity="ACCOUNTID" id="odaccount_val"
	styleclass="clsFMBLabelMedium"><mba:out
	name="USERCHOSENACCOUNT" object="cache" entity="ACCOUNTID"/></Label>
</Panel>
</Panel>

<Panel id="Panel_productoverdraft" styleclass="clsFMBRowStyle">
<Panel id="product_overdraft_panellbl" styleclass="clsFMBElementStyle1">
<Label id="product_overdraft_label" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.ProductOverdraft" /></Label>
</Panel>
<Panel id="product_overdraft" styleclass="clsFMBElementStyle2">
<Label entity="product_overdraft_val" id="product_overdraft_val"
	styleclass="clsFMBLabelMedium"><mba:out value="${cfn:split(PRODUCTOVERDRAFT,'|')[1]}"/></Label>
</Panel>
</Panel>

<Panel id="Panel_formaloverdraft" styleclass="clsFMBRowStyle">
<Panel id="formal_overdraft_panellbl" styleclass="clsFMBElementStyle1">
<Label id="formal_overdraft_label" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.FormalOverdraft" /></Label>
</Panel>
<Panel id="formal_overdraft" styleclass="clsFMBElementStyle2">
<Label entity="formal_overdraft_val" id="formal_overdraft_val"
	styleclass="clsFMBLabelMedium"><mba:out value="${cfn:split(FORMALOVERDRAFT,'|')[1]}" /></Label>
</Panel>
</Panel>

<Panel id="new_limit_panel" styleclass="clsFMBRowStyle"
	widget-id="FMBACCOUNTNO_sumalatha_kotturu">
<Panel id="newlimit_panel" styleclass="clsFMBElementStyle1">
<Label id="newlimit_panellbl" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.OverdraftlimitRequested" /></Label>
</Panel>
<Panel id="new_limit_input_panel" styleclass="clsFMBElementStyle2">

<Input id="new_limit_input" name="new_limit_input" styleclass="clsFMBTextbox"
	type="text"></Input>
</Panel>
</Panel>

<Panel id="Remarks_panel" styleclass="clsFMBRowStyle"
	widget-id="FMBFormTwoButton_sivanagaraju_k">
<Panel id="Reason_display" styleclass="clsFMBElementStyle1">
<Label id="Remarks_text" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.Remarks" /></Label>
</Panel>
<Panel id="Remarks_input_panel" styleclass="clsFMBElementStyle2">
<Input id="reason_for_change" name="reason_for_change" styleclass="clsFMBAmountTextbox"
	type="text"></Input>
</Panel>
</Panel>
<Panel id="button_seg3_panel" styleclass="clsFMBFormTwoButton"
	widget-id="FMBFormTwoButton_sivanagaraju_k">
<Button id="Cancel" name="Cancel" styleclass="clsFMBButtonCancel"
	type="button"><mba:message key="Panel.Button.Cancel" /></Button>
<Button id="Continue" name="Continue"
	styleclass="clsFMBContinueButton" type="submit"><mba:message
	key="Panel.Button.Continue" /></Button>
</Panel>
</Panel>
</Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" />
</SessKey>
<mba:mbparam />
</Viewcontainer>