<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="DynamicMpinContextHelp" layout="vertical" bgimagesrc="popup_bg.png" presentmodally="true" styleclass="Help_Panel_PopupMain" >

	<Panel id="HelpPanel"  styleclass="Help_SubPanel_Popup" layout="vertical"   sepspacing="0">

		<Panel id="PanelHeading"   styleclass="Help_Panel_Components" sepspacing="0" >

		<Button id="helpclose" name="helpclose" type="button" value="helpclose" name="helpclose" styleclass="Help_Image" bgimagesrc="close.png">
		<Events>
		    <Event type="click" action="onbackkeypressed"/>
		</Events>
		</Button>

		<Label id="successMsg"  styleclass="Help_Label"><mba:message key="Contextsenstivehelp.help"/></Label>

		</Panel>

		<Panel id="HelpContentsep"  sepspacing="0" styleclass="HelpLine_Panel">
			<Image id="line" name="line" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="Help_BuleSeparator"   />
		</Panel>


		<Panel id="HelpContentPanel"  styleclass="Help_Panel_Message" layout="vertical" vscrollable="true" sepspacing="8"  >

			<mba:forEach items="${help.questionList}" var="helpList" >
				<Label id="helpListname"  styleclass="TransfersHelpMain_Label"   >${helpList.name}</Label>
				<Label id="helpListvalue"  styleclass="TransfersHelpMain_Label"   >${helpList.value}</Label>
			</mba:forEach>

			<Label id="successMsg" name="successMsg" styleclass="Help_Label"   ><mba:message key="Contextsenstivehelp.mpinHeader"/></Label>


			<mba:forEach items="${dynamichelp.paramList}" var="paramList1" >
				<Label id="helpListname" name="helpListname" styleclass="TransfersHelpMain_Label"   ><mba:message key="${paramList1.value}"/></Label>

				<mba:choose>
					<mba:when test="${paramList1.name eq 'L'}">
						<Label id="helpListvalue"  name="helpListvalue" styleclass="TransfersHelpMain_Label1"   ><mba:message key="Contextsenstivehelp.Lower"/></Label>
					</mba:when>
					<mba:when test="${paramList1.name eq 'U'}">
						<Label id="helpListvalue" name="helpListvalue" styleclass="TransfersHelpMain_Label1"   ><mba:message key="Contextsenstivehelp.Upper"/></Label>
					</mba:when>
					<mba:when test="${paramList1.name eq 'Y'}">
						<Label id="helpListvalue" name="helpListvalue" styleclass="TransfersHelpMain_Label1"   ><mba:message key="Contextsenstivehelp.yes"/></Label>
					</mba:when>
					<mba:when test="${paramList1.name eq 'N'}">
						<Label id="helpListvalue" name="helpListvalue" styleclass="TransfersHelpMain_Label1"   ><mba:message key="Contextsenstivehelp.No"/></Label>
					</mba:when>
					<mba:otherwise>
					      <Label id="helpListvalue" name="helpListvalue" styleclass="TransfersHelpMain_Label1"   >${paramList1.name}</Label>
					</mba:otherwise>
				</mba:choose>
			</mba:forEach>
		</Panel>
	</Panel>

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	
	<mba:mbparam/>

</Viewcontainer>


