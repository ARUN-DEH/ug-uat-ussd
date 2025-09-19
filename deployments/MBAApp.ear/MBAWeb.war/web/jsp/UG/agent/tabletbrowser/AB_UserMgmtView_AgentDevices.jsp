<%@ include file="AB_IncludeImports.jsp"%>
<AB_UserMgmtView_AgentDevices>
<mba:set var="title"><fmt:message key='HomePage.Agent.Management'/></mba:set>
    	<jsp:include page="AB_Header.jsp" >
    		<jsp:param name="title" value="${title}"/>
    		<jsp:param name="isSubMenu" value="N" />
		</jsp:include>
	<Label>
		<Type>Display</Type>
		<Content><fmt:message key="User.Management.View"/></Content>
		<Style>transactionsubMenuHeader</Style>
	</Label>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Value></Value>
		<Style>headerpanel</Style>
	</SampleDivStart>
	
	<%@ include file="AB_UserMgmt_BreadCrumb_Step3.jsp"%>
	<%@ include file="AB_Error.jsp"%>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Value></Value>
		<Style>transactionBar</Style>
	</SampleDivStart>
		
		<UserMgmtRegister_Heading>
			<Type>Combo</Type>
			<ComboList>
				<List>
					<UserMgmt_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="User.Management.Enabler.Type"/></Content>
						<Style>labelField</Style>
					</UserMgmt_lbl>
					<UserMgmt_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="User.Management.Device.ID"/></Content>
						<Style>labelField</Style>
					</UserMgmt_lbl>
				</List>
			</ComboList>
		</UserMgmtRegister_Heading>
		
		<LineBreak>
			<Type>LineBreak</Type>
		</LineBreak>			
			
		<mba:forEach items="${ValueObject3}" var="details">
			<EnablerDetails>
				<Type>Combo</Type>
				<ComboList>
					<List>
						<EnablerDetails_CheckBox> 
							<Type>Display</Type>
							<Content><mba:out value="${details.deviceType}"/><mba:out value="${details.deviceId}"/></Content>
							<Style>labelField</Style>
							<BlockStyle>
							</BlockStyle> 
						</EnablerDetails_CheckBox>
					</List>
				</ComboList>
			</EnablerDetails>
		</mba:forEach>
			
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
				<Ok>
					<Type>Button</Type>
					<Value><fmt:message key="Button.OK"/></Value>
					<Style>AB_selectButton</Style>
				</Ok>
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
</AB_UserMgmtView_AgentDevices>