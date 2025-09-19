<%@ include file="AB_IncludeImports.jsp"%>
<AB_UserMgmtModify_Cnfm>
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
	<%@ include file="AB_UserMgmt_BreadCrumb_Step4.jsp"%>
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
		
		<UserId_Combo>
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
	</UserId_Combo>
	
	<FirstName_Combo>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<FirstName_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="User.Management.First.Name"/></Content>
				</FirstName_lbl>
				<FirstName_txt2>
					<Type>Display</Type>
					<Content><mbaParams:value key="FirstName"/></Content>	
				</FirstName_txt2>
			</List>
		</ComboList>
	</FirstName_Combo>
		
	<LastName_Combo>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<LastName_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="User.Management.Last.Name"/></Content>
				</LastName_lbl>
				<LastName_txt2>
					<Type>Display</Type>
					<Content><mbaParams:value key="LastName"/></Content>
				</LastName_txt2>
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
				<RoleOfUser_txt2>
					<Type>Display</Type>
					<Content><mbaParams:value key="RoleOfUser"/></Content>
				</RoleOfUser_txt2>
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
				<IdentityType_txt2>
					<Type>Display</Type>
					<Content><mbaParams:value key="IdentityType"/></Content>
				</IdentityType_txt2>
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
					 <mba:set var="idType"><mbaParams:value key="IdentityType"/></mba:set>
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
	
	<IdentityNumber_Combo>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<IdentityNumber_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="User.Management.Identity.Number"/></Content>
				</IdentityNumber_lbl>
				<IdentityNumber_txt2>
					<Type>Display</Type>
					<Content><mbaParams:value key="IdentityNumber"/></Content>
				</IdentityNumber_txt2>
			</List>
		</ComboList>
	</IdentityNumber_Combo>

	<MobileNumber_Combo>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<MobileNumber_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="User.Management.Mobile.Number"/></Content>
				</MobileNumber_lbl>
				<MobileNumber_txt2>
					<Type>Display</Type>
					<Content><mbaParams:value key="MobileNo"/></Content>
				</MobileNumber_txt2>
			</List>
		</ComboList>
	</MobileNumber_Combo>

	<EmailId_Combo>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<EmailId_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="User.Management.Email.ID"/></Content>
				</EmailId_lbl>
				<EmailId_txt2>
					<Type>Display</Type>
					<Content><mbaParams:value key="EmailId"/></Content>
				</EmailId_txt2>
			</List>
		</ComboList>
	</EmailId_Combo>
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
	<mba:set var="selected"><mbaParams:value key="AllowedTransactions"/></mba:set>
	<mba:forEach items="${ValueObject4}" var="allocatedTxns">
		<mba:forEach items="${selected}" var="selectedallocatedTxns">
				<mba:if test= '${allocatedTxns.optionId eq selectedallocatedTxns}'>
				<AllowedTransaction_List>
					<Type>StructuredCombo</Type>
					<ComboList>
						<List>
							<CashDeposit_lbl>
								<Type>Display</Type>
								<Content><mba:out value="${allocatedTxns.description}"/></Content>
							</CashDeposit_lbl>
						</List>
					</ComboList>
				</AllowedTransaction_List>
				</mba:if>
		</mba:forEach>
	</mba:forEach>
	
	
	<mba:if test="${DEVICE_ENABLED ne 'N'}">
	<EnablerDetails>
		<Type>Display</Type>
		<Content><fmt:message key="User.Management.Enabler.Type"/></Content>
		<Style>txnBarHeaderStyle</Style>
	</EnablerDetails>
	<LineBreak>
			<Type>LineBreak</Type>
	</LineBreak>
	<mba:forEach items="${ValueObject3}" var="details">
		<mba:set var="selected"><mbaParams:value key="EnablerDetails_CheckBox"/></mba:set>
			<mba:forEach items="${selected}" var="selecteddetails">
				<mba:if test= '${details.deviceId eq selecteddetails}'>
			<EnablerDetails_List>
				<Type>StructuredCombo</Type>
				<ComboList>
					<List>
						<EnablerDetails_List_lbl>
							<Type>Display</Type>
							<Content><mba:out value="${details.deviceType}"/><mba:out value="${details.deviceId}"/></Content>
						</EnablerDetails_List_lbl>
					</List>
				</ComboList>
			</EnablerDetails_List>
			</mba:if>
		</mba:forEach>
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
	
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonsDiv</Style>
	</SampleDivStart>
	<ButtonPanel>
		<Type>StructuredCombo</Type>
			<ComboList>
				<List>
				<mba:choose>
					<mba:when test="${DEVICE_ENABLED ne 'N'}">
						<Back>
							<Type>Button</Type>
							<DisplayType>Submit</DisplayType>
							<Value><fmt:message key="Button.Back"/></Value>
							<ValidationEnabled>False</ValidationEnabled> 
							<Style>continueButton</Style>
						</Back>
					</mba:when>
					<mba:otherwise>
						<DeviceDisabled>
							<Type>Button</Type>
							<DisplayType>Submit</DisplayType>
							<Value><fmt:message key="Button.Back"/></Value>
							<ValidationEnabled>False</ValidationEnabled> 
							<Style>continueButton</Style>
						</DeviceDisabled>
					</mba:otherwise>
				</mba:choose>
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
	</ButtonPanel>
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
</AB_UserMgmtModify_Cnfm>