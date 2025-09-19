<%@ include file="AB_IncludeImports.jsp"%>

<Viewcontainer id="AB_UserMgmtRegister_AgentDevices" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="HomePage.Agent.Management"/></mba:set>
	<jsp:include page="AB_Header_AM.jsp" >
		<jsp:param name="title" value="${title}"/>
	</jsp:include>

	<Panel id="UserMgmtRegisterAgentDevPanel" styleclass="PanelStyle_UM" sepspacing="0" >

		<Label styleclass="HeaderLabel" id="UM_ED_UserMgmtRegisterLabel"  sepspacing="0">
			<fmt:message key="User.Management.Register"/>
		</Label>
		
		<Panel id="RegisterAgentDevPanel"  sepspacing="0" styleclass="TransactionPanelStyle"  >
		
			<Panel id="BreadCrumbPanel3" styleclass="TransactionPanelStyle_UM_nav">
				<Image id="Headerimage1" top="3%" halign="left" imagesrc="am_step5_3.png"  umeenabled="false" />
			</Panel>
			<%@ include file="AB_Error.jsp"%>
			<Panel halign="center" height="65%" vscrollable="true" showscrollbar="true" id="EditMyProfileAgentHeaderPanel" layout="vertical" top="100" left="30%" sepspacing="0" >
				
				<Panel  height="6%"  layout="horizontal"  sepspacing="10" >
				</Panel>
				
				<Panel  height="13%"  layout="horizontal"  sepspacing="10" >
					<Label styleclass="Label_Components_UM_ED" id="EnablerTypeLabel" width="20%" >
						<fmt:message key="User.Management.Enabler.Type"/>
					</Label>
					<Label styleclass="Label_Components_UM_ED" id="DeviceIdLabel" width="35%" >
						<fmt:message key="User.Management.Device.ID"/>	
					</Label>
				</Panel>

				<mba:forEach items="${ValueObject3}" var="agentdevice">
					<mba:set var="agentselected"><mbaParams:value key="EnablerDetails"/></mba:set>
					<Panel  height="13%" sepspacing="5">
						<mba:set var="selected"><mbaParams:value key="EnablerDetails"/></mba:set>
  						<mba:set var="chk" value="0"></mba:set> 
  						<mba:if test="${selected eq '1'}">
  							<mba:set var="chk" value="1"></mba:set>
   						</mba:if>
   						
						<Label styleclass="Label_AgentMgmt_01" id="DeviceTypeLabel" width="20%"  valign="middle">
							<mba:out value="${agentdevice.deviceType}"/>                
						</Label>
						<Label styleclass="Label_AgentMgmt_01" id="DeviceIdLabel" width="25%" left="18%" valign="middle">
							<mba:out value="${agentdevice.deviceId}"/>
						</Label>
						<Panel left="38%">
							<Input type="checkbox"  name="EnablerDetails" value="${agentdevice.deviceId}" checked="${chk}" styleclass="Label_AgentMgmt_01" imageon="red1.png" imageoff="icon1.png"  valign="middle" />
						</Panel>
					</Panel>
					<mba:forEach items="${agentselected}" var="selectedEnablerDetails">
						<Option value="<mba:out value="${agentdevice.deviceId}"/>"
            				<mba:if test='${selectedEnablerDetails eq agentdevice.deviceId}'>
								checked="1"
							</mba:if>	
  	            			><mba:out value="${agentdevice.deviceId}"/>
    	            	</Option>
					</mba:forEach>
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