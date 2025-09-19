<%@ include file="CommonInclude.jsp" %>
<SelfEnrollmentInquireOTP>
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Authorization</Content>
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

	<OTPHeader>
		<Type>Display</Type>
		<Content>If you have already received an OTP, please enter the OTP and Continue else please Generate OTP</Content>
		<Style>Bodytext</Style>
	</OTPHeader>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<OTPValue>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<OTP>
					<Type>Number</Type>
					<Title>SMS OTP</Title>
					<Value></Value>
					<Style>Bodytext</Style>
				</OTP>
			</List>
			<List>
				<BtnGenerateOTP>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Generate OTP</Value>
					<Style>selectButton</Style>
				</BtnGenerateOTP>
			</List>
		</ComboList>
	</OTPValue>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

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
		<Content>SelfEnrollmentInquireOTP</Content>
	</helpPage>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</SelfEnrollmentInquireOTP>
