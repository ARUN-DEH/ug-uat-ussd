<%@ include file="CommonInclude.jsp" %>
<ExistingEBConfirmation>
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Welcome to Finacle Mobile Banking</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<mba:Help/>

			<List>
				<__BACK__>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value>Back</Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
			</List>
		</ComboList>
	</Combo1>

	<mba:set var="channels" value="${INDIVIDUAL_IDS}"/>	
	<mba:choose>
		<mba:when  test="${channels.containsKey('G')}">	
			<ConfrmHeader>
				<Type>Display</Type>
				<Content>User is already registered to Mobile Banking channel. Please click below to login with your credentials.</Content>
				<Style>Bodytext</Style>
			</ConfrmHeader>
		
			<c:set var="buildtype" value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
			<CancelRq>
				<Type>Button</Type>
				<DisplayType>Button</DisplayType>
				<Value>Go to Login page</Value>
				<Style>selectButton</Style>
				<mba:choose>
					<mba:when test="${buildtype eq 'Pwd'}">
						<OnClick>SignOnRetRq_Pwd</OnClick>			
					</mba:when>
					<mba:otherwise>
						<OnClick>SignOnRetRq_OTP</OnClick>			
					</mba:otherwise>  
			    </mba:choose>   
		 	</CancelRq>
		</mba:when>

		<mba:otherwise>
			<ConfrmHeader>
				<Type>Display</Type>
				<Content>You are trying to Enroll for Mobile Banking Channel. Do you want to Continue?</Content>
				<Style>Bodytext</Style>
			</ConfrmHeader>
		
			<BtnYes>
				<Type>Button</Type>
				<DisplayType>Submit</DisplayType>
				<Value>Yes</Value>
				<Style>selectButton</Style>
			</BtnYes>
		
			<c:set var="buildtype" value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
			<CancelRq>
				<Type>Button</Type>
				<DisplayType>Button</DisplayType>
				<Value>No</Value>
				<Style>selectButton</Style>
				<mba:choose>
					<mba:when test="${buildtype eq 'Pwd'}">
						<OnClick>SignOnRetRq_Pwd</OnClick>			
					</mba:when>
					<mba:otherwise>
						<OnClick>SignOnRetRq_OTP</OnClick>			
					</mba:otherwise>  
			    </mba:choose>   
		 	</CancelRq>
		</mba:otherwise>
	</mba:choose>

	<helpPage>
		<Type>HiddenDisplay</Type>
		<Content>ExistingEBConfirmation</Content>
	</helpPage>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</ExistingEBConfirmation>
