<%@ include file="CommonInclude.jsp"%>
<c:set var="securityQueFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['SEC_QUE_FLAG']}" />
<mba:choose>	   
<mba:when test="${securityQueFlag eq 'Q' }">
<Viewcontainer
	id="Panel_AlreadyEbankSecQues" pagetype="New"
	styleclass="clsFMBViewcontainer">
<Panel id="master_panel" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"
	widget-id="NonLoggedHeaderWidget_prathamesh_r"><%@ include
	file="Panel_HeaderNonLoggedIn.jsp"%></Panel>
<Panel id="module_header_panel" styleclass="clsFMBModuleHeaderPanel">
<Panel id="module_panel" styleclass="clsFMBModulecontentpnl_login">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
		key="Selfenroll.SecQns.Label" /></Label></Panel>
<Panel id="help_panel" styleclass="clsFMBHelpPanel">
<mba:Help /></Panel></Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">
<mba:hook
	key="LABEL|#document.Panel_AlreadyEbankSecQues.master_panel.body_panel.securityquestionslist"
	pageName="Panel_SecurityQuestions" />
<Panel id="button_panel" styleclass="clsFMBFormTwoButton"
	widget-id="FMBFormTwoButton_sivanagaraju_k">
<Button id="SelfEnroll_AlreadyEbanking_SecQues_Skip" name="SelfEnroll_AlreadyEbanking_SecQues_Skip" styleclass="clsFMBButtonCancel"
	type="submit">
	<mba:message key="Button.Skip" />
</Button>
<Button id="SelfEnroll_AlreadyEbanking_SecQues_Submit" name="SelfEnroll_AlreadyEbanking_SecQues_Submit"
	styleclass="clsFMBContinueButton" type="submit">
	<mba:message key="MSg.SubmitButton" />
</Button>
</Panel></Panel></Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam /></Viewcontainer>
</mba:when>
<mba:otherwise>
   <jsp:forward page="Panel_ChannelsSuccess.jsp"></jsp:forward>
</mba:otherwise>
</mba:choose>