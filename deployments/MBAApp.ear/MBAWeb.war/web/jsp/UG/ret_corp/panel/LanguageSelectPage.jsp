<%@ include file="CommonInclude.jsp"%>

<Viewcontainer
	id="LanguageSelectPage" pagetype="New" styleclass="clsFMBViewcontainer">
<Panel id="panel_master" styleclass="clsFMBMasterPanelStyle">
	<Panel id="panel_header" styleclass="clsFMBHeaderPanel">
		<mba:choose>
			<mba:when test="${MENU_CLICKED=='Moremenu' }">
				<%@ include file="Panel_Header.jsp"%>
			</mba:when>
			<mba:when test="${MENU_CLICKED=='NLGMenu'}">
				<%@ include file="Panel_HeaderNonLoggedIn.jsp"%>
			</mba:when>
			<mba:when test="${MENU_CLICKED=='InitialLaunch'}">
				<Panel id ="logo_panel" styleclass="clsFMBLogoPanel">
					<Image id="logo" imagesrc="logo.png" styleclass="clsFMBLogo" umeenabled="true"></Image>
				</Panel>
			</mba:when>
		</mba:choose>
	</Panel>
	<Panel id="panel_moduleHeader" styleclass="clsFMBModuleHeaderPanel">
		<Panel id="panel_ModuleHeaderlabel" styleclass="clsFMBModulecontentpnl">
			<Label id="label_language" styleclass="clsFMBModuleLabel"><mba:message key="LanguageSelectPage.HeaderLabel"/></Label>
		</Panel>
	</Panel>
	<Panel id="bodyPanel" styleclass="clsFMBBodyPanel">
		<mba:hook
			key="LABEL|#document.LanguageSelectPage.panel_master.bodyPanel.bankid_language"
			pageName="LanguageSelectPage" />
		<mba:hook
			key="BUTTON|#document.LanguageSelectPage.panel_master.bodyPanel.LanguageSelect"
			pageName="LanguageSelectPage" />
	</Panel>
</Panel>

<mba:choose>
	<mba:when test="${MENU_CLICKED=='Moremenu' }">
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam />
	</mba:when>
</mba:choose>
</Viewcontainer>