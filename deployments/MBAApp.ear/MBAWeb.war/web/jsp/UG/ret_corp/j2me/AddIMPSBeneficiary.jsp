<%@ include file="CommonInclude.jsp" %>
<AddIMPSBeneficiary>
<Header>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<WelcomeNote>
					<Type>Display</Type>
					<Content><mba:out name="CURRENTPROFILELABEL" object="cache" /></Content>
					<Style>userNameStyle</Style>
				</WelcomeNote>
			</List>

			<List>
				<Space1>
					<Type>Space</Type>
					<Value>&amp;#32;</Value>
				</Space1>
			</List>

			<List>
				<CurrentProfileDisp><mba:out object="cache" name="USERALIASNAME"/></CurrentProfileDisp>
			</List>
		</ComboList>
	</Header>
	<LineBreak1>
		<Type>Line</Type>
		<Style>clsLine</Style>
	</LineBreak1>

	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<__BACK__>
				  <Type>Button</Type>
				  <Value>Back</Value>
				  <Style></Style>
				  <ScaleFactor>.2</ScaleFactor>
				  <DisplayType>Submit</DisplayType>
				  <ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
			</List>

			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Add IMPS Beneficiary</Content>
					<Style>headerText</Style>
				</Step1>
			</List>
			
			<List>
				<LogOut>
								<Type>Button</Type>
								<Value>Logout</Value>
							    <ScaleFactor>.2</ScaleFactor>
							    <Style>btnLogOut</Style>
								<DisplayType>Submit</DisplayType>
								<ValidationEnabled>False</ValidationEnabled>
				</LogOut>
			</List>
						
			<mba:Help/>

	<mba:favorite/>
			<List>
				<__HOME__>
					<Type>Button</Type>
					<Value>Home</Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnHome</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__HOME__>
			</List>

		</ComboList>
	</Combo1>

	<Line>
		<Type>LineBreak</Type>
	</Line>
	<Combo2>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<HomeBankTab>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Style>RequestTabs</Style>
					<Value>Home Bank</Value>
					<BtnValue>Home Bank</BtnValue>
					<ValidationEnabled>False</ValidationEnabled>
				</HomeBankTab>
			</List>

			<List>
				<OtherBankTab>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Style>RequestTabs</Style>
					<Value>Other Bank</Value>
					<BtnValue>Other Bank</BtnValue>
					<ValidationEnabled>False</ValidationEnabled>
				</OtherBankTab>
			</List>
			
			<List>
				<AddIMPS>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Style>RequestTabsMain</Style>
					<Value>IMPS</Value>
					<ValidationEnabled>False</ValidationEnabled>
				</AddIMPS>
			</List>
		</ComboList>
	</Combo2>
	<Line>
		<Type>LineBreak</Type>
	</Line>
	
	<NICK_NAME>
		<Type>Text</Type>
		<Title>Nick Name</Title>		
		<Size>25</Size>
		<Rqd>True</Rqd>
		<Style>BodyText</Style>
	</NICK_NAME>
	
	<Line1>
		<Type>LineBreak</Type>
	</Line1>
	
	<Text>
	<MMID_MOBILENO>
					<Type>Display</Type>
					<Content>Add Using MMID &amp; Mobile Number</Content>
					<Style>Bodytext</Style>
	</MMID_MOBILENO>
	</Text>
		
	<Line2>
		<Type>LineBreak</Type>
	</Line2>
	
	<MMID>
		<Type>Number</Type>
		<Title>MMID</Title>		
		<Size>7</Size>
		<Style>BodyText</Style>
	</MMID>
	
	<Line3>
		<Type>LineBreak</Type>
	</Line3>
	
	<MOBILE_NO>
		<Type>Number</Type>
		<Title>Mobile No.</Title>		
		<Size>10</Size>
		<Style>BodyText</Style>
	</MOBILE_NO>
	
	<Line4>
		<Type>LineBreak</Type>
	</Line4>
	
	<Text>
	<ACCNO_IFSC>
					<Type>Display</Type>
					<Content>Add using IFSC code &amp; Account Number</Content>
					<Style>Bodytext</Style>
	</ACCNO_IFSC>
	</Text>
	
	<Line5>
		<Type>LineBreak</Type>
	</Line5>
	
	<CREDIT_ACCOUNT>
		<Type>Text</Type>
		<Title>Account No.</Title>		
		<Size>25</Size>
		<Style>BodyText</Style>
	</CREDIT_ACCOUNT>
	
	<Line6>
		<Type>LineBreak</Type>
	</Line6>
	
	<IFSC_CODE>
		<Type>Text</Type>
		<Title>IFSC</Title>		
		<Size>15</Size>
		<Style>BodyText</Style>
	</IFSC_CODE>
	
	<Line7>
		<Type>LineBreak</Type>
	</Line7>

	<BtnAddIMPSBenf>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
        <Value>Continue</Value>
	     <Style>SelectButton</Style>
	</BtnAddIMPSBenf> 
	<BankType>
		<Type>HiddenDisplay</Type>
		<Content>Home or Other Bank</Content>
		</BankType>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
<mba:mbparam/>
<helpPage>
				      			<Type>HiddenDisplay</Type>
				      			<Content>AddIMPSBeneficiary</Content>
		</helpPage>

</AddIMPSBeneficiary>
