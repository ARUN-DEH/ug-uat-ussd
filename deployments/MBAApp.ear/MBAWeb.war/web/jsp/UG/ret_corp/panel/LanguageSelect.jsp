<%@ include file="CommonInclude.jsp"%>

<Viewcontainer
	id="LanguageSelect" pagetype="New" styleclass="clsFMBViewcontainer">
<Panel id="panel_master" styleclass="clsFMBMasterPanelStyle">
	<Panel id="panel_header" styleclass="clsFMBHeaderPanel">
		<%@ include file="Panel_Header.jsp"%>
	</Panel>
	<Panel id="panel_moduleHeader" styleclass="clsFMBModuleHeaderPanel">
		<Panel id="panel_ModuleHeaderlabel" styleclass="clsFMBModulecontentpnl">
			<Label id="label_language" styleclass="clsFMBModuleLabel"><mba:message key="LanguageSelectPage.HeaderLabel"/></Label>
		</Panel>
	</Panel>
	<Panel id="bodyPanel" styleclass="clsFMBBodyPanel">
		<mba:hook
			key="LABEL|#document.LanguageSelectPage.panel_master.bodyPanel.bankid_language"
			pageName="LanguageSelect" />
			
		<Panel id="button_panel" styleclass="clsFMBSingleButtonPanel">
			<Button id="LanguageSelectSet" name="LanguageSelectSet" styleclass="clsFMBSingleButton" 
				type="submit"><mba:message key="Button.OK"/></Button></Panel>
	</Panel>
</Panel>

<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam />
</Viewcontainer>