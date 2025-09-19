<%@ include file="CommonInclude.jsp"%><Viewcontainer
	id="ContextHelp" pagetype="New"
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