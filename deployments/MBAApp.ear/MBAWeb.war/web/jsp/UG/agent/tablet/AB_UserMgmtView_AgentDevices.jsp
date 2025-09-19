<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_UserMgmtView_AgentDevices" layout="vertical" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="HomePage.Agent.Management"/></mba:set>
	<jsp:include page="AB_Header_AM.jsp" >
		<jsp:param name="title" value="${title}"/>
	</jsp:include>

	<Panel id="UserMgmtViewAgentDevPanel" styleclass="PanelStyle_UM" sepspacing="0" >

		<Label styleclass="HeaderLabel" id="ViewHeaderLabel1" sepspacing="0" >
			<fmt:message key="User.Management.View"/>
		</Label>

		<Panel id="ViewAgentDevPanel" sepspacing="0" styleclass="TransactionPanelStyle"  >

			<Panel id="View_BreadCrumb_Step3" styleclass="TransactionPanelStyle_UM_nav">
				<Image id="Headerimage1" top="3%" left="8%" halign="left" imagesrc="view_step3_3.png"  umeenabled="false" />
			</Panel>

			<Panel halign="center" height="70%" vscrollable="true" showscrollbar="true" id="ViewAgentDevHeaderPanel" layout="vertical" top="20%" left="32%" sepspacing="0" >
				<Panel  height="15%"  layout="horizontal"  sepspacing="10" >
					<Label styleclass="Label_Components_UM_ED" id="EnablerTypeLabel1" width="20%" >
						<fmt:message key="User.Management.Enabler.Type"/>
					</Label>
					<Label styleclass="Label_Components_UM_ED" id="DeviceIdLabel1" width="35%" >
						<fmt:message key="User.Management.Device.ID"/>	
					</Label>
				</Panel>
				
				<mba:forEach items="${ValueObject3}" var="device">
					<Panel  height="15%"  layout="horizontal"  sepspacing="10" >
						<Label styleclass="Label_AgentMgmt_01" id="DeviceTypeLabel2" width="20%" >
							<mba:out value="${device.deviceType}"/>                
						</Label>
						<Label styleclass="Label_AgentMgmt_01" id="DeviceIdLabel2" width="35%" >
							<mba:out value="${device.deviceId}"/>
						</Label>
					</Panel>
				</mba:forEach>		

			</Panel>
				
			<Panel  sepspacing="15" width="100%" halign="center" height="50%" top="85%">
				<Button value="Back"   styleclass="Button_All"  id="UM_AT_Back_Button" left="36%" type="submit">
					<fmt:message key="Button.Back"/>
				</Button>
				<Button value="Ok"  id="CompletionButton5" styleclass="Button_Ok" left="50%" type="submit">
					<fmt:message key="Button.OK"/>
				</Button>
			</Panel>

		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>
</Viewcontainer>