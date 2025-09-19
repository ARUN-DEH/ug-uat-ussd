<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_UserMgmtView_BasicInfo" stylesheet="AB_android_tablet_styles"  bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="HomePage.Agent.Management"/></mba:set>
	<jsp:include page="AB_Header.jsp" >
		<jsp:param name="title" value="${title}"/>
	</jsp:include>

	<Panel id="UserMgmtViewDetailPanel" styleclass="PanelStyle_UM" sepspacing="0" >

		<Label styleclass="HeaderLabel" id="ViewHeaderLabel2" sepspacing="0">
			<fmt:message key="User.Management.View"/>
		</Label>

		<Panel id="ViewUserDetailPanel"  sepspacing="0" styleclass="TransactionPanelStyle"  >

			<Panel id="View_BreadCrumb_Step1" styleclass="TransactionPanelStyle_UM_nav">
				<mba:choose>
					<mba:when test="${DEVICE_ENABLED ne 'N'}">
						<Image id="Headerimage1" top="3%" left="8%" halign="left" imagesrc="view_step3_1.png"  umeenabled="false" />
					</mba:when>
					<mba:otherwise>
						<Image id="Headerimage1" top="3%" left="25%" halign="left" imagesrc="view_profile1.png"  umeenabled="false" />
					</mba:otherwise>
				</mba:choose>
				
			</Panel>
			
			<%@ include file="AB_Error.jsp"%>

			<Panel halign="center" height="70%" vscrollable="true" showscrollbar="true" id="ViewHeaderPanel" layout="vertical" left="5%" top="20%"  sepspacing="0" >
				<Panel  height="15%"  layout="horizontal"  sepspacing="10">
					<%-- <Label styleclass="Label_Components_UM_ED" id="HeaderBacisInfo2" width="50%" >
						<fmt:message key="User.Management.Basic.Information"/>
					</Label> --%>
				</Panel>

				<Panel  height="15%"  layout="horizontal"  sepspacing="10">
					<Label styleclass="Label_Components_UM2" id="ParentIdLabel2"  width="25%" >
						<fmt:message key="User.Management.UserID"/>
					</Label>
					<Label styleclass="Label_AgentMgmt_01"  id="ParentIdValue2"  width="25%" >
						<mba:out value="${ValueObject2.agentUserId}"/>
					</Label>
				</Panel>

				<Panel  height="15%"  layout="horizontal"  sepspacing="10">
					<Label styleclass="Label_Components_UM2" id="FirstNameLabel2"  width="20%" >
						<fmt:message key="User.Management.First.Name"/>
					</Label>
					<Label styleclass="Label_AgentMgmt_01" id="FirstNameValue2"  width="25%" >
						<mba:out value="${ValueObject2.firstName}"/>
					</Label>
					<Label styleclass="Label_Components_UM2" id="LastNameLabel2"  width="20%" >
						<fmt:message key="User.Management.Last.Name"/>
					</Label>
					<Label styleclass="Label_AgentMgmt_01" id="LastNameValue2"  width="25%" >
						<mba:out value="${ValueObject2.lastName}"/>
					</Label>
				</Panel>

				<Panel  height="15%"  layout="horizontal"  sepspacing="10" >
					<Label styleclass="Label_Components_UM2" id="MobileNoLabel2"  width="20%" >
						<fmt:message key="User.Management.Mobile.Number"/>
					</Label>
		
					<Label styleclass="Label_AgentMgmt_01" id="MobileNoValue2"  width="25%" >
						<mba:out value="${ValueObject2.mobile}"/>
					</Label>
					<Label styleclass="Label_Components_UM2" id="EmailIdLabel2"  width="20%" >
						<fmt:message key="User.Management.Email.ID"/>
					</Label>
					<Label styleclass="Label_AgentMgmt_01" id="EmailIdValue2"  width="25%" >
						<mba:out value="${ValueObject2.email}"/>
					</Label>
				</Panel>

				<Panel  height="15%"  layout="horizontal"  sepspacing="10" >
					<Label styleclass="Label_Components_UM2" id="IdentityTypeLabel2"  width="20%" >
						<fmt:message key="User.Management.Identity.Type"/>
					</Label>
					
						<mba:set var="idType"><mba:out value="${ValueObject2.identityType}"/></mba:set>
					<mba:forEach items="${ValueObject8}" var="uidt">
					<%-- <mba:if test="${uidt.name eq idType}"> --%>
					<mba:if test="${uidt.name eq idType}">
					<Label styleclass="Label_AgentMgmt_01" id="IdentityTypeValue2"  width="25%" >
							<mba:out value="${uidt.description}"/>
						</Label>				
					</mba:if>
				
						</mba:forEach>	
					
					<Label styleclass="Label_Components_UM2" id="IdentityNumberLabel2"  width="20%" >
						<fmt:message key="User.Management.Identity.Number"/>
					</Label>
					<Label styleclass="Label_AgentMgmt_01" id="IdentityNumberValue2"  width="25%" >
						<mba:out value="${ValueObject2.identityNo}"/>
					</Label>
				</Panel>

				<Panel  height="15%"  layout="horizontal"  sepspacing="10" >
					<Label styleclass="Label_Components_UM2" id="RoleOfUserLabel2"  width="20%" >
						<fmt:message key="User.Management.Role.User"/>
					</Label>
					<Label styleclass="Label_AgentMgmt_01" id="RoleOfUserValue2"  width="25%" >
						<mba:out value="${ValueObject2.role}"/>
					</Label>
				</Panel>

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