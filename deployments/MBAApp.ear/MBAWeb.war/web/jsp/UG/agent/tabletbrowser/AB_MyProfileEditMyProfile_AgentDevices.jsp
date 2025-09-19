<%@ include file="AB_IncludeImports.jsp"%>
<AB_MyProfileEditMyProfile_AgentDevices>
	<mba:set var="title"><fmt:message key='HomePage.My.Profile'/></mba:set>
    	<jsp:include page="AB_Header.jsp" >
    		<jsp:param name="title" value="${title}"/>
    		<jsp:param name="isSubMenu" value="N" />
		</jsp:include>
	<Label>
	<Type>Display</Type>
	<Content><fmt:message key="UserMgmt.Register"/></Content>
	<Style>transactionsubMenuHeader</Style>
	</Label>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Value></Value>
		<Style>headerpanel</Style>
	</SampleDivStart>
	
	<%@ include file="AB_MyProfileEditMyProfile_step3.jsp"%>
	<%@ include file="AB_Error.jsp"%>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Value></Value>
		<Style>transactionBar</Style>
	</SampleDivStart>
		
		<EditMyProfile_Heading>
			<Type>Combo</Type>
			<ComboList>
				<List>
					<UserMgmt_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="UserMgmtRegister.Enabler.Type"/></Content>
						<Style>labelField</Style>
					</UserMgmt_lbl>
					<UserMgmt_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="UserMgmtRegister.Device.ID"/></Content>
						<Style>labelField</Style>
					</UserMgmt_lbl>
				</List>
			</ComboList>
		</EditMyProfile_Heading>
		
		<LineBreak>
			<Type>LineBreak</Type>
		</LineBreak>
			
			
		<mba:forEach items="${ValueObject3}" var="details">
			<EditMyProfileDetails>
				<Type>Combo</Type>
				<ComboList>
					<List>
						<EnablerDetails_CheckBox> 
							<Type word-wrap="True">CheckBox</Type> 
							<DisplayStyle>C</DisplayStyle>
							<DisplayType>FilteredList</DisplayType> 
							<InputFieldStyle>StyleClass</InputFieldStyle>
							<MandatoryFieldStyle>clsMandatory</MandatoryFieldStyle> <Cell1Width>30</Cell1Width>
							<Cell2Width>100</Cell2Width> 
							<Options>
								<Option>
									<Content><mba:out value="${details.deviceType}"/><mba:out value="${details.deviceId}"/></Content>
									<Value><mba:out value="${details.deviceId}"/></Value>
									<Checked>0</Checked>
								</Option>
							</Options>
							<Style>labelField</Style>
							<BlockStyle>
							</BlockStyle> 
						</EnablerDetails_CheckBox>
					</List>
				</ComboList>
			</EditMyProfileDetails>
		</mba:forEach>
		
		<LineBreak>
			<Type>LineBreak</Type>
		</LineBreak>
	
			<Line1>
			<Type>DIVEnd</Type>
			<Value>Line1</Value>
			<Style></Style>
		</Line1>

		<ButtonPanel1>
			<Type>Combo</Type>
			<Style>buttonBar</Style>
			<ComboList>
				<List>
				<Continue>
					<Type>Button</Type>
					<Value><fmt:message key="Button.Continue"/></Value>
					<Style>AB_selectButton</Style>
				</Continue>
				<Cancel>
					<Type>Button</Type>
					<Value><fmt:message key="Button.Cancel"/></Value>
					<Style>AB_cancelButton</Style>
				</Cancel>
				</List>
			</ComboList>
		</ButtonPanel1>
		
			<Line1>
			<Type>DIVEnd</Type>
			<Value>Line1</Value>
			<Style></Style>
		</Line1>
	
		
	
<mba:mbparam/>
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
</AB_MyProfileEditMyProfile_AgentDevices>