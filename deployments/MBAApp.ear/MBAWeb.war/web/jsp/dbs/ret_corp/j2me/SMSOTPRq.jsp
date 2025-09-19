<%@ include file="CommonInclude.jsp" %>

<SMSOTPRq>

	<%@ include file="CommonHeader.jsp" %>

	<!-- HEADER -->
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>

			<List>
				<__BACK__>
					<Type>Button</Type>
					<Value>Back</Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
			</List>

			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Activation</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<mba:Help />

		</ComboList>
	</Combo1>
	<!-- HEADER! -->

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<message>
		<Type>Display</Type>
		<Content>Please enter the OTP sent to you by SMS.</Content>
	</message>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<SMSOTP>
		<Type>Number</Type>
		<Title>SMS OTP</Title>
		<Value></Value>
		<Size>10</Size>
		<Style>TextInputBox</Style>
		<Rqd>True</Rqd>
	</SMSOTP>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Submit_SMSOTP>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<BtnValue>Activate</BtnValue>
		<Value>Activate</Value>
		<Rqd>true</Rqd>
	</Submit_SMSOTP>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />

</SMSOTPRq>