<%@ include file="CommonInclude.jsp" %>

<LoanAccount_List>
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
			<Content>Open Loan Account</Content>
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
	
<line8>
		<Type>LineBreak</Type>
</line8>


	<Confirm>
		<Type>HyperlinkDisplay</Type>      
      <Content>Car Loan</Content>      
      <Style>MainMenuStyle</Style>      
      <mba:url>LAO</mba:url>
	</Confirm>
					<INTEREST_RATE_VALUE>
						<Type>HiddenDisplay</Type>						
						<Content><mba:out name="INTEREST_RATE_VALUE" object="cache" /></Content>											
					</INTEREST_RATE_VALUE>

		<helpPage>
	      <Type>HiddenDisplay</Type>
	      <Content>LoanAccount_List</Content>
     	</helpPage>	

<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	
	<mba:mbparam/>

</LoanAccount_List>