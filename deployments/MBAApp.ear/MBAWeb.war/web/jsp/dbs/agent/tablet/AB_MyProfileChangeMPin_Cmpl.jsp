<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_MyProfileChangeMPin_Cmpl" stylesheet="AB_android_tablet_styles"  bgimagesrc="background_db.png">
	<mba:set var="title"><fmt:message key="My.Profile"/></mba:set>
	<jsp:include page="AB_Header.jsp" >
           <jsp:param name="title" value="${title}"/>
	</jsp:include>

	<Panel id="MyProfileChangeMPinCmplPanel" styleclass="PanelStyle_UM" sepspacing="0" >
		<Label styleclass="HeaderLabel" id="MyModifyHeaderLabel"   sepspacing="0">
			<fmt:message key="My.Profile"/>
		</Label>

		<Panel  id="ChangeMPinCmplPanel" layout="vertical" sepspacing="0" styleclass="TransactionPanelStyle">

			<Panel  id="ChangeMyPinPanel" styleclass="TransactionPanelStyle_UM_search_nav">
				<Label id="ChangeMyPinHeaderLabel" styleclass="Label_Components_UM2" height="50%" left="5%" valign="middle">
					<fmt:message key="MyProfile.Change.My.Pin"/>
				</Label>
			</Panel>
			<Panel halign="center" height="99%" id="ChangeMPinHeaderPanel" top="20%" sepspacing="0" >

				<Panel halign="center" id="UnSuspendCmplHeaderPanel"  top="70"  sepspacing="0" styleclass="form_details">

					<Panel sepspacing="10" top="8%" left="6%">
						<Image id="Headerimage1" imagesrc="check32.png" umeenabled="false" styleclass="Completion_Panel"/>
					</Panel>
	
					<Panel sepspacing="10" top="9%" left="15%">
						<Label id="UnSuspendCmplMessage" styleclass="Label_Components_Three">
			   				<mbaParams:value key="TRAN_MESSAGE"/>
						</Label>
					</Panel>
	
				</Panel>

				<%-- <Panel  height="40"  layout="horizontal"  sepspacing="10" >
					
					<Label styleclass="Label_Components_UM2" id="ChangeMPinCmplMessage"  width="60%">
						<mbaParams:value key="TRAN_MESSAGE"/>
					</Label>
				</Panel> --%>
				
				<Panel sepspacing="0"  height="90%" >
					<Panel  sepspacing="15" left="43%" halign="center" height="50%" top="85%">
                        <Button value="Ok"  id="ChangeMPin_Button" styleclass="Button_Ok"  type="submit">
							<fmt:message key="Button.OK"/>
						</Button>
					</Panel>
				</Panel>
				
			</Panel>
						
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>
</Viewcontainer>