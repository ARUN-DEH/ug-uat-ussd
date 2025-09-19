<%@ include file="CommonInclude.jsp" %>
<ExistingEBSuccess>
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

	<mba:forEach var="channel" items="${resultMap}"> 	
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

	<CancelRq>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Go to Login page</Value>
		<Style>selectButton</Style>
	</CancelRq>

	<CancelPage>
		<Type>HiddenDisplay</Type>
		<Content>HomePage.xml</Content>		
	</CancelPage>
	
	<helpPage>
		<Type>HiddenDisplay</Type>
		<Content>ExistingEBSuccess</Content>
	</helpPage>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</ExistingEBSuccess>
