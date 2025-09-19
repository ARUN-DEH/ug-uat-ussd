<%@ include file="CommonInclude.jsp" %>
<IMPSMerchantPaymentEnterDetails>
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
					<Content>IMPS Merchant Payment</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

	<mba:favorite/>
	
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


	<mba:Help/>
	<helpPage>
      <Type>HiddenDisplay</Type>
      <Content>IMPSMerchantPaymentEnterDetails</Content>
     </helpPage>
	 
	<Line>
		<Type>LineBreak</Type>
	</Line>
	
	<DEBIT_ACCOUNT>
		<Type>Options</Type>
		<Title>From</Title>
		<Style>BodyText</Style>
		<Options>
		
			<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
			 <mba:if test="${not empty accounts.accountNumber}">
			<Option>
						
				       	    <Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Content>
							<Value><mba:out value="${position.index}"/></Value>
						
						</Option>
						</mba:if>
			</mba:forEach>
		</Options>
	</DEBIT_ACCOUNT> 
	
	<Line>
		<Type>LineBreak</Type>
	</Line>
	
	
	<MMID>
		<Type>Number</Type>
		<Title>Merchant MMID</Title>		
		<Size>7</Size>
		<Rqd>True</Rqd>
		<Style>BodyText</Style>
	</MMID>
	
	 <Line>
		<Type>LineBreak</Type>
	</Line>
	
	<MobileNumber>
		<Type>Number</Type>
		<Title>Merchant Mobile No.</Title>		
		<Size>10</Size>
		<Rqd>True</Rqd>
		<Style>BodyText</Style>
	</MobileNumber>
	
	 <Line>
		<Type>LineBreak</Type>
	</Line>
	
	
	
	<ENTRY_AMT>
		<Type>Number</Type>
		<Title>Amount  INR</Title>		
		<Size>12</Size>
		<Rqd>True</Rqd>
		<Style>DecimalField</Style>
	</ENTRY_AMT>
	
	 <Line>
		<Type>LineBreak</Type>
	</Line>
	
	
	<REFERENCE>
		<Type>Number</Type>
		<Title>Reference</Title>		
		<Size>15</Size>
		<Rqd>True</Rqd>
		<Style>BodyText</Style>
	</REFERENCE>
	
	 <Line>
		<Type>LineBreak</Type>
	</Line>
	
	<BtnIMPSMerchantPmt>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
        <Value>Continue</Value>
	     <Style>SelectButton</Style>
	</BtnIMPSMerchantPmt> 
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
<mba:mbparam/>

</IMPSMerchantPaymentEnterDetails>
