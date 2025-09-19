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
					<Value></Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
			</List>
		</ComboList>
	</Combo1>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<mba:set var="channels" value="${INDIVIDUAL_IDS}"/>	
	<mba:choose>
		<mba:when  test="${channels.containsKey('T')}">	
			<ConfrmHeader>
				<Type>Display</Type>
				<Content>User is already registered to Mobile Banking channel. Please click below to login with your credentials.</Content>
				<Style>Bodytext</Style>
			</ConfrmHeader>
		
			<LineBreak>
				<Type>LineBreak</Type>
			</LineBreak>
		
			<LineBreak>
				<Type>LineBreak</Type>
			</LineBreak>
		
			<CancelRq>
				<Type>Button</Type>
				<DisplayType>Submit</DisplayType>
				<Value>Go to Login page</Value>
				<Style>selectButton</Style>
			</CancelRq>	
		</mba:when>

		<mba:otherwise>
			<ConfrmHeader>
				<Type>Display</Type>
				<Content>You are trying to Enroll for Mobile Banking Channel. Do you want to Continue?</Content>
				<Style>Bodytext</Style>
			</ConfrmHeader>
		
			<LineBreak>
				<Type>LineBreak</Type>
			</LineBreak>
		
			<LineBreak>
				<Type>LineBreak</Type>
			</LineBreak>
		
			<BtnYes>
				<Type>Button</Type>
				<DisplayType>Submit</DisplayType>
				<Value>Yes</Value>
				<Style>selectButton</Style>
			</BtnYes>
		
			<CancelRq>
				<Type>Button</Type>
				<DisplayType>Submit</DisplayType>
				<Value>No</Value>
				<Style>selectButton</Style>
			</CancelRq>
		</mba:otherwise>
	</mba:choose>

	<CancelPage>
		<Type>HiddenDisplay</Type>
		<Content>HomePage.xml</Content>		
	</CancelPage>
	
	<helpPage>
		<Type>HiddenDisplay</Type>
		<Content>ExistingEBConfirmation</Content>
	</helpPage>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</ExistingEBConfirmation>
