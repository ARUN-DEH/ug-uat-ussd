<%@ include file="CommonInclude.jsp" %>
<Browser_Stop_Cheques>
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
					<BtnValue></BtnValue>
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
					<Content>Stop Cheque</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<List>
				<LogOut>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value></Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnLogOut</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>

			</List>

			<List>
				<__HOME__>
					<Type>Button</Type>
					<BtnValue></BtnValue>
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

	<SELECT_ID>
		<Type>Options</Type>
		<Title>Select Operative A/c.</Title>
		<Style>BodyText</Style>
		<Rqd>True</Rqd>
		<Options>
		
			<Option>
				<Content>Select</Content>
				<Value>-1</Value>
			</Option>
			
			<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
				<Option>
						<Content><mba:out value="${accounts.accountNumber}" /></Content>
						<Value><mba:out value="${position.index}"/></Value>
				</Option>
			</mba:forEach>
		</Options>
	</SELECT_ID>
	<Line1>
		<Type>LineBreak</Type>
	</Line1>

	<CHEQUE_NUMBER>
		<Type>Text</Type>
		<Title>Cheque No.</Title>
		<Size>16</Size>
		<Rqd>True</Rqd>
		<Style>BodyText</Style>
	</CHEQUE_NUMBER>

	<Line2>
		<Type>LineBreak</Type>
	</Line2>

	<REASON_CODE>
		<Type>Options</Type>
		<Title>Reason</Title>
		<Style>BodyText</Style>
		<Rqd>True</Rqd>
		<Options>
			<Option>
				<Content>Select</Content>
				<Value>-1</Value>
			</Option>
			<mba:forEach items="${ValueObject2}" var="stopCheque">
				<Option>
					<Content><mba:out value="${stopCheque.description}" /></Content>
					<Value><mba:out value="${stopCheque.code}"/></Value>
				</Option>
			</mba:forEach>
		</Options>
	</REASON_CODE>


	<line5>
		<Type>LineBreak</Type>
	</line5>

	<SubmitOnlineRq>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<BtnValue>Validate</BtnValue>
		<Value>Validate</Value>
		<Style>SelectButton</Style>
	</SubmitOnlineRq>

	<REQUESTID>
		<Type>HiddenDisplay</Type>
		<Content>SCR</Content>
	</REQUESTID>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	
<mba:mbparam/>
</Browser_Stop_Cheques>