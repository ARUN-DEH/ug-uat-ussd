<%@ include file="CommonInclude.jsp"%><Viewcontainer
	id="Panel_PersonalProfile_UpdateNickname" pagetype="New"
	styleclass="clsFMBViewcontainer">
<Panel id="master_panel" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>

	<Panel id="Moduleheaderpanel" styleclass="clsFMBModuleHeaderPanel">
<Panel id="module_panel" styleclass="clsFMBModulecontentpnl">
<Label id="moduleheaderlabel" styleclass="clsFMBModuleLabel"><mba:message key="UserPersonalization.UpdateDetails.NickNameList.Header" /></Label>
</Panel>
<Panel id="module_fav_panel" styleclass="clsFMBFavPanel">
<mba:favorite />
</Panel>
<Panel id="module_help_panel" styleclass="clsFMBHelpPanel">
<mba:Help />
</Panel>
</Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">

<mba:forEach items="${valueObject5}" var="variable" varStatus="position">
	<mba:choose>
		<mba:when test="${position.index mod 2 == 0}">
			<c:set var="style" value="clsFMBSearchPanel" />
		</mba:when>
		<mba:otherwise>
			<c:set var="style" value="clsFMBSearchPanelAlt" />
		</mba:otherwise>
	</mba:choose>
	<Panel id="nickname_panel" list="valueObject5" styleclass="${style}" >
	
	<Events>
	<Event action="anchor"
		pageid="Panel_PersonalProfile_UpdateNickName_Contd&position=${position.index}"
		type="click"></Event></Events>
	<Label id="nickname_label" styleclass="clsFMBLabel"><mba:out
			value="${variable.concatAccountNickNameAccountNum}" /></Label>

	</Panel>
	<Label id="HeaderBorderLine" name="HeaderBorderLine"
		styleclass="clsFMBLineStyle"></Label>


</mba:forEach>
</Panel></Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam /></Viewcontainer>