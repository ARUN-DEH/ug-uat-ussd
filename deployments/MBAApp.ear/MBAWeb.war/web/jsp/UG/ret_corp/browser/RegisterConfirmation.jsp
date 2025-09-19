<%@ include file="CommonInclude.jsp" %>
<RegisterConfirmation>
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

		<mba:forEach items="${CHANNAL_ARRAY}" var="channel" varStatus="counter"> 	
	 		<mba:if test="${NewRegisteredChannels.contains(channel.getChannal_code())}">
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${channel.getChannal_Name()}" /></Content>
					<Style>Bodytext</Style>
				</Text>
			</mba:if>
	 	</mba:forEach>

		<LineBreak>
			<Type>LineBreak</Type>
		</LineBreak>
	
		<LineBreak>
			<Type>LineBreak</Type>
		</LineBreak>

	</mba:if>
	
	<mba:set var="NewDeRegisteredChannels" value="${NEW_DEREG_FLAVORS}"/>
	<mba:if test="${NewDeRegisteredChannels.size()!='0'}">
		<Text>
			<Type>Display</Type>
			<Content>De-Registration:</Content>
			<Style>Bodytext</Style>
		</Text>
		
		<LineBreak>
			<Type>LineBreak</Type>
		</LineBreak>

		<mba:forEach items="${CHANNAL_ARRAY}" var="channel" varStatus="counter"> 	
	 		<mba:if test="${NewDeRegisteredChannels.contains(channel.getChannal_code())}">
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${channel.getChannal_Name()}" /></Content>
					<Style>Bodytext</Style>
				</Text>
			</mba:if>
	 	</mba:forEach>

	 	<mba:if test="${NewDeRegisteredChannels.contains('T')}">	
			<Text>
				<Type>Display</Type>
				<Content>Mobile Browser is selected for de-registration. User will be logged out after de-registration. Do you want to proceed?</Content>
				<Style>ErrorText</Style>
			</Text>
		</mba:if>

		<%-- <FlagForRichClientAlert>
			<Type>Custom</Type>
			<DataTypeName>MBtoClientDataPasser</DataTypeName>
			<Data>
				<mba:choose>
					<mba:when test="${NewDeRegisteredChannels.contains('T')}">
						<RichClient>Yes</RichClient>
					</mba:when>
					<mba:otherwise>
						<RichClient>No</RichClient>
					</mba:otherwise>
				</mba:choose>
			</Data>
		</FlagForRichClientAlert> --%>

		<LineBreak>
			<Type>LineBreak</Type>
		</LineBreak>

		<mba:authorization/>

		<LineBreak>
			<Type>LineBreak</Type>
		</LineBreak>
	
		<LineBreak>
			<Type>LineBreak</Type>
		</LineBreak>

	</mba:if>

	<ContinueRq>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<BtnValue>Proceed</BtnValue>
		<Value>Proceed</Value>
		<Style>selectButton</Style>
	</ContinueRq>

	<helpPage>
		<Type>HiddenDisplay</Type>
		<Content>RegisterConfirmation</Content>
	</helpPage>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</RegisterConfirmation>
