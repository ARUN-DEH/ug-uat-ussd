<%@ include file="CommonInclude.jsp"%><Viewcontainer
	id="DisplayRulelistStopTxn" pagetype="New" styleclass="clsFMBViewContainer">
<Panel id="pnl_master" styleclass="clsFMBMasterPanelStyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header_panel" styleclass="clsFMBModuleHeaderPanel">
<Panel id="module_panel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:out
		name="HEADER" object="cache" /></Label></Panel></Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">
<Panel id="display_panel" styleclass="clsFMBVerticalPanel"
	widget-id="PUsername_prathamesh_r">
<Label id="ChkBoxCol" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.ApprovalRule" /></Label></Panel>

		

<mba:forEach items="${WFRULE}" var="rule" varStatus="position">
<Panel id="ruleRowPanel" styleclass="clsFMBVerticalPanel_buttons">
<Label id="ruleRow" styleclass="clsFMBLabelMedium" >
           <mba:out value="${rule.ruleAuthority}"/></Label>
<Events>
      <Event type="click" pageid="DisplayRoleDetailsStopTxn&amp;WFRULEINDEX=<mba:out value="${position.index}"/>&amp;LOOK_UP_COUNT=<mba:out value="${rule.noOfApprovers}"/>&amp;ROLE_DETAILS=" action="anchor"></Event>
</Events>

</Panel>
	</mba:forEach>



</Panel></Panel>
<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam /></Viewcontainer>