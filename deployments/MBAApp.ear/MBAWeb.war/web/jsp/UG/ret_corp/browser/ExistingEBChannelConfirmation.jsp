<%@ include file="CommonInclude.jsp" %>
<ExistingEBChannelConfirmation>
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Channel Confirmation</Content>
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

	<Header>
		<Type>Display</Type>
		<Content>Please confirm the selection</Content>
		<Style>Bodytext</Style>
	</Header>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<mba:set var="NewRegisteredChannels" value="${NEW_REG_FLAVORS}"/>
	<mba:if test="${NewRegisteredChannels.size()!='0'}">	
		<Text>
			<Type>Display</Type>
			<Content>Registration:</Content>
			<Style>Bodytext</Style>
		</Text>

		<LineBreak>
			<Type>LineBreak</Type>
		</LineBreak>

		<mba:forEach items="${CHANNAL_ARRAY}" var="channel"> 	
			<mba:if test="${NewRegisteredChannels.contains(channel.getChannal_code())}">
				<Channels>
					<Type>Display</Type>
					<Content><mba:out value="${channel.getChannal_Name()}" /></Content>
					<Style>Bodytext</Style>
				</Channels>
			</mba:if>
		</mba:forEach>
	</mba:if>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<BtnContinue>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Continue</Value>
		<Style>selectButton</Style>
	</BtnContinue>

	<CancelRq>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Cancel</Value>
		<Style>selectButton</Style>
	</CancelRq>

	<CancelPage>
		<Type>HiddenDisplay</Type>
		<Content>HomePage.xml</Content>		
	</CancelPage>
	
	<helpPage>
		<Type>HiddenDisplay</Type>
		<Content>ExistingEBChannelConfirmation</Content>
	</helpPage>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</ExistingEBChannelConfirmation>
