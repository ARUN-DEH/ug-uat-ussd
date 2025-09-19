				<Panel  height="15%"  layout="horizontal"  sepspacing="10" >
					<Label styleclass="Label_Components_UM_ED" id="HeaderBacisInfo2" width="50%" >
						<fmt:message key="User.Management.Basic.Information"/>
					</Label>
					<Label styleclass="Label_Components_UM_ED" id="AllowedTransactionsLabel2"  width="25%" >
						<fmt:message key="User.Management.Allowed.Transactions"/>
					</Label>
				</Panel>

				<Panel  height="15%"  layout="horizontal"  sepspacing="10" >
					<Label styleclass="Label_Components_UM2" id="ParentIdLabel2"  width="25%"  >
						<fmt:message key="User.Management.UserID"/>
					</Label>
					<Label styleclass="Check_Box_UM" id="ParentIdValue2"  width="25%" >
						<mba:out value="${ValueObject2.parentId}"/>
					</Label>
				</Panel>

				<Panel  height="15%"  layout="horizontal"  sepspacing="10" >
					<Label styleclass="Label_Components_UM2" id="FirstNameLabel2"  width="25%" >
						<fmt:message key="User.Management.First.Name"/>
					</Label>
					<Label styleclass="Check_Box_UM" id="FirstNameValue2"  width="25%" >
						<mba:out value="${ValueObject2.firstName}"/>
					</Label>
				</Panel>

				<Panel  height="15%"  layout="horizontal"  sepspacing="10" >
					<Label styleclass="Label_Components_UM2" id="LastNameLabel2"  width="25%" >
						<fmt:message key="User.Management.Last.Name"/>
					</Label>
					<Label styleclass="Check_Box_UM" id="LastNameValue2"  width="25%" >
						<mba:out value="${ValueObject2.lastName}"/>
					</Label>
				</Panel>

				<Panel  height="15%"  layout="horizontal"  sepspacing="10" >
					<Label styleclass="Label_Components_UM2" id="RoleOfUserLabel2"  width="25%" >
						<fmt:message key="User.Management.Role.User"/>
					</Label>
					<Label styleclass="Check_Box_UM" id="RoleOfUserValue2"  width="25%" >
						<mba:out value="${ValueObject2.role}"/>
					</Label>
					<Label styleclass="Label_Components_UM_ED" id="EnablerDetailsHeader2"  width="25%" >
						<fmt:message key="User.Management.Enabler.Details"/>
					</Label>
				</Panel>

				<Panel  height="15%"  layout="horizontal"  sepspacing="10" >
					<Label styleclass="Label_Components_UM2" id="IdentityTypeLabel2"  width="25%" >
						<fmt:message key="User.Management.Identity.Type"/>
					</Label>
					<Label styleclass="Check_Box_UM" id="IdentityTypeValue2"  width="25%" >
						<mba:out value="${ValueObject2.identityType}"/>
					</Label>
				</Panel>

				<Panel  height="15%"  layout="horizontal"  sepspacing="10" >
					<Label styleclass="Label_Components_UM2" id="IdentityNumberLabel2" width="25%" >
						<fmt:message key="User.Management.Identity.Number"/>
					</Label>
					<Label styleclass="Check_Box_UM" id="IdentityNumberValue2" width="25%" >
						<mba:out value="${ValueObject2.identityNo}"/>
					</Label>
				</Panel>
			
				<Panel  height="15%"  layout="horizontal"  sepspacing="10" >
					<Label styleclass="Label_Components_UM2" id="MobileNoLabel2" width="25%" >
						<fmt:message key="User.Management.Mobile.Number"/>
					</Label>
					<Label id="MobileNoLabelCode" styleclass="Check_Box_UM">
						<mba:out value="${COUNTRY_CODE}"/>
					</Label>
					<Label styleclass="Check_Box_UM" id="MobileNoValue2"  width="21%" >
						<mbaParams:value key="MobileNo"/>
					</Label>
				</Panel>
				<Panel  height="15%"  layout="horizontal"  sepspacing="10" >
					<Label styleclass="Label_Components_UM2" id="EmailIdLabel2"  width="25%" >
						<fmt:message key="User.Management.Email.ID"/>
					</Label>
					<Label styleclass="Check_Box_UM" id="EmailIdValue2"  width="25%" >
						<mbaParams:value key="EmailId"/>
					</Label>
				</Panel>