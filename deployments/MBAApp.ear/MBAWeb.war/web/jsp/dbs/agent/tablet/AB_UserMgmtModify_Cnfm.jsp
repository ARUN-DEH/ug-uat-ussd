<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_UserMgmtModify_Cnfm" stylesheet="AB_android_tablet_styles"  bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="HomePage.Agent.Management"/></mba:set>
	<jsp:include page="AB_Header.jsp" >
		<jsp:param name="title" value="${title}"/>
	</jsp:include>

	<Panel id="UserMgmtModifyCnfmPanel" styleclass="PanelStyle_UM" sepspacing="0" >

		<Label styleclass="HeaderLabel" id="ManagementModifyLabel112" sepspacing="0">
			<fmt:message key="User.Management.Modify"/>
		</Label>

		<Panel id="RegisterCnfmPanel" sepspacing="0" styleclass="TransactionPanelStyle">
		
			<Panel id="Register_BreadCrumb_Step4"  styleclass="TransactionPanelStyle_UM_nav">
				<mba:choose>
					<mba:when test="${DEVICE_ENABLED ne 'N'}">
						<Image id="Headerimage1" top="3%" halign="left" imagesrc="am_step5_4.png"  umeenabled="false" />
					</mba:when>
					<mba:otherwise>
						<Image id="Headerimage1" top="3%" left="8%" halign="left" imagesrc="am_step4_3.png"  umeenabled="false" />
					</mba:otherwise>
				</mba:choose>
			</Panel>
			
				<Panel id="error">
			<%@ include file="AB_Error.jsp"%>
			</Panel>   	
		
			<Panel halign="center"  id="ModifyCnfmHeaderPanel" top="22%" sepspacing="0" styleclass="form_details_useragent">
	
				<Panel id="RegisterLeftDetailPanel" height="300" vscrollable="true" showscrollbar="true" sepspacing="10" layout="vertical" width="50%">

					<Panel layout="horizontal" height="30">
						<Label styleclass="Label_HeaderComponents" valign="middle" halign="left" id="BasicInfoHeaderLabel2">
							<fmt:message key="User.Management.Basic.Information"/>
						</Label>
					</Panel>

					<Panel layout="horizontal" sepspacing="10" height="30">
						<Label id="UserIdLabel" styleclass="Label_Components_Bluecash">
							<fmt:message key="User.Management.UserID"/>
						</Label>
						<Label id="UserIdValue" styleclass="Label_Components">
							<mba:out value="${ValueObject2.agentUserId}"/>
						</Label>
					</Panel>

					<Panel layout="horizontal" sepspacing="10" height="30" styleclass="Migration_Scroll">	
						<Label styleclass="Label_Components_Bluecash" id="CnfmFirstNameLabel2">
							<fmt:message key="User.Management.First.Name"/>
						</Label>
						<Label styleclass="Label_Components" id="CnfmFirstNameValue2">
							<mbaParams:value key="FirstName"/>
						</Label>
					</Panel>
					<Panel layout="horizontal" sepspacing="10" height="30" styleclass="Migration_Scroll">
						<Label styleclass="Label_Components_Bluecash" id="CnfmLastNameLabel2">
							<fmt:message key="User.Management.Last.Name"/>
						</Label>
						<Label styleclass="Label_Components" id="CnfmLastNameValue2">
							<mbaParams:value key="LastName"/>
						</Label>
					</Panel>
					<Panel layout="horizontal" sepspacing="10" height="30">
						<Label styleclass="Label_Components_Bluecash" id="CnfmRoleLabel2">
							<fmt:message key="User.Management.Role.User"/>
						</Label>
						<Label styleclass="Label_Components" id="CnfmRoleValue2">
							<mbaParams:value key="RoleOfUser"/>
						</Label>
					</Panel>
					<Panel layout="horizontal" sepspacing="10" height="30">
						<Label styleclass="Label_Components_Bluecash" id="CnfmIdTypeLabel2">
							<fmt:message key="User.Management.Identity.Type"/>
						</Label>
						
							
							<mba:set var="idType"><mbaParams:value key="IdentityType"/></mba:set>
					<mba:forEach items="${ValueObject8}" var="uidt">
					<%-- <mba:if test="${uidt.name eq idType}"> --%>
					<mba:if test="${uidt.name eq idType}">
					<Label styleclass="Label_Components" id="IdentityTypeValue">
							<mba:out value="${uidt.description}"/>
						</Label>				
					</mba:if>
				
						</mba:forEach>
					
					</Panel>
					<Panel layout="horizontal" sepspacing="10" height="30">
						<Label styleclass="Label_Components" id="CnfmIdNoLabel2">
							<fmt:message key="User.Management.Identity.Number"/>
						</Label>
						<Label styleclass="Label_Components" id="CnfmIdNoValue2">
							<mbaParams:value key="IdentityNumber"/>
						</Label>
					</Panel>
					<Panel layout="horizontal" sepspacing="10" height="30">
						<Label styleclass="Label_Components_Bluecash" id="CnfmMobileNoLabel2">
							<fmt:message key="User.Management.Mobile.Number"/>
						</Label>
						<Label id="MobileNoLabelCode" styleclass="Label_Components_one">
							<mba:out value="${COUNTRY_CODE}"/>
						</Label>
						<Label styleclass="Label_Components_Two" id="CnfmMobileNoValue2">
							<mbaParams:value key="MobileNo"/>
						</Label>
					</Panel>
					<Panel layout="horizontal" sepspacing="10" height="30" styleclass="Migration_Scroll">
						<Label styleclass="Label_Components_Bluecash" id="CnfmEmailIdLabel2">
							<fmt:message key="User.Management.Email.ID"/>
						</Label>
						<Label styleclass="Label_Components" id="CnfmEmailIdValue2">
							<mbaParams:value key="EmailId"/>
						</Label>
					</Panel>
				</Panel>	
	
				<Panel  id="RegisterRightPanel" height="300" vscrollable="true" showscrollbar="true" sepspacing="10" left="50%" layout="vertical" width="50%">
					<Panel layout="horizontal" height="30">
						<Label id="CnfmTransaction2" styleclass="Label_HeaderComponents" valign="middle" halign="right">
							<fmt:message key="User.Management.Allowed.Transactions"/>
						</Label>
					</Panel>
					
					<mba:set var="selected"><mbaParams:value key="AllowedTransactions"/></mba:set>
					<mba:forEach items="${ValueObject4}" var="allocatedTxns">
						<mba:forEach items="${selected}" var="selectedallocatedTxns">
							<mba:if test= '${allocatedTxns.optionId eq selectedallocatedTxns}'>
								<Panel layout="horizontal" sepspacing="10" height="30">
									<Label styleclass="Label_Components" id="CnfmDescription2">
										<mba:out value="${allocatedTxns.description}"/>
									</Label>
								</Panel>
							</mba:if>
						</mba:forEach>
					</mba:forEach>
					<mba:if test="${DEVICE_ENABLED ne 'N'}">
						<Panel layout="horizontal" sepspacing="10" height="30">
							<Label id="HeaderLabel112" styleclass="Label_Components">
								<fmt:message key="User.Management.Enabler.Type"/>
							</Label>
						</Panel>
		
						<mba:set var="agentselected"><mbaParams:value key="EnablerDetails"/></mba:set>
						<mba:forEach items="${ValueObject3}" var="agentdevice">
							<mba:forEach items="${agentselected}" var="selectedEnablerDetails">
								<mba:if test= '${agentdevice.deviceId eq selectedEnablerDetails}'>
									<Panel height="15%" layout="horizontal" sepspacing="10" >
										<Label styleclass="Label_Components" id="HeaderLabel112"  width="30%">
											<mba:out value="${agentdevice.deviceType}"/>
										</Label>
										<Label styleclass="Label_Components" id="HeaderLabel112"  width="50%">
											<mba:out value="${agentdevice.deviceId}"/>
										</Label>
									</Panel>
								</mba:if>
							</mba:forEach>
						</mba:forEach>
					</mba:if>
				</Panel>
			</Panel>

			<Panel layout="horizontal" id="Button_Panel" left="28%" top="85%"  sepspacing="12"  >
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