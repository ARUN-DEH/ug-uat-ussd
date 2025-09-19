<%@ include file="AB_IncludeImports.jsp"%>
<AB_MyProfileEditMyProfile_TxnAllowed>	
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
		<Content><fmt:message key="MyProfile.Edit.My.Profile"/></Content>
	</Label>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	</Line1>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionMainDiv</Style>
	</SampleDivStart>
	<%@ include file="AB_MyProfileEditMyProfile_step2.jsp"%>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionBar allowedTxnsTxnBar</Style>
	</SampleDivStart>
	<%@ include file="AB_Error.jsp"%>
	
	<UserMgmtRegister_Heading>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<UserMgmt_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="User.Management.Allowed.Transactions"/></Content>
						<Style>txnBarHeaderStyle</Style>
					</UserMgmt_lbl>
				</List>
			</ComboList>
		</UserMgmtRegister_Heading>
		
		<LineBreak>
			<Type>LineBreak</Type>
		</LineBreak>
		
		<mba:forEach items="${ValueObject2.allocatedTxnsVOList}" var="selectedallocatedTxns">
			<AllowedTransactions>
				<Type>StructuredCombo</Type>
					<ComboList>
					<List>
						<AllowedTransaction>
							<Type>Display</Type>
							<Content><mba:out value="${selectedallocatedTxns.description}"/></Content>
						</AllowedTransaction>
					</List>
				</ComboList>	
			</AllowedTransactions>
			</mba:forEach>	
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
				<mba:choose>
					<mba:when test="${DEVICE_ENABLED ne 'N'}">
						<Continue>
							<Type>Button</Type>
							<DisplayType>Submit</DisplayType>
							<Value><fmt:message key="Button.Continue"/></Value>
							<Style>continueButton</Style>
						</Continue>
					</mba:when>
					<mba:otherwise>
						<DeviceDisabled>
							<Type>Button</Type>
							<DisplayType>Submit</DisplayType>
							<Value><fmt:message key="Button.Continue"/></Value>
							<Style>continueButton</Style>
						</DeviceDisabled>
					</mba:otherwise>
				</mba:choose>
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
</AB_MyProfileEditMyProfile_TxnAllowed>