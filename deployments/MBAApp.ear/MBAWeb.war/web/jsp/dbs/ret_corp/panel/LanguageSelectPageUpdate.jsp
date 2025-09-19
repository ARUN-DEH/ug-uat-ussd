<%@ include file="CommonInclude.jsp"%><Viewcontainer
	id="LanguageSelectPage" pagetype="update"
	styleclass="clsFMBViewcontainer">
<Panel id="langid_pnl" styleclass="clsFMBRowStyle">
<mba:hook
	key="LABEL|#document.LanguageSelectPage.langid_pnl.lang_lbl_pnl"
	pageName="LanguageSelectPage" /></Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam /></Viewcontainer>