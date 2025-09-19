<%@ include file="CommonInclude.jsp" %>
<RegisterSuccess>
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<Step1>
					<Type>Display</Type>
					<Content>User Registration</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<mba:Help/>
		</ComboList>
	</Combo1>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<mba:forEach var="channel" items="${resultMap}"  varStatus="counter"> 	
		<Success>
			<Type>Combo</Type>
			<Style>combo1Style_Act</Style>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content><mba:out value="${channel.key}"/>:</Content>
						<Style>Bodytext</Style>
					</Text>
				</List>
				<List>
					<Message>
						<Type>Display</Type>
						<Content><mba:out value="${channel.value}"/></Content>
						<Style>Bodytext</Style>
					</Message>
				</List>
			</ComboList>
		</Success>
	</mba:forEach>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<mba:set var="NewDeRegisteredChannels" value="${NEW_DEREG_FLAVORS}"/>
		<mba:choose>
		<mba:when test="${NewDeRegisteredChannels.contains('T')}">
			<CancelRq>
				<Type>Button</Type>
				<DisplayType>Submit</DisplayType>
				<Value>OK</Value>
				<Style>selectButton</Style>
			</CancelRq>
		
			<CancelPage>
				<Type>HiddenDisplay</Type>
				<Content>HomePage.xml</Content>		
			</CancelPage>
		</mba:when>
		<mba:otherwise>
			<BtnMainMenu>
				<Type>Button</Type>
				<DisplayType>Submit</DisplayType>
				<Value>OK</Value>
				<Style>selectButton</Style>
			</BtnMainMenu>
		</mba:otherwise>
	</mba:choose>

	<helpPage>
		<Type>HiddenDisplay</Type>
		<Content>RegisterSuccess</Content>
	</helpPage>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</RegisterSuccess>
