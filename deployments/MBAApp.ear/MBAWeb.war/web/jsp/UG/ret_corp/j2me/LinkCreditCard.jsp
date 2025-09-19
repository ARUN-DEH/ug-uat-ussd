<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<LinkCreditCard>
	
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
					<Content>Link Credit Card</Content>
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
      <Content>LinkCreditCard</Content>
     </helpPage>
	<CARDNO>
			<Type>Number</Type>
			<Title>Card No.</Title>
			<Size><mba:out name="CARDNO_SIZE" object="cache" /></Size>
			<Rqd>True</Rqd>
			<Value><mba:out name="CARDNO" object="cache" /></Value>
			<Style>BodyText</Style>
	</CARDNO>
	
	<Line1>
		<Type>LineBreak</Type>
	</Line1>
	<MADDR>
			<Type>TextArea</Type>
			<Title>Mailing Address</Title>
			<TRows><mba:out name="MADDR_ROW" object="cache" /></TRows>
			<TCols><mba:out name="MADDR_COL" object="cache" /></TCols>
			<Size>30</Size>
			<Rqd>True</Rqd>
			<Value><mba:out name="MADDR" object="cache" /></Value>
			<Style>BodyText</Style>
	</MADDR>
	<line2>
		<Type>LineBreak</Type>
	</line2>
	
	<Confirm>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<BtnValue>Confirm</BtnValue>
		<Value>Continue</Value>
		<Style>SelectButton</Style>
	</Confirm>
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>	
		
	
</LinkCreditCard>