<%@ include file="CommonInclude.jsp" %>
<FixedDepsit_Break>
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
					<Content>Break Fixed Deposit</Content>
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
<mba:Help/>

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
<mba:favorite/>
		</ComboList>
	</Combo1>
      
        <Line>
		<Type>LineBreak</Type>
	</Line>

	<Deposit_Account>
		<Type>Options</Type>
		<Title>Deposit account*</Title>
		<Style>BodyText</Style>
		<!-- <Rqd>True</Rqd> -->
		<Options>
		
		
			
			<mba:forEach items="${ValueObject2}" var="accounts">
				<Option>
						<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID" /></Content>
						<Value><mba:out value="${accounts.accountNumber}"/></Value>
				</Option>
			</mba:forEach>
		</Options>
	</Deposit_Account>
	<Line1>
		<Type>LineBreak</Type>
	</Line1>
<helpPage>
      <Type>HiddenDisplay</Type>
      <Content>FixedDepsit_Break</Content>
     </helpPage>

	<AMOUNT>
			<Type>Number</Type>
			<Title>Amount to be broken</Title>
			<Size>20</Size>
			<Rqd>True</Rqd>
			<Style>BodyText</Style>
	</AMOUNT>
        <line2>
		<Type>LineBreak</Type>
	</line2>
        <DATE>
		<Type>Text</Type>
		<Title>Date</Title>
		<Value><mba:out name="FROM_DATE" object="cache" /></Value>
		<Rqd>True</Rqd>
		<Size>20</Size>
		<Style>BodyText</Style>
	   </DATE>
<line2>
		<Type>LineBreak</Type>
	</line2>
	
	<TRANSFERTYPE>
		<Type>RadioButton</Type>
		<Title>Transfer proceeds to</Title>
		<DisplayStyle>C</DisplayStyle>
		<Style>BodyText</Style>
		<Rqd>True</Rqd>
		<Options>
			<Option>
				<Content>Account</Content>
				<Value>account</Value>
				<Checked>1</Checked>
			</Option>
			<Option>
				<Content>Cheque</Content>
				<Value>cheque</Value>
			</Option>
		</Options>
	</TRANSFERTYPE>
	
	<line2>
		<Type>LineBreak</Type>
	</line2>
	<INITOR_ID>
			<Type>Options</Type>
			<Title>Account no.</Title>
			<Style>BodyText</Style>
			<Rqd></Rqd>
			<Options>
			
				<Option>
					<Content>Select</Content>
					<!--  <Value>-1</Value>  -->
				</Option>
				
				<mba:forEach items="${ValueObject1}" var="accounts">
					<Option>
							<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID" /></Content>
							<Value><mba:out value="${accounts.accountNumber}"/></Value>
					</Option>
				</mba:forEach>
			</Options>
	</INITOR_ID>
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
</FixedDepsit_Break>