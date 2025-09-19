<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<StopChequesPreviewConfirmation>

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
	
	<mba:set var="account" value="${cm.cache['SELECTED_ACCT']}"></mba:set>
	<Combo1>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Account No.</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<AcctNo>
					<Type>Display</Type>
					<Content><mba:out value="${account.accountNumber}" entity="ACCOUNTID"/></Content>
					<Style>BodytextCol2</Style>
				</AcctNo>
			</List>
		</ComboList>
	</Combo1>
	
	<mba:choose>
		<mba:when test="${cm.cache['ChequeTypeSelection'] eq 'Single'}">
	<Text>
		<Type>Display</Type>
		<Content>Stop Single Cheque</Content>
		<Style>BodytextCol1</Style>
	</Text>
	<Combo2>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Cheque No.</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<TextChq>
					<Type>Display</Type>
					<Content><mba:out name="CHEQUE_NUMBER" object="cache" /></Content>
					<Style>BodytextCol2</Style>
				</TextChq>
			</List>
		</ComboList>
	</Combo2>
	
	</mba:when>
	<mba:otherwise>
	<Text>
		<Type>Display</Type>
		<Content>Stop Cheque Series</Content>
		<Style>BodytextCol1</Style>
	</Text>
	
	<Combo2>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>From</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<TextFrom>
					<Type>Display</Type>
					<Content><mba:out name="ChequeNoFrom" object="cache" /></Content>
					<Style>BodytextCol2</Style>
				</TextFrom>
			</List>
		</ComboList>
	</Combo2>
	
	<Combo2>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>To</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<TextTo>
					<Type>Display</Type>
					<Content><mba:out name="ChequeNoTo" object="cache" /></Content>
					<Style>BodytextCol2</Style>
				</TextTo>
			</List>
		</ComboList>
	</Combo2>
	
	</mba:otherwise>
	</mba:choose>
	
	<Combo3>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Reason</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<ReasonDisp>
					<Type>Display</Type>
					<Content><mba:out name="REASON_CODE_DISPLAY" object="cache" /></Content>
					<Style>BodytextCol2</Style>
				</ReasonDisp>
			</List>
		</ComboList>
	</Combo3>
	
	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>
	
	<mba:authorization/>

	<TransRq>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Submit</Value>
		<ValidationEnabled>True</ValidationEnabled>
		<Style>SelectButton</Style>
	</TransRq>
	
		<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</StopChequesPreviewConfirmation>
