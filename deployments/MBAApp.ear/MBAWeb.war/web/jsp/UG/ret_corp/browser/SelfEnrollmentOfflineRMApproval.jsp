<%@ include file="CommonInclude.jsp" %>
<SelfEnrollmentOfflineRMApproval>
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

	<Text>
		<Type>Display</Type>
		<!-- <Content>Your details submitted successfully</Content> -->
		<Content><mba:out value="${OFFLINE_SUCCESS}"/></Content>
		<Style>Bodytext</Style>
	</Text>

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
		<Content>SelfEnrollmentOfflineRMApproval</Content>
	</helpPage>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</SelfEnrollmentOfflineRMApproval>
