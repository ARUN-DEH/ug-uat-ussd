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
					<Value></Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnHome</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__HOME__>
			</List>
			<mba:Help/>
			<mba:favorite/>
		</ComboList>
	</Combo1>
      
      <Line>
		<Type>LineBreak</Type>
	</Line>

	<%-- Ticket id : 685998 
		 Fix	   : Modified Style for the UI element seen below the header, 
		 			 for drop down along with Style added BlockStyle and InputFieldStyle   --%>
	
	<Combo1>
	<Type>StructuredCombo</Type>
	<ComboList>
		<List>
			<Text>
				<Type>Display</Type>
				<Content>Select Operative A/c.</Content>
				<Style>clsBodyText</Style>
				<BlockStyle>SCBodytextCol1</BlockStyle>
			</Text>
		</List>
		<List>
			<SELECT_ID>
				<Type>Options</Type>
				<Rqd>True</Rqd>
				<Style>clsBodyText</Style>
				<BlockStyle>SCBodytextCol2</BlockStyle>
				<InputFieldStyle>dropdown_large</InputFieldStyle>
				<Options>
					<Option>
				<Content>Select</Content>
				<Value>-1</Value>
			</Option>
			<mba:forEach items="${cm.cache['VO_FILTERED_ACCT_LIST']}" var="accounts" varStatus="position">
				<Option>
						<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID" /></Content>
						<Value><mba:out value="${position.index}"/></Value>
						<Selected><mba:if test="${position.index==0}">1</mba:if></Selected>
				</Option>
			</mba:forEach>
		</Options>
	</SELECT_ID>
		</List>
	</ComboList>
</Combo1>	 			 
	<Line1>
		<Type>LineBreak</Type>
	</Line1>

	<Select_Table>
		<Type>Table</Type>
		<Style>AccountsDisplayTableStyle</Style>
		<TD_HEAD>
			<Type>Theader</Type>
			<Column1>
			</Column1>
		</TD_HEAD>
			
			<SELECT_TYPEOF_CHEQUE>
				<ChequeTypeSelection>
						<Type>RadioButton</Type>
						<Options>
							<Option>
								<Content>Single</Content>
								<Checked>1</Checked>
								<Value>Single</Value>
							</Option>
						</Options>
				</ChequeTypeSelection>
				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>
				<CHEQUE_NUMBER>
					<Type>Number</Type>
					<Title>Cheque No</Title>
				<Size>16</Size>
				<Rqd>True</Rqd>
				<Style>clsBodyText</Style>
				<BlockStyle>SCBodytextCol2</BlockStyle>
				<InputFieldStyle>txt_large</InputFieldStyle>
				</CHEQUE_NUMBER>
			</SELECT_TYPEOF_CHEQUE>
			<LineBreak>
					<Type>LineBreak</Type>
			</LineBreak>
			
			<SELECT_TYPEOF_CHEQUE>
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
				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>
				<ChequeNoFrom>
					<Type>Number</Type>
					<Title>From</Title>
					<Size>16</Size>
					
					<Style>SubBodytextCol2</Style>
				</ChequeNoFrom>
				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>
				<ChequeNoTo>
					<Type>Number</Type>
					<Title>To</Title>
					<Size>16</Size>
					
				<Style>clsBodyText</Style>
				<BlockStyle>SCBodytextCol2</BlockStyle>
				<InputFieldStyle>txt_large</InputFieldStyle>
					<Style>SubBodytextCol2</Style>
				</ChequeNoTo>
			</SELECT_TYPEOF_CHEQUE>
		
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