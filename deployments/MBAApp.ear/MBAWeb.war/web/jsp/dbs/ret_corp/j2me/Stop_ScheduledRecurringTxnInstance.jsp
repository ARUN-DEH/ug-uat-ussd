<%@ include file="CommonInclude.jsp" %>
<Stop_ScheduledRecurringTxnInstance>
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
					<Content>Stop Scheduled Recurring Transaction</Content>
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
	
		<StopSelect>
					<Type>RadioButton</Type> 
					<DisplayStyle>OBO</DisplayStyle>
					<Options>
						<Option>
						 <Content>Stop Complete Transaction</Content> 
							<Value>C</Value> 
							<Checked>1</Checked>
						</Option>
						<Option>
						 <Content>Stop Immediate Transaction </Content> 
							<Value>I</Value> 
							<Checked>0</Checked>
						</Option>
					</Options>
		</StopSelect>
		
	<Line1>
		<Type>LineBreak</Type>
	</Line1>
	
	<ConfirmRq>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Continue</Value>
		<BtnValue>Submit</BtnValue>
		<ValidationEnabled>True</ValidationEnabled>
		<Style>SelectButton</Style>
	</ConfirmRq>
	

	<TXN_TYPE>
			<Type>HiddenDisplay</Type>
			<Content><mba:out name="TXN_TYPE" object="cache" /></Content>
	</TXN_TYPE>
	
	<FrequencyType>
			<Type>HiddenDisplay</Type>
			<Content>R</Content>
	</FrequencyType>
	
	<UserType>
		<Type>HiddenDisplay</Type>
		<Content><mba:out name="USER_TYPE" object="cache" scope="session"/></Content>
	</UserType>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>

</Stop_ScheduledRecurringTxnInstance>
