<%@ include file="CommonInclude.jsp" %>
<ForgotUserIDPwdRq>
	<MCon_Ads name="ContextBasedAd_1" height="25" width="100"></MCon_Ads>
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Personal Details</Content>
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
	<UserFirstName>
		<Type>Text</Type>
		<Title>First Name</Title>
		<Value></Value>
		<Style>Bodytext</Style>
		<Rqd>True</Rqd>
	</UserFirstName>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<MothersMaidenName>
		<Type>Text</Type>
		<Title>Mothers Maiden Name</Title>
		<Value></Value>
		<Style>Bodytext</Style>
		<Rqd>True</Rqd>
	</MothersMaidenName>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<CardNumber>
		<Type>Text</Type>
		<Title>Card Number</Title>
		<Value></Value>
		<Style>Bodytext</Style>
		<Rqd>True</Rqd>
	</CardNumber>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<UserLastName>
		<Type>Text</Type>
		<Title>Last Name</Title>
		<Value></Value>
		<Style>Bodytext</Style>
		<Rqd>True</Rqd>
	</UserLastName>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<UserDOB>
		<Type>Text</Type>
		<Title>Date of Birth (dd/MM/yyyy)</Title>
		<Value></Value>
		<Style>Bodytext</Style>
		<Rqd>True</Rqd>
	</UserDOB>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<UserAccountId>
		<Type>Text</Type>
		<Title>Account ID</Title>
		<Value></Value>
		<Style>Bodytext</Style>
		<Rqd>True</Rqd>
	</UserAccountId>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<UserAddress>
		<Type>Text</Type>
		<Title>Address</Title>
		<Value></Value>
		<Style>Bodytext</Style>
		<Rqd>True</Rqd>
	</UserAddress>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<UserCity>
		<Type>Text</Type>
		<Title>City</Title>
		<Value></Value>
		<Style>Bodytext</Style>
		<Rqd>True</Rqd>
	</UserCity>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<UserState>
		<Type>Text</Type>
		<Title>State</Title>
		<Value></Value>
		<Style>Bodytext</Style>
		<Rqd>True</Rqd>
	</UserState>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<UserCountry>
		<Type>Text</Type>
		<Title>Country</Title>
		<Value></Value>
		<Style>Bodytext</Style>
		<Rqd>True</Rqd>
	</UserCountry>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<UserPostalCode>
		<Type>Number</Type>
		<Title>Postal Code</Title>
		<Value></Value>
		<Style>Bodytext</Style>
		<Rqd>True</Rqd>
	</UserPostalCode>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
		
	<UserEmailID>
		<Type>Text</Type>
		<Title>Email ID</Title>
		<Value></Value>
		<Style>Bodytext</Style>
		<Rqd>True</Rqd>
	</UserEmailID>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<UserMobileNo>
		<Type>Number</Type>
		<Title>Mobile No.</Title>
		<Value></Value>
		<Style>Bodytext</Style>
		<Rqd>True</Rqd>
	</UserMobileNo>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<BtnSubmit>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Next</Value>
		<Style>selectButton</Style>
	</BtnSubmit>
	<helpPage>

<Type>HiddenDisplay</Type>

<Content>ForgotUserIDPwdRq</Content>

</helpPage>
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</ForgotUserIDPwdRq>