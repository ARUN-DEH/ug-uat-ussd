<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_MyProfileEditMyProfile_Cmpl" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png">
	<mba:set var="title"><fmt:message key="My.Profile"/></mba:set>
	<jsp:include page="AB_Header.jsp" >
		<jsp:param name="title" value="${title}"/>
	</jsp:include>

	<Panel id="MyProfileEditCmplPanel" styleclass="PanelStyle_UM" sepspacing="0" >

		<Label styleclass="HeaderLabel" id="HeaderLabel112"  sepspacing="0" >
			<fmt:message key="MyProfile.Edit.My.Profile"/>
		</Label>
		
		<Panel id="EditCmplPanel"  sepspacing="0" styleclass="TransactionPanelStyle"  >
			<Panel id="MyProfileEditBreadCrumbStep5" styleclass="TransactionPanelStyle_UM_nav">
				<Image id="Headerimage1" top="3%" halign="left" imagesrc="am_step5_5.png"  umeenabled="false" />
			</Panel>
			
			<Panel halign="center" height="55%" vscrollable="true" showscrollbar="true" id="MyProfileEditCmplHeaderPanel" layout="vertical" top="20%"  sepspacing="0" >
				<Panel  height="15%"  layout="horizontal"  sepspacing="10"  width="100%">
					<Label styleclass="Label_Components_UM2" textalignment="left" id="HeaderLabel112"  width="70%" >
						<mbaParams:value key="TRAN_MESSAGE"/>
					</Label>          
				</Panel>
			</Panel>

			<Panel sepspacing="15"  left="45%"  top="85%">
				<Button value="Ok"  id="Completion_Button" styleclass="Button_Ok"  type="submit">
					<fmt:message key="Button.OK"/>
				</Button>
			</Panel>
			
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>
</Viewcontainer>