<%@ include file="AB_IncludeImports.jsp"%>
<AB_MyProfileViewProfile_BasicInfo>	
		<mba:set var="title"><fmt:message key='HomePage.My.Profile'/></mba:set>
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
		<Content><fmt:message key="MyProfile.View.My.Profile"/></Content>
	</Label>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	</Line1>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionMainDiv</Style>
	</SampleDivStart>
	<%@ include file="AB_MyProfileViewProfile_BreadCrumb_Step1.jsp"%>
	<%@ include file="AB_Error.jsp"%>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleColumnMainDiv</Style>
	</SampleDivStart>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleColumnDiv</Style>
	</SampleDivStart>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleTransactionBar left</Style>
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
						<Content><mba:out value="${sessionScope.AID}"/></Content>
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
						<Type>Display</Type>
						<Content><mba:out value="${ValueObject2.firstName}"/></Content>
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
						<Type>Display</Type>
						<Content><mba:out value="${ValueObject2.lastName}"/></Content>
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
						<Type>Display</Type>
						<Content><mba:out value="${ValueObject2.role}"/></Content>
					</RoleOfUser>
				</List>
			</ComboList>
		</RoleOfUser_Combo> 
		
		
		
		<%-- <IdentityType_Combo>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<IdentityType_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="User.Management.Identity.Type"/></Content>
					</IdentityType_lbl>
					<IdentityType>
						<Type>Display</Type>
						<Content><mba:out value="${ValueObject2.identityType}"/></Content>
					</IdentityType>
				</List>
			</ComboList>
		</IdentityType_Combo> --%>
		
		<IdentityType_Combo>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<IdentityType_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="User.Management.Identity.Type"/></Content>
					</IdentityType_lbl>
					<mba:set var="idType"><mba:out value="${ValueObject2.identityType}"/></mba:set>
					<mba:forEach items="${ValueObject8}" var="uidt">
					<%-- <mba:if test="${uidt.name eq idType}"> --%>
					<mba:if test="${uidt.name eq idType}">
					<IdentityTypeDesc_lbl>
						<Type>Display</Type>
						<Content><mba:out value="${uidt.description}"/></Content>
					</IdentityTypeDesc_lbl>
					
					</mba:if>
				
						</mba:forEach>		
					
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
		<Style>doubleColumnDiv</Style>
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
						<Type>Display</Type>
						<Content><mba:out value="${ValueObject2.identityNo}"/></Content>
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
						<Type>Display</Type>
						<Content><mba:out value="${ValueObject2.email}"/></Content>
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
						<Type>Display</Type>
						<Content><mba:out value="${ValueObject2.mobile}"/></Content>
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
</AB_MyProfileViewProfile_BasicInfo>