<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_MyProfileEditMyProfile_BasicInfo" layout="vertical" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="My.Profile"/></mba:set>
	<jsp:include page="AB_Header.jsp" >
		<jsp:param name="title" value="${title}"/>
	</jsp:include>

	<Panel id="MyProfileEditPanel" styleclass="PanelStyle_UM" sepspacing="0" >

		<Label styleclass="HeaderLabel" id="EditMyProfileHeader2"  sepspacing="0" >
			<fmt:message key="MyProfile.Edit.My.Profile"/>
		</Label>

		<Panel  id="EditDetailPanel"  sepspacing="0" styleclass="TransactionPanelStyle"  >

			<Panel id="MyProfileEditBreadCrumbStep1" styleclass="TransactionPanelStyle_UM_nav">
				<Image id="Headerimage1" top="3%" halign="left" imagesrc="am_step5_1.png"  umeenabled="false" />
			</Panel>

			<Panel halign="center" height="56%" vscrollable="true" showscrollbar="true" id="EditHeaderPanel" layout="vertical" top="21%"  sepspacing="0" >
				
				<Panel  height="15%"  layout="horizontal"  sepspacing="10" >
					<Label styleclass="Label_Components_UM2" id="ParentIdLabel2"  width="20%" >
						<fmt:message key="User.Management.UserID"/>
					</Label>
					<Label styleclass="Check_Box_UM"  id="ParentIdValue2"  width="50%" >
						<mba:out value="${ValueObject2.parentId}"/>
					</Label>
				</Panel>
				<Panel  height="15%"  layout="horizontal"  sepspacing="10" >
					<Label styleclass="Label_Components_UM2" id="FirstNameLabel2" width="20%" >
						<fmt:message key="User.Management.First.Name"/>
					</Label>
					<Label styleclass="Check_Box_UM" id="FirstNameValue2" width="50%" >
						<mba:out value="${ValueObject2.firstName}"/>
					</Label>
				</Panel>
				<Panel  height="15%"  layout="horizontal"  sepspacing="10" >
					<Label styleclass="Label_Components_UM2" id="LastNameLabel2" width="20%" >
						<fmt:message key="User.Management.Last.Name"/>
					</Label>
					<Label styleclass="Check_Box_UM" id="LastNameValue2" width="50%" >
						<mba:out value="${ValueObject2.lastName}"/>
					</Label>
				</Panel>
				<Panel  height="15%"  layout="horizontal"  sepspacing="10" >
					<Label styleclass="Label_Components_UM2" id="RoleOfUserLabel2"  width="20%" >
						<fmt:message key="User.Management.Role.User"/>
					</Label>
					<Label styleclass="Check_Box_UM" id="RoleOfUserValue2"  width="50%" >
						<mba:out value="${ValueObject2.role}"/>
					</Label>
				</Panel>
				<Panel  height="15%"  layout="horizontal"  sepspacing="10" >
					<Label styleclass="Label_Components_UM2" id="IdentityTypeLabel2"  width="20%" >
						<fmt:message key="User.Management.Identity.Type"/>
					</Label>
					<Label styleclass="Check_Box_UM" id="IdentityTypeValue2"  width="50%" >
						<mba:out value="${ValueObject2.identityNo}"/>
					</Label>
				</Panel>
				<Panel  height="15%"  layout="horizontal"  sepspacing="10" >
					<Label styleclass="Label_Components_UM2" id="IdentityNumberLabel2"  width="20%" >
						<fmt:message key="User.Management.Identity.Number"/>
					</Label>
					<Label styleclass="Check_Box_UM" id="IdentityNumberValue2"  width="50%" >
						<mba:out value="${ValueObject2.identityNo}"/>
					</Label>
				</Panel>
				
				<Panel  height="20%"  layout="horizontal"  sepspacing="10" >
					<Label styleclass="Label_Components_UM2" id="MobileNoLabel2"  width="20%" >
						<fmt:message key="User.Management.Mobile.Number"/>
					</Label>
					<Label id="MobileNoLabelCode" styleclass="Check_Box_UM">
						<mba:out value="${COUNTRY_CODE}"/>
					</Label>
					<Input id="MobileNo" styleclass="Input_Style" value="<mba:out value="${ValueObject2.mobile}"/>" maxlength="10" placeholder="<mba:out value="${ValueObject2.mobile}"/>" type="number" width="16%" />						
				</Panel>
		
				<Panel  height="20%"  layout="horizontal"  sepspacing="10" >
					<Label id="EmailIdLabel" styleclass="Label_Components_UM2" width="20%" >
						<fmt:message key="User.Management.Email.ID"/>
					</Label>
					<Input id="EmailId" styleclass="Input_Style" value="<mba:out value="${ValueObject2.email}"/>" maxlength="255" placeholder="<mba:out value="${ValueObject2.email}"/>" type="text" width="20%" />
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