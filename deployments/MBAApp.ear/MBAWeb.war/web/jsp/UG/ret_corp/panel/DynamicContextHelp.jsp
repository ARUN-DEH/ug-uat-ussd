<%@ include file="CommonInclude.jsp"%><Viewcontainer
	id="DynamicContextHelp" pagetype="New" styleclass="clsFMBViewcontainer">
<Panel id="master_panel" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header_panel" styleclass="clsFMBModuleHeaderPanel">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:out
		value="dynamichelp.pagehead" /></Label></Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">
<Panel id="DisclaimerTextPanel" styleclass="clsFMBVerticalPanel">
<Label id="DisclaimerText" styleclass="clsFMBLabel"><mba:message
		key="Contextsenstivehelp.help" /></Label></Panel>
<Panel id="DisclaimerTextOtherPanel" styleclass="clsFMBVerticalPanel">
<Label id="DisclaimerText2" styleclass="clsFMBLabel"><mba:out
		value="helpList.name" /></Label>
<Label id="DisclaimerText3" styleclass="clsFMBLabel"><mba:out
		value="helpList.value" /></Label></Panel>
<Panel id="successMsg_panel" styleclass="clsFMBVerticalPanel">
<Label id="successMsg" styleclass="clsFMBLabel"><mba:message
		key="Contextsenstivehelp.passwordHeader" /></Label></Panel>
<mba:forEach items="${dynamichelp.paramList}" var="variable"
	varStatus="position">
	<mba:choose>
		<mba:when test="${position.index mod 2 == 0}">
			<c:set var="style" value="clsFMBVerticalPanel" />
		</mba:when>
		<mba:otherwise>
			<c:set var="style" value="clsFMBVerticalPanelAlt" />
		</mba:otherwise>
	</mba:choose>
	<Panel id="helplistvalue_panel" list="helplist" styleclass="${style}">
	<Label id="helpListname" styleclass="clsFMBLabel"><mba:out
			value="${variable.value}" /></Label>
	<mba:hook
		key="LABEL|#document.DynamicContextHelp.master_panel.body_panel.helplistvalue_panel.helpListvalue|HELPLIST"
		pageName="DynamicContextHelp" index="${position.index}" /></Panel>
</mba:forEach>
<Panel id="button_panel" styleclass="clsFMBFormTwoButton"
	widget-id="FMBFormTwoButton_sivanagaraju_k">
<Button id="HelpOK" name="HelpOK" styleclass="clsFMBContinueButton"
	type="button">
	<mba:message key="Panel.Button.Ok" />
</Button>
<Events>
<Event action="onbackkeypressed" type="click"></Event></Events></Panel></Panel></Panel>
<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam /></Viewcontainer>