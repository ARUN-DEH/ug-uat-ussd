<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_MyProfileEditMyProfile_Cnfm" layout="vertical" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="My.Profile"/></mba:set>
	<jsp:include page="AB_Header.jsp" >
		<jsp:param name="title" value="${title}"/>
	</jsp:include>

	<Panel id="MyProfileEditDetailPanel" styleclass="PanelStyle_UM" sepspacing="0" >

		<Label styleclass="HeaderLabel" id="HeaderLabel112"  sepspacing="0" >
			<fmt:message key="MyProfile.Edit.My.Profile"/>
		</Label>

		<Panel id="MyProfileEditUserDetailPanel"  sepspacing="0" styleclass="TransactionPanelStyle"  >

			<Panel id="MyProfileEditBreadCrumbStep4" styleclass="TransactionPanelStyle_UM_nav">
				<Image id="Headerimage1" top="3%" halign="left" imagesrc="am_step5_4.png"  umeenabled="false" />
			</Panel>

			<Panel halign="center" height="56%" vscrollable="true" showscrollbar="true" id="MyProfileEditHeaderPanel" layout="vertical" top="21%"  left="5%" sepspacing="0" >
				<%@ include file="AB_MyProfileEdit_Dtls.jsp"%>
			</Panel>
			
			<Panel layout="horizontal" id="Button_Panel" left="30%" top="85%"  sepspacing="12"  >
				<mba:choose>
					<mba:when test="${DEVICE_ENABLED ne 'N'}">
						<Button value="Back"   styleclass="Button_All"  id="BackButton"  type="submit">
                             <fmt:message key="Button.Back"/>
                       	</Button>
					</mba:when>	
					<mba:otherwise>
						<Button value="DeviceDisabled"   styleclass="Button_All"  id="DeviceDisabledButton"  type="submit">
                             <fmt:message key="Button.Back"/>
                       	</Button>
					</mba:otherwise>				
				</mba:choose>

                 <Button value="Continue"  id="ContinueButton1" styleclass="Button_All"   type="submit">
                      <fmt:message key="Button.Continue"/>
                 </Button>
                 <Button value="Cancel"  id="CancelButton1" styleclass="Button_Cancel"  type="submit">
                 		<fmt:message key="Button.Cancel"/>
                 </Button>         
			</Panel>
			
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>
</Viewcontainer>