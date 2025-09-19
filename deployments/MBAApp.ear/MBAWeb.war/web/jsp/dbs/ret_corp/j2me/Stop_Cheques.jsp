<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<Stop_Cheques>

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
					<Value>Back</Value>
					<Style></Style>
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
					<Value>Logout</Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style></Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>

			</List>

			<List>
				<__HOME__>
					<Type>Button</Type>
					<Value>Home</Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style></Style>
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
		<Title>Select Operative A/c.*</Title>
		<Style>BodyText</Style>
		
		<Options>
		
			
			<mba:forEach items="${cm.cache['VO_FILTERED_ACCT_LIST']}" var="accounts" varStatus="position">
				<Option>
						<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Content>
						<Value><mba:out value="${position.index}"/></Value>
						<Selected><mba:if test="${position.index==0}">1</mba:if></Selected>
				</Option>
			</mba:forEach>
		</Options>
	</SELECT_ID>
	<Line1>
		<Type>LineBreak</Type>
	</Line1>

	 <Select_Table border="0">
		<Type>Table</Type>
		<Style>AccountsDisplayTableStyle</Style>
		<Header>
			<Type>THeader</Type>
			<Column1>
		<accnt1>
			<Type>Display</Type>
			<Content></Content>
		</accnt1>
			</Column1>
		</Header>
			
		<Row1>
		<Column1>
				<ChequeTypeSelection>
						<Type>RadioButton</Type>
						<Options>
							<Option>
								<Content>Single</Content>
								<Checked>0</Checked>
								<Value>Single</Value>
							</Option>
						</Options>
				</ChequeTypeSelection>
		</Column1>
		</Row1>
      
      	<Row2>
  		<Column1>
        <CHEQUE_NUMBER>
					<Type>Number</Type>
					<Title>Cheque No</Title>
					<Size>16</Size>
					
					<Style>SubBodytextCol3</Style>
		</CHEQUE_NUMBER>
		</Column1>
      	</Row2>
  
  		<Row3>
  		<Column1>
  		<LineBreak>
  			<Type>LineBreak</Type>
  		</LineBreak>
  		</Column1>
  		</Row3>
  		
  		<Row4>
         <Column1>
				<ChequeTypeSelection>
						<Type>RadioButton</Type>
						<Options>
							<Option>
								<Content>Series</Content>
								<Checked>0</Checked>
								<Value>Series</Value>
							</Option>
						</Options>
				</ChequeTypeSelection>
				</Column1>
		</Row4>
		
		<Row5>
		<Column1>
			<ChequeNoFrom>
					<Type>Number</Type>
					<Title>From</Title>
					<Size>16</Size>
					<Style>SubBodytextCol3</Style>
			</ChequeNoFrom>
		</Column1>
		</Row5>
		
		<Row6>
		<Column1> 
				<ChequeNoTo>
					<Type>Number</Type>
					<Title>To</Title>
					<Size>16</Size>
					<Style>SubBodytextCol3</Style>
				</ChequeNoTo>
		</Column1>
		</Row6>
		
        </Select_Table>

	<Line2>
		<Type>LineBreak</Type>
	</Line2>

	<REASON_CODE>
		<Type>Options</Type>
		<Title>Reason*</Title>
		<Style>BodyText</Style>
		<Options>
		<mba:forEach items="${ValueObject2}" var="stopCheque" varStatus="position">
				<Option>
					<Content><mba:out value="${stopCheque.description}" /></Content>
					<Value><mba:out value="${stopCheque.code}"/></Value>
					<Selected><mba:if test="${position.index==0}">1</mba:if></Selected>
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
		<Value>Validate</Value>
		<Style>SelectButton</Style>
	</SubmitOnlineRq>

	<REQUESTID>
		<Type>HiddenDisplay</Type>
		<Content>SCR</Content>
	</REQUESTID>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</Stop_Cheques>