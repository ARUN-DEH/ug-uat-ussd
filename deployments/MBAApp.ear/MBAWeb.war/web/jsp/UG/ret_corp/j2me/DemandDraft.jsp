<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<DemandDraft>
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
					<Content>Request Demand Draft</Content>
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
      <Content>DemandDraft</Content>
     </helpPage>

	<INITOR_ID>
		<Type>Options</Type>
			<Title>Account No.*</Title>
			<Style>BodyText</Style>
			<Rqd></Rqd>
			<Options>
			
				<mba:forEach items="${ValueObject1}" var="accounts">
					<Option>
							<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID" /></Content>
							<Value><mba:out value="${accounts.accountNumber}"/>|<mba:out value="${accounts.currencyCode}"/></Value>
							<Selected><mba:if test="${cm.cache['ACCOUNTNO'] eq accounts.accountNumber}">1
                            </mba:if></Selected>
					</Option>
				</mba:forEach>
			</Options>

	</INITOR_ID>
	<Line1>
		<Type>LineBreak</Type>
	</Line1>
	<BENIF_NAME>
			<Type>Text</Type>
			<Title>Beneficiary Name*</Title>
			<Size><mba:out name="NAME_SIZE" object="cache" /></Size>
			<Rqd></Rqd>
			<Value><mba:out name="BENIF_NAME" object="cache" /></Value>
			<Style>BodyText</Style>
	</BENIF_NAME>
	<line2>
		<Type>LineBreak</Type>
	</line2>
	<CITY>
			<Type>Text</Type>
			<Title>Payable at (City)*</Title>
			<Size><mba:out name="CITY_SIZE" object="cache" /></Size>
			<Rqd></Rqd>
			<Value><mba:out name="CITY" object="cache" /></Value>
			<Style>BodyText</Style>
	</CITY>
	<line3>
		<Type>LineBreak</Type>
	</line3>

	<AMOUNT>
			<Type>Number</Type>
			<Title>Amount*</Title>
			<Size><mba:out name="AMOUNT_SIZE" object="cache" /></Size>
			<Rqd></Rqd>
			<Value><mba:out name="AMOUNT" object="cache" /></Value>
			<Style>DecimalField</Style>

	</AMOUNT>
        <line2>
		<Type>LineBreak</Type>
	</line2>
	<Combo5>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Branch*</Content>
					<Style>MobRechargeAmt</Style>
				</Text>
			</List>
			<List>
				<xxxx>
					<Type>Display</Type>
					<Title></Title>
					<Content>		</Content>
					<Style>BodyText</Style>
				</xxxx>
			</List>
			<List>
				<BRANCH>
					<Type>Text</Type>
					<Title></Title>
					<Size><mba:out name="BRANCH_SIZE" object="cache" /></Size>
					<Value><mba:out name="BRANCH_NAME" object="cache" /></Value>
					<Style>BodyText</Style>
				</BRANCH>
			</List>
			<List>
				<xxxx>
					<Type>Display</Type>
					<Title></Title>
					<Content>	</Content>
					<Style>BodyText</Style>
				</xxxx>
			</List>
			<List>
				<lookup>
					<Type>Button</Type>
					<BtnValue>Look up</BtnValue>
					<Value>Look up</Value>
					<Style>myselectButton</Style>
					<DisplayType>Submit</DisplayType>
				</lookup>
			</List>
		</ComboList>
	</Combo5>
	
	<line2>
			<Type>LineBreak</Type>
	</line2>
	
	<Confirm>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<BtnValue>Continue</BtnValue>
		<Value>Continue</Value>
		<Style>SelectButton</Style>
	</Confirm>

	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	
<mba:mbparam/>
</DemandDraft>