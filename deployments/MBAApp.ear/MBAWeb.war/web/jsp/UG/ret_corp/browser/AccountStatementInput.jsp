<%@ include file="CommonInclude.jsp" %>
<AccountStatementInput>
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
					<Value></Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
			</List>

			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Account Statement Request</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<List>
				<LogOut>
					<Type>Button</Type>
					<Value></Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnLogOut</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>
			</List>
			<mba:favorite/>
<mba:Help/>
			<List>
				<__HOME__>
					<Type>Button</Type>
					<Value></Value>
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
	
	 <AccountID>
		<Type>Options</Type>
		<Title>Account Number</Title>
		<Rqd>True</Rqd>
		<Style>BodyText</Style>
		<Options>
		
		<Option>
				<Content>Select</Content>
				<Value>-1</Value>
			</Option>
			<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
			<Option>
						
				       	    <Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Content>
							<Value><mba:out value="${position.index}"/></Value>
						
						</Option>
						</mba:forEach>
		</Options>
	</AccountID> 
	
	<Line1>
		<Type>LineBreak</Type>
	</Line1>

	<StatementFreq>
		<Type>Options</Type>
		<Title>Statement Frequency</Title>
		<Rqd>True</Rqd>
		<Style>BodyText</Style>
		<Options>
			<Option>
				<Content>Select</Content>
				<Value>-1</Value>
			</Option>
			<mba:out name="statementfrequency" object="cache"/>
		</Options>
	</StatementFreq>
	<Line2>
		<Type>LineBreak</Type>
	</Line2>
	
		<TXN_DATE>
		<Type>Text</Type>
		<Title>Value Date(<mba:out name="DATE_FORMAT" object="cache"/>)</Title>		
		<Value><mba:out name="CURRENT_DATE" object="cache"/></Value>	
		<Rqd>True</Rqd>
		<Style>BodyText</Style>
	</TXN_DATE>
	<Line3>
		<Type>LineBreak</Type>
	</Line3>
	
<Dispatch>
		<Type>Options</Type>
		<Title>Dispatch Mode</Title>
		<Rqd>True</Rqd>
		<Style>BodyText</Style>
		<Options>
			<Option>
				<Content>Select</Content>
				<Value>-1</Value>
			</Option>
			<mba:out name="dispatchmode" object="cache"/>
		</Options>
	</Dispatch>
	<Line4>
		<Type>LineBreak</Type>
	</Line4>
	
	<Email>
		<Type>Text</Type>
		<Title>Email</Title>
		<Size>25</Size>
		<Rqd>False</Rqd>
		<Style>BodyText</Style>
	</Email>

	<Line5>
		<Type>LineBreak</Type>
	</Line5>
	<REQUESTID>
		<Type>HiddenDisplay</Type>
		<Content>ACCSTMT</Content>
	</REQUESTID>
<!--  	<ProceedClick>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
        <Value>Proceed</Value>
	     <Style>SelectButton</Style>
	 </ProceedClick> -->
	<SubmitOfflineRq>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
        <Value>Proceed</Value>
	     <Style>SelectButton</Style>
	</SubmitOfflineRq> 

	<HiddenHead>
		<Type>HiddenDisplay</Type>
		<Content>Account Statement Request</Content>
	</HiddenHead>
	<helpPage>
      <Type>HiddenDisplay</Type>
      <Content>AccountStatementInput</Content>
     </helpPage>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
<mba:mbparam/>

</AccountStatementInput>
