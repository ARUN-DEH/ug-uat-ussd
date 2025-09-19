<%@ include file="AB_IncludeImports.jsp"%>
<AB_UserMgmtModify_BasicInfo>	
<mba:set var="title"><fmt:message key='HomePage.Agent.Management'/></mba:set>
    	<jsp:include page="AB_Header.jsp" >
    		<jsp:param name="title" value="${title}"/>
    		<jsp:param name="isSubMenu" value="N" />
		</jsp:include>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionsubMenuHeader</Style>
	</SampleDivStart>		
	<Label>
		<Type>Display</Type>
		<Content><fmt:message key="User.Management.Modify"/></Content>
	</Label>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	</Line1>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionMainDiv</Style>
	</SampleDivStart>
	<%@ include file="AB_UserMgmt_BreadCrumb_Step1.jsp"%>
	<%@ include file="AB_Error.jsp"%>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleColumnMainDiv</Style>
	</SampleDivStart>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleColumnDiv reg</Style>
	</SampleDivStart>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleTransactionBar</Style>
	</SampleDivStart>
	
	 <UserID_Combo>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<UID_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="User.Management.UserID"/></Content>
					</UID_lbl>
					
				<FirstName>
						<Type>Display</Type>
						<Content><mba:out value="${ValueObject2.agentUserId}"/></Content>
					</FirstName>
					
				</List>
			</ComboList>
		</UserID_Combo> 
		
		
		
	
	<FirstName_Combo>
		<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<UID_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="User.Management.First.Name"/></Content>
					</UID_lbl>
					<FirstName>
						<Type>Text</Type>
						<Size>56</Size>
						<mba:set var="firstName"><mbaParams:value key="FirstName"/></mba:set>
						<mba:set var="lastName"><mbaParams:value key="LastName"/></mba:set>
						<mba:set var="role"><mbaParams:value key="RoleOfUser"/></mba:set>
						<mba:set var="idType"><mbaParams:value key="IdentityType"/></mba:set>
						<mba:set var="identityNo"><mbaParams:value key="IdentityNumber"/></mba:set>
						<mba:set var="emailId"><mbaParams:value key="EmailId"/></mba:set>
						<mba:set var="mobileNo"><mbaParams:value key="MobileNo"/></mba:set>
						
						
						<mba:set var="pagename"><mbaParams:value key="page_name"/></mba:set>
						<mba:set var="event"><mbaParams:value key="eventExecuted"/></mba:set>
						
						<mba:choose>
							<mba:when test="${firstName ne ''}">
							<Value><mba:out value="${firstName}"/></Value>
							</mba:when>
							<mba:when test="${(pagename eq 'AB_UserMgmtModify_BasicInfo') && (event eq 'Continue')}" >
							<Value></Value>
							</mba:when>
							<mba:otherwise>
							<Value><mba:out value="${ValueObject2.firstName}"/></Value>
							</mba:otherwise>
						</mba:choose>
					</FirstName>
				</List>
			</ComboList>
		</FirstName_Combo>
		
		<LastName_Combo>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<UID_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="User.Management.Last.Name"/></Content>
					</UID_lbl>
					<LastName>
						<Type>Text</Type>
						<Size>56</Size>
						<mba:set var="lastName"><mbaParams:value key="LastName"/></mba:set>
						<mba:choose>
							<mba:when test="${lastName ne ''}">
							<Value><mba:out value="${lastName}"/></Value>
							</mba:when>
							<mba:when test="${(pagename eq 'AB_UserMgmtModify_BasicInfo') && (event eq 'Continue')}" >
							<Value></Value>
							</mba:when>
							<mba:otherwise>
							<Value><mba:out value="${ValueObject2.lastName}"/></Value>
							</mba:otherwise>
						</mba:choose>
					</LastName>
				</List>
			</ComboList>
		</LastName_Combo>
		 
		<RoleOfUser_Combo>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<RoleOfUser_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="User.Management.Role.User"/></Content>
					</RoleOfUser_lbl>
					<RoleOfUser>
						<Type>Options</Type>
						<Rqd>False</Rqd>
						<Options>
							<Option>
								<Content><fmt:message key="Select.Select"/></Content>
								<Value>-1</Value>
								<Selected>1</Selected>
							</Option>
							<mba:set var="role"><mbaParams:value key="RoleOfUser"/></mba:set>
							<mba:forEach items="${ValueObject5}" var="roles">
	                			<Option>
									<Content><mba:out value="${roles.id}"/></Content>
									<Value><mba:out value="${roles.id}"/></Value>
									<mba:choose>
										<mba:when test="${role ne '' && role eq roles.id}">
												<Selected>1</Selected>
										</mba:when>
										<mba:when test="${roles.id eq ValueObject2.role}">
												<Selected>1</Selected>
										</mba:when>
									</mba:choose>
								</Option>
	                		 </mba:forEach>	
						</Options>
					</RoleOfUser>
				</List>
			</ComboList>
		</RoleOfUser_Combo> 
		
		<IdentityType_Combo>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<IdentityType_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="User.Management.Identity.Type"/></Content>
					</IdentityType_lbl>
					<IdentityType>
						<Type>Options</Type>
						<Rqd>False</Rqd>
						<Options>
							<Option>
								<Content><fmt:message key="Select.Select"/></Content>
								<Value>-1</Value>
								<Selected>1</Selected>
							</Option>
							<mba:set var="idType"><mbaParams:value key="IdentityType"/></mba:set>
							<mba:forEach items="${ValueObject8}" var="uidt">
	                			<mba:set var="uidtype"><mbaParams:value key="IdentityType"/></mba:set>
	                			<Option>
									<Content><mba:out value="${uidt.description}"/></Content>
									<Value><mba:out value="${uidt.name}"/></Value>
									<mba:choose>
										<mba:when test="${idType ne '' && role eq uidt.name}">
												<Selected>1</Selected>
										</mba:when>
										<mba:when test="${uidt.name eq ValueObject2.identityType}">
												<Selected>1</Selected>
										</mba:when>
									</mba:choose>
								</Option>
	                		 </mba:forEach>	
						</Options>
					</IdentityType>
				</List>
			</ComboList>
		</IdentityType_Combo>
			<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleColumnDiv reg</Style>
	</SampleDivStart>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleTransactionBar</Style>
	</SampleDivStart>
	<IdentityNumber_Combo>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<IdentityNumber_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="User.Management.Identity.Number"/></Content>
					</IdentityNumber_lbl>
					<IdentityNumber>
						<Type>Text</Type>
						<Size>25</Size>
						<mba:set var="identityNo"><mbaParams:value key="IdentityNumber"/></mba:set>
						<mba:choose>
							<mba:when test="${identityNo ne ''}">
							<Value><mba:out value="${identityNo}"/></Value>
							</mba:when>
						<mba:when test="${(pagename eq 'AB_UserMgmtModify_BasicInfo') && (event eq 'Continue')}" >
							<Value></Value>
							</mba:when>
							<mba:otherwise>
							<Value><mba:out value="${ValueObject2.identityNo}"/></Value>
							</mba:otherwise>
						</mba:choose>
					</IdentityNumber>
				</List>
			</ComboList>
		</IdentityNumber_Combo>
		
		<EmailId_Combo>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<EmailId_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="User.Management.Email.ID"/></Content>
					</EmailId_lbl>
					<EmailId>
						<Type>Text</Type>
						<Size>255</Size>
						<mba:set var="emailId"><mbaParams:value key="EmailId"/></mba:set>
						<mba:choose>
							<mba:when test="${emailId ne ''}">
							<Value><mba:out value="${emailId}"/></Value>
							</mba:when>
							<mba:when test="${(pagename eq 'AB_UserMgmtModify_BasicInfo') && (event eq 'Continue')}" >
							<Value></Value>
							</mba:when>
							<mba:otherwise>
							<Value><mba:out value="${ValueObject2.email}"/></Value>
							</mba:otherwise>
						</mba:choose>
					</EmailId>
				</List>
			</ComboList>
		</EmailId_Combo>
	
		<MobileNo_Combo>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<UID_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="User.Management.Mobile.Number"/></Content>
					</UID_lbl>
						
					<MobileNo>
						<Type>Number</Type>
						<mba:set var="mobileNo"><mbaParams:value key="MobileNo"/></mba:set>
						<mba:choose>
							<mba:when test="${mobileNo ne ''}">
							<Value><mba:out value="${mobileNo}"/></Value>
							</mba:when>
							<mba:when test="${(pagename eq 'AB_UserMgmtModify_BasicInfo') && (event eq 'Continue')}" >
							<%-- <mba:when test="${(mobileNo eq '') && (firstName ne '') && (role ne '') && (idType ne '') && (identityNo ne '') && (emailId ne '') && (emailId ne '')}"> --%>
							<Value></Value>
							</mba:when>
							<mba:otherwise>
							<Value><mba:out value="${ValueObject2.mobile}"/></Value>
							</mba:otherwise>
						</mba:choose>
						<Size>10</Size>
					</MobileNo>
				</List>
			</ComboList>
		</MobileNo_Combo>
		
		<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>clearBoth</Style>
	</SampleDivStart>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonsDiv</Style>
	</SampleDivStart>
		
		<ButtonPanel1>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
				<Back>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value><fmt:message key="Button.Back"/></Value>
					<ValidationEnabled>False</ValidationEnabled> 
					<Style>continueButton</Style>
				</Back>
				<Continue>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value><fmt:message key="Button.Continue"/></Value>
					<Style>continueButton</Style>
				</Continue>
				<Cancel>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value><fmt:message key="Button.Cancel"/></Value>
					<Style>cancelButton</Style>
				</Cancel>
				</List>
			</ComboList>
		</ButtonPanel1>
		<Line1>
			<Type>DIVEnd</Type>
			<Value>Line1</Value>
			<Style></Style>
		</Line1>
		<Line1>
			<Type>DIVEnd</Type>
			<Value>Line1</Value>
			<Style></Style>
		</Line1>
<mba:mbparam/>
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
</AB_UserMgmtModify_BasicInfo>