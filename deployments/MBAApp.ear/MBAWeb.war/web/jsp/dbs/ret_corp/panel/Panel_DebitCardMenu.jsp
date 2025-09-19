<%@ include file="CommonInclude.jsp"%><Viewcontainer
	id="Panel_DebitCardMenu" pagetype="New" styleclass="clsFMBViewcontainer">
<Panel id="master_panel" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header_panel" styleclass="clsFMBModuleHeaderPanel">
<Panel id="module_panel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
		key="Panel.Label.DebitCard" /></Label></Panel>
<Panel id="help_panel" styleclass="clsFMBHelpPanel">
<mba:Help /></Panel></Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">
<Panel id="Account_panel" styleclass="clsFMBVerticalPanel_buttons"
	widget-id="PUsername_prathamesh_r">
<Button anchor="Panel_ApplyDebitCardAccounts" id="acc_button"
	styleclass="clsFMBListButtons" type="button">
	<mba:message key="Panel.applydebitcard" />
</Button>
</Panel>
<Panel id="deposit_panel" styleclass="clsFMBVerticalPanel_buttons"
	widget-id="PUsername_prathamesh_r">
<Button anchor="Panel_ActivateDebitCardLoadAccnts" id="dep_button"
	styleclass="clsFMBListButtons" type="button">
	<mba:message key="Panel.Label.ActivateDebitCard" />
</Button>
</Panel>


<Panel id="deposit_panel" styleclass="clsFMBVerticalPanel_buttons"
	widget-id="PUsername_prathamesh_r">
<Button anchor="Panel_BlockDebitCardAccounts" id="dep_button"
	styleclass="clsFMBListButtons" type="button">
	<mba:message key="Panel.Label.BlockDebitCard" />
</Button>
</Panel>


<Panel id="deposit_panel" styleclass="clsFMBVerticalPanel_buttons"
	widget-id="PUsername_prathamesh_r">
<Button anchor="Panel_CancelDebitCardLoadAccts" id="dep_button"
	styleclass="clsFMBListButtons" type="button">
	<mba:message key="Panel.Label.CancelCard" />
</Button>
</Panel>


<Panel id="deposit_panel" styleclass="clsFMBVerticalPanel_buttons"
	widget-id="PUsername_prathamesh_r">
<Button anchor="Panel_ChangeDebitCardPinLoadAccnts" id="dep_button"
	styleclass="clsFMBListButtons" type="button">
	<mba:message key="Panel.Label.Changepin" />
</Button>
</Panel>


<Panel id="deposit_panel" styleclass="clsFMBVerticalPanel_buttons"
	widget-id="PUsername_prathamesh_r">
<Button anchor="Panel_ChangeDCLimitsLoadAccnts" id="dep_button"
	styleclass="clsFMBListButtons" type="button">
	<mba:message key="Panel.Label.changeLimits" />
</Button>
</Panel>

<Panel id="deposit_panel" styleclass="clsFMBVerticalPanel_buttons"
	widget-id="PUsername_prathamesh_r">
<Button anchor="Panel_RequestATMPinAccounts" id="dep_button"
	styleclass="clsFMBListButtons" type="button"><mba:message
	key="Panel.Button.Dcp" /></Button>
</Panel>

</Panel></Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam /></Viewcontainer>