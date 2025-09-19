<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_MyProfileEditMyProfile_AgentDevices" layout="vertical" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="My.Profile"/></mba:set>
	<jsp:include page="AB_Header.jsp" >
		<jsp:param name="title" value="${title}"/>
	</jsp:include>

	<Panel id="EditMyProfileAgentDevPanel" styleclass="PanelStyle_UM" sepspacing="0" >

		<Label styleclass="HeaderLabel" id="EditMyProfileLabel"  sepspacing="0" >
			<fmt:message key="MyProfile.Edit.My.Profile"/>
		</Label>

		<Panel id="EditMyProfileAgentDevPanel"  sepspacing="0" styleclass="TransactionPanelStyle"  >

			<Panel id="MyProfileEditBreadCrumbStep3" styleclass="TransactionPanelStyle_UM_nav">
				<Image id="Headerimage1" top="3%" halign="left" imagesrc="am_step5_3.png"  umeenabled="false" />
			</Panel>

			<Panel halign="center" height="55%" vscrollable="true" showscrollbar="true" id="EditMyProfileAgentHeaderPanel" layout="vertical" top="20%" left="8%" sepspacing="0" >
				<Panel  height="15%"  layout="horizontal"  sepspacing="10" >
					<Label styleclass="Label_Components_UM_ED" id="EnablerTypeLabel2" width="20%" >
						<fmt:message key="User.Management.Enabler.Type"/>
					</Label>
					<Label styleclass="Label_Components_UM_ED" id="DeviceIdLabel2" width="35%" >
						<fmt:message key="User.Management.Device.ID"/>	
					</Label>
				</Panel>
				
				<mba:forEach items="${ValueObject3}" var="device">
					<Panel  height="19%"  sepspacing="10"  width="100%">
						<Label styleclass="Check_Box_UM" id="DeviceTypeLabel" width="20%"  valign="middle">
							<mba:out value="${device.deviceType}"/>                
						</Label>
						<Label styleclass="Check_Box_UM" id="DeviceIdLabel" width="25%" left="20%" valign="middle">
							<mba:out value="${device.deviceId}"/>
						</Label>
						<Panel left="38%">
							<Input type="checkbox" name="ck" checked="0" fontcolor="#FFFFFF" fontsize="15"	fontstyle="normal" imageon="red1.png" imageoff="icon1.png" value="Allow Browser" left="38%" valign="middle" />
						</Panel>
					</Panel>
				</mba:forEach>		

			</Panel>
			
			<Panel layout="horizontal" id="Button_Panel" left="30%" top="85%"  sepspacing="12"  >
                  <Button value="Back"   styleclass="Button_All"  id="HeaderLabel112"  type="submit">
                        <fmt:message key="Button.Back"/>
                  </Button>
                  <Button value="Continue"  id="HeaderLabel112" styleclass="Button_All"   type="submit">
                        <fmt:message key="Button.Continue"/>
                  </Button>
                  <Button value="Cancel"  id="HeaderLabel112" styleclass="Button_Cancel"  type="submit">
                  <fmt:message key="Button.Cancel"/>
                  </Button>         
            </Panel>
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>
</Viewcontainer>