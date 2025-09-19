<%@ include file="CommonInclude.jsp"%><Viewcontainer
	bgimagesrc="marker_default.png" id="ChangeOverdraftLimitsPreviewConf"
	pagetype="new" styleclass="clsFMBViewcontainer">
<Panel id="pnl_master" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header" styleclass="clsFMBModuleHeaderPanel">
<Panel id="pnl_modulelabel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
	key="Panel.Label.OverDraftLimits" /></Label>
</Panel>
<Panel id="pnl_help" styleclass="clsFMBHelpPanel">
<mba:Help />
</Panel>
</Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">
<Panel id="pnl_previewConf" styleclass="clsFMBRowStyle">
<Label id="module_label_preview" styleclass="clsFMBLabelMedium"></Label>
</Panel>

<Panel id="Panel_accounts" styleclass="clsFMBRowStyle">
<Panel id="accounts1" styleclass="clsFMBElementStyle1">
<Label id="accountNumberLabel" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.AccountNo" /></Label>
</Panel>
<Panel id="account_input" styleclass="clsFMBElementStyle2">
<Label id="accountNumberValue" styleclass="clsFMBLabelMedium"><mba:out
	name="USERCHOSENACCOUNT" object="cache" entity="ACCOUNTID"/></Label>
</Panel>
</Panel>

<Panel id="Panel_formaloverdraft" styleclass="clsFMBRowStyle">
<Panel id="formal_overdraft_panellbl" styleclass="clsFMBElementStyle1">
<Label id="formal_overdraft_label" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.FormalOverdraft" /></Label>
</Panel>
<Panel id="formal_overdraft" styleclass="clsFMBElementStyle2">
<Label id="formal_overdraft_val" styleclass="clsFMBLabelMedium"><mba:out value="${cfn:split(FORMALOVERDRAFT,'|')[1]}"/></Label>
</Panel>
</Panel>

<Panel id="product_overdraft" styleclass="clsFMBRowStyle">
<Panel id="product_overdraft_panellbl" styleclass="clsFMBElementStyle1">
<Label id="product_overdraft_label" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.FormalOverdraft" /></Label>
</Panel>
<Panel id="product_overdraft" styleclass="clsFMBElementStyle2">
<Label id="product_overdraft_val" styleclass="clsFMBLabelMedium"><mba:out value="${cfn:split(PRODUCTOVERDRAFT,'|')[1]}"/></Label>
</Panel>
</Panel>

<Panel id="new_limit_panel" styleclass="clsFMBRowStyle">
<Panel id="new_limit_panellbl" styleclass="clsFMBElementStyle1">
<Label id="new_limit_label" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.OverdraftlimitRequested" /></Label>
</Panel>
<Panel id="new_limit" styleclass="clsFMBElementStyle2">
<Label id="new_limit_val" styleclass="clsFMBLabelMedium"><mba:out
	name="new_limit_input" object="cache" /></Label>
</Panel>
</Panel>


<Panel id="pnl_remarks" styleclass="clsFMBRowStyle">
<Panel id="pnl_message" styleclass="clsFMBElementStyle1">
<Label id="lbl_Message" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.Remarks" /></Label>
</Panel>
<Panel id="pnl_remvalue" styleclass="clsFMBElementStyle2">
<Label id="remarks_input" styleclass="clsFMBLabelMedium"><mba:out
	name="reason_for_change" object="cache" /></Label>
</Panel>
</Panel>
<Panel id="module_auth_panel" styleclass="clsFMBAuthPanel"
	widget-id="FMBPASSWD_prathamesh_r">
<mba:authorization />
</Panel>
<Panel id="panel_cancel" styleclass="clsFMBFormTwoButton">
<Button anchor="Panel_ServiceRqs" id="cancel_button" name="Button"
	styleclass="clsFMBButtonCancel" type="button"><mba:message
	key="Panel.Button.Cancel" /></Button>
<Button id="SubmitToHost" name="SubmitToHost"
	styleclass="clsFMBContinueButton" type="submit"><mba:message
	key="Panel.Label.SubmittoHost" /></Button>
</Panel>
</Panel>
</Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" />
</SessKey>
<mba:mbparam />
</Viewcontainer>