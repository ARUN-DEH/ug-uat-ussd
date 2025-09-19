<%@ include file="CommonInclude.jsp" %>
<SelfEnrollmentInquire>
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Inquire Registration Status</Content>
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

	<RequestId>
		<Type>Text</Type>
		<Title>Request ID</Title>
		<Value></Value>
		<Style>Bodytext</Style>
	</RequestId>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<CustId>
		<Type>Text</Type>
		<Title>Customer ID</Title>
		<Value></Value>
		<Style>Bodytext</Style>
	</CustId>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<AccntId>
		<Type>Text</Type>
		<Title>Account ID</Title>
		<Value></Value>
		<Style>Bodytext</Style>
	</AccntId>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<BtnContinue>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Go</Value>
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
		<Content>SelfEnrollmentInquire</Content>
	</helpPage>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</SelfEnrollmentInquire>
