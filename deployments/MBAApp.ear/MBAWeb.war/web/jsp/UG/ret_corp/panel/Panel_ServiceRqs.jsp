<%@ include file="CommonInclude.jsp"%><Viewcontainer
	id="Panel_ServiceRqs" pagetype="New" styleclass="clsFMBViewcontainer">
<Panel id="master_panel" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header_panel" styleclass="clsFMBModuleHeaderPanel">
<Panel id="module_panel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
	key="Panel.Label.ServiceRequests" /></Label>
</Panel>
<Panel id="help_panel" styleclass="clsFMBHelpPanel">
<mba:Help />
</Panel>
</Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">
<Panel id="Account_panel" styleclass="clsFMBVerticalPanel_buttons"
	widget-id="PUsername_prathamesh_r">
	
<c:set var="OAO_FLAG"  value="${OAO_FLAG}" />
<c:set var="OA_OPEN"  value="${OA_OPEN}" />
<c:set var="ODRFlag"  value="${ODR_FLAG}" />
<c:set var="DEMAND_DRAFT"  value="${DEMAND_DRAFT}"/>
	
<Button  <mba:if test="${(OAO_FLAG == '1' and OA_OPEN eq 'Y') or (ODRFlag == '1' and DEMAND_DRAFT eq 'Y')}">anchor="Panel_Operative"</mba:if>  
	id="acc_button"	styleclass="clsFMBListButtons" type="button"><mba:message
	key="Panel.Button.Oa" /></Button>
</Panel>

<Panel id="deposit_panel" styleclass="clsFMBVerticalPanel_buttons"
	widget-id="PUsername_prathamesh_r">

<c:set var="FDRFlag"  value="${FDR_FLAG}" />
<c:set var="FDBFlag"  value="${FDB_FLAG}" />
<c:set var="FDRenewal"  value="${FD_RENEWAL}" />
<c:set var="FDBreak"  value="${FD_BREAK}" />
<c:set var="FDOFlag"  value="${FDO_FLAG}" />
<c:set var="FDOpen"  value="${FD_OPEN}" />	
	
<Button 
 <mba:if test="${(FDOFlag == '1' and FDOpen eq 'Y') or (FDRFlag == '1' and FDRenewal eq 'Y') and (FDBFlag == '1' and FDBreak eq 'Y')}">anchor="Panel_Deposit"</mba:if>  
 id="dep_button"
	styleclass="clsFMBListButtons" type="button"><mba:message
	key="Panel.Button.Da" /></Button>
</Panel>


<Panel id="loan_accounts_panel" styleclass="clsFMBVerticalPanel_buttons"
	widget-id="PUsername_prathamesh_r">
<c:set var="LAO_FLAG"  value="${LAO_FLAG}" />
<c:set var="LAO_OPEN"  value="${LAO_OPEN}" />
<Button  <mba:if test="${(LAO_FLAG == '1' and LAO_OPEN eq 'Y')}">anchor="Panel_Loan"</mba:if> id="loan_accounts"
	styleclass="clsFMBListButtons" type="button"><mba:message
	key="Panel.Button.La" /></Button>
</Panel>
<Panel id="credit_cards" styleclass="clsFMBVerticalPanel_buttons"
	widget-id="PUsername_prathamesh_r">
	<c:set var="applycc_flag"  value="${APCC_FLAG}" />
<c:set var="apply_cc"  value="${APPLY_CC}" />
<c:set var="LCR_FLAG"  value="${LCR_FLAG}" />
<c:set var="LOST_CC"  value="${LOST_CC}" />
<c:set var="linkcc_flag"  value="${LCC_FLAG}" />
<c:set var="link_cc"  value="${LINK_CC}" />
<c:set var="delinkcc_flag"  value="${DLC_FLAG}" />
<c:set var="delink_cc"  value="${DELINK_CC}" />
<c:set var="ChangeLimtCC_flag"  value="${CCL_FLAG}" />
<c:set var="Limit_CC"  value="${CHANGE_CC}" />

<Button <mba:if test="${(applycc_flag == '1' and apply_cc eq 'Y') or (LCR_FLAG == '1' and LOST_CC eq 'Y') or 
(linkcc_flag == '1' and link_cc eq 'Y') or (delinkcc_flag == '1' and delink_cc eq 'Y') or (ChangeLimtCC_flag == '1' and Limit_CC eq 'Y')}">anchor="Panel_Creditcard"</mba:if>  id="credit_card_button"
	styleclass="clsFMBListButtons" type="button"><mba:message
	key="Panel.Button.Cc" /></Button>
</Panel>

<Panel id="Acc_stat_req_panel" styleclass="clsFMBVerticalPanel_buttons"
	widget-id="PUsername_prathamesh_r">
<Button anchor="Panel_AccountStatement_main" id="acc_stat_req"
	styleclass="clsFMBListButtons" type="button"><mba:message
	key="Panel.Button.Asr" /></Button>
</Panel>
<Panel id="Debit_card_panel" styleclass="clsFMBVerticalPanel_buttons"
	widget-id="PUsername_prathamesh_r">
<Button anchor="Panel_DebitCardMenu" id="debit_card_req"
	styleclass="clsFMBListButtons" type="button"><mba:message
	key="Panel.Label.DebitCard" /></Button>
</Panel>
<Panel id="Change_Overdraft_Settings" styleclass="clsFMBVerticalPanel_buttons"
	widget-id="PUsername_prathamesh_r">
<Button anchor="Panel_FetchOD_Setting" id="Change_overdraft_settings"
	styleclass="clsFMBListButtons" type="button"><mba:message
	key="Panel.Label.OverDraftSetting" /></Button>
</Panel>
<Panel id="Change_Overdraft_Limits" styleclass="clsFMBVerticalPanel_buttons"
	widget-id="PUsername_prathamesh_r">
<Button anchor="ChangeOverdraftLimitsLoadAccnts" id="Change_overdraft_limits"
	styleclass="clsFMBListButtons" type="button"><mba:message
	key="Panel.Label.OverDraftLimits" /></Button>
</Panel>
<Panel id="Statusofreq_panel" styleclass="clsFMBVerticalPanel_buttons"
	widget-id="PUsername_prathamesh_r">
<Button anchor="Panel_Status_Req" id="Statusorreq"
	styleclass="clsFMBListButtons" type="button"><mba:message
	key="Panel.Label.ReqStatus" /></Button>
</Panel>

</Panel>
</Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" />
</SessKey>
<mba:mbparam />
</Viewcontainer>