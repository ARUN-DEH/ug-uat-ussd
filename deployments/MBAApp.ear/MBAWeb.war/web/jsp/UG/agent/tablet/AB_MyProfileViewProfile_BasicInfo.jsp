<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_MyProfileViewProfile_BasicInfo" layout="vertical" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="My.Profile"/></mba:set>
	<jsp:include page="AB_Header.jsp" >
		<jsp:param name="title" value="${title}"/>
	</jsp:include>

	<Panel id="MyProfileViewPanel" styleclass="PanelStyle_UM" sepspacing="0" >

		<Label styleclass="HeaderLabel" id="ViewMyProfileHeaderLabel"  sepspacing="0" >
			<fmt:message key="MyProfile.View.My.Profile"/>
		</Label>

		<Panel id="ViewDetailPanel"  sepspacing="0" styleclass="TransactionPanelStyle"  >

			<Panel id="MyProfileView_BreadCrumb_Step1" styleclass="TransactionPanelStyle_UM_nav">
				<mba:choose>
					<mba:when test="${DEVICE_ENABLED ne 'N'}">
						<Image id="Headerimage1" top="3%" left="8%" halign="left" imagesrc="view_step3_1.png"  umeenabled="false" />
					</mba:when>
					<mba:otherwise>
						<Image id="Headerimage1" top="3%" left="25%" halign="left" imagesrc="view_profile1.png"  umeenabled="false" />
					</mba:otherwise>
				</mba:choose>
			</Panel>

			<Panel halign="center" height="56%" vscrollable="true" showscrollbar="true" id="EditHeaderPanel" layout="vertical" top="21%" left="5%" sepspacing="0" >
				
				<Panel  height="50"  layout="horizontal"  sepspacing="10" >
					<%-- <Label styleclass="Label_Components_UM_ED"  id="BasicInformationLabel" width="50%" >
						<fmt:message key="User.Management.Basic.Information"/>
					</Label> --%>
				</Panel>
				<Panel  height="15%"  layout="horizontal"  sepspacing="10"  >
					<Label styleclass="Label_Components_UM" id="UserIDLabel"  width="20%" >
						<fmt:message key="User.Management.UserID"/>
					</Label>
					<Label styleclass="Label_AgentMgmt_01" id="ParentIdValue"  width="50%" >
						<mba:out value="${sessionScope.AID}"/>
					</Label>
				</Panel>
				<Panel  height="15%"  layout="horizontal"  sepspacing="10" >
					<Label styleclass="Label_Components_UM" id="FirstNameLabel3" width="20%" >
						<fmt:message key="User.Management.First.Name"/>
					</Label>
					<Label styleclass="Label_Components" id="FirstNameValue3" width="50%" >
						<mba:out value="${ValueObject2.firstName}"/>
					</Label>
				</Panel>
				<Panel  height="15%"  layout="horizontal"  sepspacing="10" >
					<Label styleclass="Label_Components_UM" id="LastNameLabel3" width="20%" >
						<fmt:message key="User.Management.Last.Name"/>
					</Label>
					<Label styleclass="Label_Components" id="LastNameValue3" width="50%" >
						<mba:out value="${ValueObject2.lastName}"/>
					</Label>
				</Panel>
				<Panel  height="15%"  layout="horizontal"  sepspacing="10" >
					<Label styleclass="Label_Components_UM" id="RoleUserLabel3"  width="20%" >
						<fmt:message key="User.Management.Role.User"/>
					</Label>
					<Label styleclass="Label_Components" id="RoleUserValue3"  width="50%" >
						<mba:out value="${ValueObject2.role}"/>
					</Label>
				</Panel>
				<Panel  height="15%"  layout="horizontal"  sepspacing="10" >
					<Label styleclass="Label_Components_UM" id="IdentityTypeLabel3"  width="20%" >
						<fmt:message key="User.Management.Identity.Type"/>
					</Label>
										
					<mba:set var="idType"><mba:out value="${ValueObject2.identityType}"/></mba:set>
					<mba:forEach items="${ValueObject8}" var="uidt">
					<%-- <mba:if test="${uidt.name eq idType}"> --%>
					<mba:if test="${uidt.name eq idType}">
					<Label styleclass="Label_Components" id="IdentityTypeValue3"  width="50%" >
							<mba:out value="${uidt.description}"/>
						</Label>				
					</mba:if>
				
						</mba:forEach>
				</Panel>
				<Panel  height="15%"  layout="horizontal"  sepspacing="10" >
					<Label styleclass="Label_Components_UM" id="IdentityNumberLabel3"  width="20%" >
						<fmt:message key="User.Management.Identity.Number"/>
					</Label>
					<Label styleclass="Label_Components" id="IdentityNumberValue3"  width="50%" >
						<mba:out value="${ValueObject2.identityNo}"/>
					</Label>
				</Panel>
				
				<Panel  height="15%"  layout="horizontal"  sepspacing="10" >
					<Label styleclass="Label_Components_UM" id="MobileNumberLabel3"  width="20%" >
						<fmt:message key="User.Management.Mobile.Number"/>
					</Label>
					<%-- <Label id="MobileNoLabelCode" styleclass="Label_AgentMgmt_01">
						<mba:out value="${COUNTRY_CODE}"/>
					</Label> --%>
					<Label styleclass="Label_Components" id="MobileNumberValue3"  width="50%" >
						<mba:out value="${ValueObject2.mobile}"/>
					</Label>
				</Panel>
		
				<Panel  height="15%"  layout="horizontal"  sepspacing="10" >
					<Label styleclass="Label_Components_UM" id="EmailIdLabel3" width="20%" >
						<fmt:message key="User.Management.Email.ID"/>
					</Label>
					<Label styleclass="Label_Components" id="EmailIdValue3"  width="50%" >
						<mba:out value="${ValueObject2.email}"/>
					</Label>
				</Panel>
				
			</Panel>
			
			<Panel layout="horizontal" id="Button_Panel_UM_Reg" left="35%" top="85%"  sepspacing="12">
				<Button value="Continue" id="ContinueButton" styleclass="Button_All"  type="submit">
					<fmt:message key="Button.Continue"/>
				</Button>
				<Button value="Cancel"   id="CancelButton" styleclass="Button_Cancel"  type="submit">
					<fmt:message key="Button.Cancel"/>
				</Button>
			</Panel>
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>
</Viewcontainer>