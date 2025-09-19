
				<Panel  id="RegisterLeftDetailPanel"  vscrollable="true" showscrollbar="true" sepspacing="10" layout="vertical" styleclass="Migration_T19">

					<Panel layout="horizontal" styleclass="Migration_CD7">
						<Label styleclass="Label_HeaderComponents" valign="middle" halign="left" id="BasicInfoHeaderLabel2">
							<fmt:message key="User.Management.Basic.Information"/>
						</Label>
					</Panel>

					<Panel layout="horizontal" sepspacing="10" styleclass="Migration_CD7">
						<Label id="ParentIdLabel" styleclass="Label_Components">
							<fmt:message key="User.Management.UserID"/>
						</Label>
						<Label styleclass="Label_Components" id="ParentIdValue">
							<mba:out value="${ValueObject2.agentUserId}"/>
						</Label>
					</Panel>

					<Panel layout="horizontal" sepspacing="10" styleclass="Migration_CD7">
						<Label id="FirstNameLabel" styleclass="Label_Components">
							<fmt:message key="User.Management.First.Name"/>
						</Label>
						<Label styleclass="Label_Components" id="FirstNameValue">
							<mba:out value="${ValueObject2.firstName}"/>
						</Label>
					</Panel>

					<Panel layout="horizontal" sepspacing="10" styleclass="Migration_CD7">
						<Label styleclass="Label_Components" id="LastNameLabel">
							<fmt:message key="User.Management.Last.Name"/>
						</Label>
						<Label styleclass="Label_Components" id="LastNameValue">
							<mba:out value="${ValueObject2.lastName}"/>
						</Label>
					</Panel>

					<Panel layout="horizontal" sepspacing="10" styleclass="Migration_CD7">
						<Label styleclass="Label_Components" id="RoleOfUserLabel">
							<fmt:message key="User.Management.Role.User"/>
						</Label>
						<Label styleclass="Label_Components" id="RoleOfUserValue">
							<mba:out value="${ValueObject2.role}"/>
						</Label>
					</Panel>
					<Panel layout="horizontal" sepspacing="10" styleclass="Migration_CD7">
						<Label styleclass="Label_Components" id="IdentityTypeLabel">
							<fmt:message key="User.Management.Identity.Type"/>
						</Label>
						
						<mba:set var="idType"><mba:out value="${ValueObject2.identityType}"/></mba:set>
					<mba:forEach items="${ValueObject8}" var="uidt">
					<%-- <mba:if test="${uidt.name eq idType}"> --%>
					<mba:if test="${uidt.name eq idType}">
					<Label styleclass="Label_Components" id="IdentityTypeValue">
							<mba:out value="${uidt.description}"/>
						</Label>				
					</mba:if>
				
						</mba:forEach>		
						
						
						
					</Panel>
					<Panel layout="horizontal" sepspacing="10" styleclass="Migration_CD7">
						<Label styleclass="Label_Components" id="IdentityNumberLabel">
							<fmt:message key="User.Management.Identity.Number"/>
						</Label>
						<Label styleclass="Label_Components" id="IdentityNumberValue">
							<mba:out value="${ValueObject2.identityNo}"/>
						</Label>
					</Panel>
					<Panel layout="horizontal" sepspacing="10" styleclass="Migration_CD7">
						<Label styleclass="Label_Components" id="MobileNoLabel">
							<fmt:message key="User.Management.Mobile.Number"/>
						</Label>
						<Label id="MobileNoLabelCode" styleclass="Label_Components_one">
							<mba:out value="${COUNTRY_CODE}"/>
						</Label>
						<Label styleclass="Label_Components_Two" id="MobileNoValue">
							<mba:out value="${ValueObject2.mobile}"/>
						</Label>
					</Panel>
					<Panel layout="horizontal" sepspacing="10" styleclass="Migration_CD7">
						<Label styleclass="Label_Components" id="EmailIdLabel">
							<fmt:message key="User.Management.Email.ID"/>
						</Label>
						<Label styleclass="Label_Components" id="EmailIdValue">
							<mba:out value="${ValueObject2.email}"/>
						</Label>
					</Panel>
				</Panel>

				<Panel  id="RegisterRightPanel"  vscrollable="true" showscrollbar="true" sepspacing="10"  layout="vertical" styleclass="Migration_U76" >
				
					<Panel layout="horizontal" styleclass="Migration_CD7">
						<Label id="CnfmTransaction2" styleclass="Label_HeaderComponents" valign="middle" halign="right">
							<fmt:message key="User.Management.Allowed.Transactions"/>
						</Label>
					</Panel>
					<mba:forEach items="${ValueObject2.allocatedTxnsVOList}" var="device">
						
						<Panel layout="horizontal" sepspacing="10" styleclass="Migration_CD7">
							<Label id="UM_DescriptionValue" styleclass="Label_Components">
								<mba:out value="${device.description}"/>                
							</Label>
						</Panel>
	
					</mba:forEach>
					<mba:if test="${DEVICE_ENABLED ne 'N'}">
						<Panel layout="horizontal" sepspacing="10" styleclass="Migration_CD7">
							<Label styleclass="Label_Components" id="UM_EnablerDetailsLabel">
								<fmt:message key="User.Management.Enabler.Details"/>
							</Label>
						</Panel>
						<mba:forEach items="${ValueObject3}" var="agentdevice">
						
							<Panel layout="horizontal" sepspacing="10" styleclass="Migration_CD7">
								<Label styleclass="Label_Components" id="UM_DeviceIdLabel" >
									<mba:out value="${agentdevice.deviceType}"/>                
								</Label>
								<Label styleclass="Migration_U39" id="UM_DeviceIdValue" >
									<mba:out value="${agentdevice.deviceId}"/>
								</Label>
							</Panel>
		
						</mba:forEach>
					</mba:if>
					
				</Panel>
