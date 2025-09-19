<%@ include file="CommonInclude.jsp"%><Viewcontainer
	id="DisplayRuleList" pagetype="New" styleclass="clsFMBViewcontainer">
<Panel id="pnl_master" styleclass="clsFMBmasterpanelstyle">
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

		
<!--<Panel id="role_panel" list="ROLE_LIST" styleclass="clsFMBMainList">
<mba:forEach items="${WFRULE}" var="rule" varStatus="position">

<Button
	anchor="DisplayRoleDetails&amp;WFRULEINDEX=<mba:out value="${position.index}"/>&amp;LOOK_UP_COUNT=<mba:out value="${rule.noOfApprovers}"/>&amp;ROLE_DETAILS="
	id="RULEAUTHORITY" name="RULEAUTHORITY" styleclass="clsFMBMenuButton" type="button">
	<mba:out value="${rule.ruleAuthority}"/>
</Button>
	</mba:forEach>
</Panel>-->

<Panel id="role_panel" list="ROLE_LIST" styleclass="clsFMBMainList">
<mba:forEach items="${WFRULE}" var="rule" varStatus="position">
<Panel id="ruleRowPanel" styleclass="clsFMBList">
<Label id="ruleRow" styleclass="clsFMBLabelMedium" textalignment="left" fontcolor="#000000">
           <mba:out value="${rule.ruleAuthority}"/></Label>
<Events>
      <Event type="click" pageid="DisplayRoleDetails&amp;WFRULEINDEX=<mba:out value="${position.index}"/>&amp;LOOK_UP_COUNT=<mba:out value="${rule.noOfApprovers}"/>&amp;ROLE_DETAILS=" action="anchor"></Event>
</Events>

</Panel>
	</mba:forEach>
</Panel>


</Panel></Panel>
<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam /></Viewcontainer>