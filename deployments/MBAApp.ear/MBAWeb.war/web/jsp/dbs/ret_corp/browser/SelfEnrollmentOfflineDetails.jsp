<%@ include file="CommonInclude.jsp" %>
<SelfEnrollmentOfflineDetails>
	<!-- <MCon_Ads name="ContextBasedAd_1" height="25" width="100"></MCon_Ads> -->
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Customer Self Enrollment Details</Content>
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

	<InquireRegistration>
		<Type>HyperlinkDisplay</Type>
		<Content>Inquire Registration Status</Content>
		<URL>SelfEnrollmentInquire&amp;__AUTHENTICATE__=True&amp;AUTHENTICATION_REQUEST=True&amp;USER_TYPE=1</URL>
		<Style>Bodytext</Style>
	</InquireRegistration>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<Title>
		<Type>Options</Type>
		<Title>Title</Title>
		<Style>Bodytext</Style>
		<Rqd>True</Rqd>
		<Options>
			<Option>
				<Content>Select</Content>
				<Value>-1</Value>
				<Selected>1</Selected>
			</Option>
			<mba:out name="SALUTATIONS_LIST" object="cache"/>
		</Options>
	</Title>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<FirstName>
		<Type>Text</Type>
		<Title>First Name</Title>
		<Value></Value>
		<Style>Bodytext</Style>
		<Rqd>True</Rqd>
	</FirstName>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<MiddleName>
		<Type>Text</Type>
		<Title>Middle Name</Title>
		<Value></Value>
		<Style>Bodytext</Style>
	</MiddleName>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<LastName>
		<Type>Text</Type>
		<Title>Last Name</Title>
		<Value></Value>
		<Style>Bodytext</Style>
		<Rqd>True</Rqd>
	</LastName>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<CustomerId>
		<Type>Text</Type>
		<Title>Customer ID</Title>
		<Value></Value>
		<Style>Bodytext</Style>
		<Rqd>True</Rqd>
	</CustomerId>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<AccountNumber>
		<Type>Text</Type>
		<Title>Account No.</Title>
		<Value></Value>
		<Style>Bodytext</Style>
	</AccountNumber>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<Gender>
		<Type>Options</Type>
		<Title>Gender</Title>
		<Style>Bodytext</Style>
		<Rqd>True</Rqd>
		<Options>
			<Option>
				<Content>Select</Content>
				<Value>-1</Value>
				<Selected>1</Selected>
			</Option>
			<mba:out name="GENDER_LIST" object="cache"/>
		</Options>
	</Gender>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<DOB>
		<Type>Text</Type>
		<Title>Date of Birth (DD/MM/YYYY)</Title>
		<Value></Value>
		<Style>Bodytext</Style>
		<Rqd>True</Rqd>
	</DOB>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<MobileNumber>
		<Type>Number</Type>
		<Title>Mobile Number</Title>
		<Value></Value>
		<Style>Bodytext</Style>
		<Rqd>True</Rqd>
	</MobileNumber>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<EmailId>
		<Type>Text</Type>
		<Title>Email ID</Title>
		<Value></Value>
		<Style>Bodytext</Style>
	</EmailId>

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
		<Content>SelfEnrollmentOfflineDetails</Content>
	</helpPage>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</SelfEnrollmentOfflineDetails>
