<%@ include file="CommonInclude.jsp" %>
<ChequeImageInquiry>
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
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
			</List>

			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Cheque Image</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<List>
				<LogOut>
					<Type>Button</Type>
					<Value>LogOut</Value>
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

	<Line>
		<Type>LineBreak</Type>
	</Line>
	
	<ACCOUNT_ID>
		<Type>Options</Type>
		<Rqd>True</Rqd>
		<Title>To A/c No.</Title>
		<Style>Bodytext</Style>
		<Options>
			<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
				<Option>
					<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Content>
					<%-- Using account number itself as value to reuse the transformer --%>
					<Value>${accounts.accountNumber}</Value>
				</Option>
			</mba:forEach>
		</Options>
	</ACCOUNT_ID>
	
	<Line>
		<Type>LineBreak</Type>
	</Line>
	
	<CHEQUE_NUMBER>
		<Type>Number</Type>
		<Rqd>True</Rqd>
		<Title>Cheque Number</Title>
		<Value></Value>
	</CHEQUE_NUMBER>
	
	<Line>
		<Type>LineBreak</Type>
	</Line>
	
	<BtnView>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>View</Value>
		<Style>selectButton</Style>
	</BtnView>
	
	<helpPage>
      <Type>HiddenDisplay</Type>
      <Content>ChequeImageInquiry</Content>
     </helpPage>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>

</ChequeImageInquiry>