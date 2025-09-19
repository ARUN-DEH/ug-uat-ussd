<%@ include file="CommonInclude.jsp" %>
<ReportLostCard>
	<%@ include file="CommonHeader.jsp" %>
	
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
					<BtnValue>Back</BtnValue>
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
					<Content>Report Lost Card</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<List>
				<LogOut>
					<Type>Button</Type>
					<BtnValue>Logout</BtnValue>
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
					<BtnValue>Home</BtnValue>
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

	<helpPage>
      <Type>HiddenDisplay</Type>
      <Content>ReportLostCard</Content>
     </helpPage>
     
	<CARDNO>
		<Type>Options</Type>
		<Title>Card No.</Title>
		<Rqd></Rqd>
		<Style>BodyText</Style>
		<Options>
		
			<mba:forEach items="${CREDIT_CARD_VO}" var="accounts" varStatus="position">
				<Option>
					<Content><mba:out value="${accounts.accId}" entity="CREDITCARDNO" /></Content>
					<Value>${position.index}</Value>
				</Option>
			</mba:forEach>
		</Options>
	</CARDNO> 
	
	
	
	<Line1>
		<Type>LineBreak</Type>
	</Line1>
	
	<REMARKS>
			<Type>Text</Type>
			<Title>Remarks</Title>
			<Size><mba:out name="REMARKS_SIZE" object="cache" /></Size>
			<Rqd></Rqd>
			<Value></Value>
			<Style>BodyText</Style>
	</REMARKS>
	
	<line2>
			<Type>LineBreak</Type>
	</line2>
	
	<ContinueRq>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>		
		<BtnValue>Continue</BtnValue>
		<Value>Continue</Value>
		<Style>SelectButton</Style>
	</ContinueRq>

<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>	
		
	
</ReportLostCard>