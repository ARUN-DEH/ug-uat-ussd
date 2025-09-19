<%@ include file="CommonInclude.jsp" %>
<ApplyCreditCardConfirm>
	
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
					<Content>Apply New Credit Card</Content>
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
      <Content>ApplyCreditCardConfirm</Content>
     </helpPage>
	<Combo2>
			<Type>Combo</Type>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>Name</Content>
						<Style>BodytextCol1</Style>
					</Text>
				</List>
				<List>
					<UNAME>
						<Type>Display</Type>
						<Content><mba:out name="NAME" object="cache" /></Content>
						
						<Style>BodytextCol2</Style>
					</UNAME>
				</List>
			</ComboList>
	</Combo2>

	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	
	<Combo3>
			<Type>Combo</Type>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>Date of Birth</Content>
						<Style>BodytextCol1</Style>
					</Text>
				</List>
				<List>
					<UDOB>
						<Type>Display</Type>
						<Content><mba:out name="DOB" object="cache" /></Content>
						<Style>BodytextCol2</Style>
					</UDOB>
				</List>
			</ComboList>
	</Combo3>
	
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	
	<Combo4>
			<Type>Combo</Type>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>Mailing Address</Content>
						<Style>BodytextCol1</Style>
					</Text>
				</List>
				<List>
					<MADDRS>
						<Type>Display</Type>
						<Content><mba:out name="MADDR" object="cache" /></Content>
						
						<Style>BodytextCol2</Style>
					</MADDRS>
				</List>
			</ComboList>
	</Combo4>
	
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	<Combo5>
			<Type>Combo</Type>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>Income per Month</Content>
						<Style>BodytextCol1</Style>
					</Text>
				</List>
				<List>
					<INCOMES>
						<Type>Display</Type>
						<Content><mba:out name="INCOME_DESC" object="cache" /></Content>
						<Style>BodytextCol2</Style>
					</INCOMES>
				</List>
			</ComboList>
	</Combo5>
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	<Combo6>
			<Type>Combo</Type>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>Occupation</Content>
						<Style>BodytextCol1</Style>
					</Text>
				</List>
				<List>
					<OCCUPATIONS>
						<Type>Display</Type>
						<Content><mba:out name="OCCUPATION_DESC" object="cache" /></Content>
						<Style>BodytextCol2</Style>
					</OCCUPATIONS>
				</List>
			</ComboList>
	</Combo6>
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	<Combo7>
			<Type>Combo</Type>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>Type of Card</Content>
						<Style>BodytextCol1</Style>
					</Text>
				</List>
				<List>
					<CARDTYPES>
						<Type>Display</Type>
						<Content><mba:out name="CARDTYPE_DESC" object="cache" /></Content>
						<Style>BodytextCol2</Style>
					</CARDTYPES>
				</List>
			</ComboList>
	</Combo7>
	
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	
	<mba:authorization/>
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	 	<c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['APCC_ONLINE']}" />
	<c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['APCC_OFFLINE']}" />
	<c:if test="${online=='Yes'}">	
	<SubmitOnline>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Submit online</Value>
		<BtnValue>Submit online</BtnValue>
		<ValidationEnabled>True</ValidationEnabled>
		<Style>SelectButton</Style>
	</SubmitOnline>
    </c:if>
         <linebreak>
	 			<Type>LineBreak</Type>
	</linebreak>
	
    <c:if test="${offline=='Y'}">	
	 	<SubmitOFFline>
	 		<Type>Button</Type>
	 		<DisplayType>Submit</DisplayType>
	 		<Value>Submit to RM</Value>
	 		<BtnValue>Submit to RM</BtnValue>
	 		<ValidationEnabled>True</ValidationEnabled>
	 		<Style>SelectButton</Style>
	 	</SubmitOFFline>
    </c:if>
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>	
		
</ApplyCreditCardConfirm>