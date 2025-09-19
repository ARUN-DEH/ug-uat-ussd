<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_MyProfileViewProfile_EnablerDevices" layout="vertical" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="My.Profile"/></mba:set>
	<jsp:include page="AB_Header.jsp" >
		<jsp:param name="title" value="${title}"/>
	</jsp:include>

	<Panel id="MyProfileViewAgentDevPanel" styleclass="PanelStyle_UM" sepspacing="0" >

		<Label styleclass="HeaderLabel" id="ViewMyProfileHeader2" sepspacing="0" >
			<fmt:message key="MyProfile.View.My.Profile"/>
		</Label>

		<Panel id="ViewAgentDevPanel"  sepspacing="0" styleclass="TransactionPanelStyle"  >

			<Panel id="ViewBreadCrumbStep3" styleclass="TransactionPanelStyle_UM_nav">
				<Image id="Headerimage1" top="3%" left="8%" halign="left" imagesrc="view_step3_3.png"  umeenabled="false" />
			</Panel>

			<Panel halign="center" height="55%" vscrollable="true" showscrollbar="true" id="ViewAgentDevHeaderPanel" layout="vertical" top="20%" left="30%" sepspacing="0" >
				<Panel  height="15%"  layout="horizontal"  sepspacing="10" >
					<Label styleclass="Label_Components_UM_ED" id="EnablerTypeLabel2" width="20%" >
						<fmt:message key="User.Management.Enabler.Type"/>
					</Label>
					<Label styleclass="Label_Components_UM_ED" id="DeviceIdLabel2" width="35%" >
						<fmt:message key="User.Management.Device.ID"/>	
					</Label>
				</Panel>
				
				<mba:forEach items="${ValueObject3}" var="device">
					<Panel  height="15%"  layout="horizontal"  sepspacing="10" >
						<Label styleclass="Label_AgentMgmt_01" id="DeviceTypeLabel3" width="20%" >
							<mba:out value="${device.deviceType}"/>                
						</Label>
						<Label styleclass="Label_AgentMgmt_01" id="DeviceIdLabel3" width="35%" >
							<mba:out value="${device.deviceId}"/>
						</Label>
					</Panel>
				</mba:forEach>		

			</Panel>

			<Panel layout="horizontal" id="Button_Panel" left="30%" top="85%"  sepspacing="12"  >
				<Button value="Back" styleclass="Button_All" id="SuspendBackButton" type="submit">
					<fmt:message key="Button.Back"/>
				</Button>
				<Button value="Continue" id="SuspendContinueButton" styleclass="Button_All" type="submit">
					<fmt:message key="Button.Continue"/>
				</Button>
				<Button value="Cancel" id="SuspendCancelButton" styleclass="Button_Cancel" type="submit">
					<fmt:message key="Button.Cancel"/>
				</Button>
			</Panel>
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>
</Viewcontainer>