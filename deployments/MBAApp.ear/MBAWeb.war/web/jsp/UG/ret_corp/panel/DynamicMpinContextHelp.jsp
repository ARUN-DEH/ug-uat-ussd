<%@ include file="CommonInclude.jsp"%><Viewcontainer
	id="DynamicMpinContextHelp" pagetype="New"
	styleclass="clsFMBViewcontainer">
<Panel id="master_panel" styleclass="clsFMBmasterpanelstyle">
<Panel id="main_header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_HeaderNonLoggedIn.jsp"%></Panel>
<Panel id="header_panel" styleclass="clsFMBModuleHeaderPanel">
<Panel id="module_panel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message key="Contextsenstivehelp.help"/></Label>
</Panel>
</Panel>
<Panel id="bodypanel" styleclass="clsFMBBodyPanel">
	

		<mba:forEach items="${help.questionList}" var="helpList" >
		<Panel id="HelpContentPanel"  styleclass="clsFMBRowStyle" >
		<Panel id="help_name_pnl" styleclass="clsFMBElementStyle1">
			<Label id="helpListname"  styleclass="clsFMBLabel">${helpList.name}</Label>
		</Panel>
		<Panel id="help_value_pnl" styleclass="clsFMBElementStyle2">
			<Label id="helpListvalue"  styleclass="clsFMBLabel">${helpList.value}</Label>
		</Panel>
		</Panel>
		</mba:forEach>

	
	<Panel id="msgPanel"  styleclass="clsFMBElementStyle1" >
		<Label id="successMsg"  styleclass="clsFMBLabelMedium"   ><mba:message key="Contextsenstivehelp.mpinHeader"/></Label>
	</Panel>
	
			
		<mba:forEach items="${dynamichelp.paramList}" var="paramList1" >
		<Panel id="dynamichelpContentPanel"  styleclass="clsFMBRowStyle" >
		<Panel id="help_name_pnl" styleclass="clsFMBElementStyle1">
			<Label id="helpListname"  styleclass="clsFMBLabel"  >${paramList1.value}</Label>
		</Panel>
		<Panel id="help_value_pnl" styleclass="clsFMBElementStyle2">
				<mba:choose>
					<mba:when test="${paramList1.name eq 'L'}">
						<Label id="helpListvalue1"  styleclass="clsFMBLabel"   ><mba:message key="Contextsenstivehelp.Lower"/></Label>
					</mba:when>
					<mba:when test="${paramList1.name eq 'U'}">
						<Label id="helpListvalue1"  styleclass="clsFMBLabel"   ><mba:message key="Contextsenstivehelp.Upper"/></Label>
					</mba:when>
					<mba:when test="${paramList1.name eq 'Y'}">
						<Label id="helpListvalue1"  styleclass="clsFMBLabel"   ><mba:message key="Contextsenstivehelp.yes"/></Label>
					</mba:when>
					<mba:when test="${paramList1.name eq 'N'}">
						<Label id="helpListvalue1" styleclass="clsFMBLabel"   ><mba:message key="Contextsenstivehelp.No"/></Label>
					</mba:when>
					<mba:otherwise>
					      <Label id="helpListvalue1"  styleclass="clsFMBLabel"   >${paramList1.name}</Label>
					</mba:otherwise>
				</mba:choose>
		</Panel>
				</Panel>
			</mba:forEach>

	<Panel id="btn_pnl" styleclass="clsFMBSingleButtonPanel">
  <Button id="button_panel" styleclass="clsFMBSingleButton" type="button"><mba:message key="Panel.Label.close" />
	 <Events>
      <Event action="onbackkeypressed" type="click"></Event>
    </Events>
  </Button>
</Panel>
	
</Panel>

</Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam />
</Viewcontainer>