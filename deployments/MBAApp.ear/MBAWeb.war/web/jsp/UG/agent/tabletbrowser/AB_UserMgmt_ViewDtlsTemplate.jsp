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
		<Style>doubleTransactionBar</Style>
	</SampleDivStart>
	<BasicInformation>
		<Type>Display</Type>
		<Content><fmt:message key="User.Management.Basic.Information"/></Content>
		<Style>txnBarHeaderStyle</Style>
	</BasicInformation>
	<LineBreak>
			<Type>LineBreak</Type>
	</LineBreak>
	<User_Id>
		<Type>StructuredCombo</Type>
		<ComboList>
		<List>
			<User_Id_lbl>
				<Type>Display</Type>
				<Content><fmt:message key="User.Management.UserID"/></Content>
			</User_Id_lbl>
			<UID_txt>
				<Type>Display</Type>	
				<Content><mba:out value="${ValueObject2.agentUserId}"/></Content>
			</UID_txt>
		</List>
		</ComboList>
	</User_Id>
	
	<FirstName>
		<Type>StructuredCombo</Type>
		<ComboList>
		<List>
			<FirstName_lbl>
				<Type>Display</Type>
				<Content><fmt:message key="User.Management.First.Name"/></Content>
			</FirstName_lbl>
			<FirstName>
				<Type>Display</Type>
				<Content><mba:out value="${ValueObject2.firstName}"/></Content>
			</FirstName>
		</List>
		</ComboList>
	</FirstName>
	
	<LastName>
		<Type>StructuredCombo</Type>
		<ComboList>
		<List>
			<LastName_lbl>
				<Type>Display</Type>
				<Content><fmt:message key="User.Management.Last.Name"/></Content>
			</LastName_lbl>
			<LastName>
				<Type>Display</Type>	
				<Content><mba:out value="${ValueObject2.lastName}"/></Content>
			</LastName>
		</List>
		</ComboList>
	</LastName>
	
	<Role>
		<Type>StructuredCombo</Type>
		<ComboList>
		<List>
			<Role_lbl>
				<Type>Display</Type>
				<Content><fmt:message key="User.Management.Role.User"/></Content>
			</Role_lbl>
			<Role>
				<Type>Display</Type>
				<Content><mba:out value="${ValueObject2.role}"/></Content>	
			</Role>
		</List>
		</ComboList>
	</Role>
	
	<%-- <IDType>
		<Type>StructuredCombo</Type>
		<ComboList>
		<List>
			<IDType_lbl>
				<Type>Display</Type>
				<Content><fmt:message key="User.Management.Identity.Type"/></Content>
			</IDType_lbl>
			<IDType>
				<Type>Display</Type>	
				<Content><mba:out value="${ValueObject2.identityType}"/></Content>	
			</IDType>
		</List>
		</ComboList>
	</IDType>
	 --%>
	 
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
					<%-- <mba:if test="${uidt.name eq ValueObject2.identityType}"> --%>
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
		
		
		
	
	<IDNumber>
		<Type>StructuredCombo</Type>
		<ComboList>
		<List>
			<IDNumber_lbl>
				<Type>Display</Type>
				<Content><fmt:message key="User.Management.Identity.Number"/></Content>
			</IDNumber_lbl>
			<IDNumber>
				<Type>Display</Type>
				<Content><mba:out value="${ValueObject2.identityNo}"/></Content>	
			</IDNumber>
		</List>
		</ComboList>
	</IDNumber>
	
	<MobileNo>
		<Type>StructuredCombo</Type>
		<ComboList>
		<List>
			<MobileNo_lbl>
				<Type>Display</Type>
				<Content><fmt:message key="User.Management.Mobile.Number"/></Content>
			</MobileNo_lbl>
			<MobileNo>
				<Type>Display</Type>
				<Content><mba:out value="${ValueObject2.mobile}"/></Content>	
			</MobileNo>
		</List>
		</ComboList>
	</MobileNo>
	
	<EMailID>
		<Type>StructuredCombo</Type>
		<ComboList>
		<List>
			<EMailID_lbl>
				<Type>Display</Type>
				<Content><fmt:message key="User.Management.Email.ID"/></Content>
			</EMailID_lbl>
			<EMailID>
				<Type>Display</Type>	
				<Content><mba:out value="${ValueObject2.email}"/></Content>	
			</EMailID>
		</List>
		</ComboList>
	</EMailID>
	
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
	
	<AllowedTransaction>
		<Type>Display</Type>
		<Content><fmt:message key="User.Management.Allowed.Transactions"/></Content>
		<Style>txnBarHeaderStyle</Style>
	</AllowedTransaction>
	<LineBreak>
			<Type>LineBreak</Type>
	</LineBreak>
	
	<mba:forEach items="${ValueObject2.allocatedTxnsVOList}" var="trans">
		<AllowedTransValue>
			<Type>StructuredCombo</Type>
			<List>
				<AllowedTransValue_lbl>
					<Type>Display</Type>
					<Content><mba:out value="${trans.description}"/></Content>
				</AllowedTransValue_lbl>				
			</List>
		</AllowedTransValue>
	</mba:forEach>
	<mba:if test="${DEVICE_ENABLED ne 'N'}">
	<TD>
		<Type>StructuredCombo</Type>
		<List>
			<TransDetails_lbl>
				<Type>Display</Type>
				<Content><fmt:message key="User.Management.Enabler.Details"/></Content>
				<Style>txnBarHeaderStyle</Style>
			</TransDetails_lbl>				
		</List>
	</TD>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<mba:forEach items="${ValueObject3}" var="details">
			<EnablerDetails>
				<Type>StructuredCombo</Type>
				<ComboList>
					<List>
						<EnablerDetails_CheckBox> 
							<Type>Display</Type>
							<Content><mba:out value="${details.deviceType}"/><mba:out value="${details.deviceId}"/></Content>
						</EnablerDetails_CheckBox>
					</List>
				</ComboList>
			</EnablerDetails>
	</mba:forEach>
	</mba:if>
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
