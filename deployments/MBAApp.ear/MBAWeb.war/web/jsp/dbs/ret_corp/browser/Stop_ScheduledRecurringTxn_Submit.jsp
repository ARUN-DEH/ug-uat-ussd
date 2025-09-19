<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<c:set var="transactionDetails" value="${requestScope['UI_CACHE_MANAGER'].cache['REF_ID']}"/>
<c:set var="delim" value="|" scope="request"></c:set>
<Stop_ScheduledRecurringTxn_Submit>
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
					<Content>Stop Scheduled Recurring Transaction</Content>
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

		</ComboList>
	</Combo1>
      
	  <helpPage>
      <Type>HiddenDisplay</Type>
      <Content>Stop_ScheduledRecurringTxn_Submit</Content>
     </helpPage>
	  
      <Line>
		<Type>LineBreak</Type>
	</Line>
	<mba:set var="transfer" value="${ValueObject4}"/>
	<!-- from account and biller name added for ticket 645963 --> <!-- 1024 recon -->
	<%-- Ticket id : 685998 
		 Fix	   : Modified Style for the UI element seen below the header, 
		 			 for drop down along with Style added BlockStyle and InputFieldStyle   --%>
	<Combo1>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>From A/c</Content>
						<Style>clsBodyText</Style>
						<BlockStyle>SCBodytextCol1</BlockStyle>
					</Text>
				</List>
				
				<List>
					<Text>
						<Type>Display</Type>
						<%-- <Content>${fn:split(transactionDetails,delim)[1] }</Content> --%>
						<!--  <Content><mba:out value="${fn:split(transactionDetails,delim)[1]}" entity="ACCOUNTID"/></Content> -->
						<Content><mba:out value="${transfer.initiatorsAccountId}" entity="ACCOUNTID"/></Content>   <!-- 1024 recon -->
						<Style>clsBodyText</Style>
						<BlockStyle>SCBodytextCol1</BlockStyle>
					</Text>
				</List>
			</ComboList>
	</Combo1>
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	<!--  <Combo1_BillerName>
			<Type>Combo</Type>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>Biller name</Content>
						<Style>BodytextCol1</Style>
					</Text>
				</List>
				
				<List>
					<Text>
						<Type>Display</Type>
						<Content><mba:out name="selectedBillerName" object="cache" /></Content>
					    <Style>BodytextCol2</Style>
					</Text>
				</List>
			</ComboList>
	</Combo1_BillerName>
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak> -->
	
	<Combo2>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>Date</Content>
						<Style>clsBodyText</Style>
						<BlockStyle>SCBodytextCol1</BlockStyle>
					</Text>
				</List>
				
				<List>
					<Text>
						<Type>Display</Type>
						<Content><mba:out value="${transfer.transactionDate}"/></Content>
						<BlockStyle>SCBodytextCol1</BlockStyle>
						<Style>clsBodyText</Style>
					</Text>
				</List>
			</ComboList>
	</Combo2>
	
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	<Combo3>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Amount</Content>
					<Style>clsBodyText</Style>
					<BlockStyle>SCBodytextCol1</BlockStyle>
				</Text>
			</List>
			
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${transfer.totalAmount}"/></Content>
					<BlockStyle>SCBodytextCol1</BlockStyle>
					<Style>clsBodyText</Style>
				</Text>
			</List>
		</ComboList>
	</Combo3>
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	
	<Combo4>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Currency</Content>
					<Style>clsBodyText</Style>
					<BlockStyle>SCBodytextCol1</BlockStyle>
				</Text>
			</List>
			
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${transfer.transactionCurrency}"/></Content>
					<Style>clsBodyText</Style>
					<BlockStyle>SCBodytextCol1</BlockStyle>
				</Text>
			</List>
		</ComboList>
	</Combo4>
	
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak>
	<Combo5>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>Frequency</Content>
						<Style>clsBodyText</Style>
						<BlockStyle>SCBodytextCol1</BlockStyle>
					</Text>
				</List>
				
				<List>
					<Text>
						<Type>Display</Type>
						<Content><mba:out value="${transfer.recurringFrequency}"/></Content>
						<Style>clsBodyText</Style>
						<BlockStyle>SCBodytextCol1</BlockStyle>
					</Text>
				</List>
			</ComboList>
	</Combo5>
	<linebreak>
				<Type>LineBreak</Type>
	</linebreak>
	<Combo6>
				<Type>StructuredCombo</Type>
				<ComboList>
					<List>
						<Text>
							<Type>Display</Type>
							<Content>Installments</Content>
							<Style>clsBodyText</Style>
							<BlockStyle>SCBodytextCol1</BlockStyle>
						</Text>
					</List>
					
					<List>
						<Text>
							<Type>Display</Type>
							<Content><mba:out value="${transfer.noOfInstallments}"/></Content>
							<Style>clsBodyText</Style>
							<BlockStyle>SCBodytextCol1</BlockStyle>
						</Text>
					</List>
				</ComboList>
	</Combo6>
	
	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>
	
	<mba:choose>
		<mba:when test="${cm.cache['StopSelect'] eq 'I'}">
	<Combo8>
				<Type>Combo</Type>
				<ComboList>
					<List>
						<Text>
							<Type>Display</Type>
							<Content>Due Instance Transaction Date</Content>
							<Style>BodytextCol1</Style>
						</Text>
					</List>
					
					<List>
						<Text>
							<Type>Display</Type>
							<Content><mba:out object="cache" name="STOP_INSTANCE"/></Content>
							<Style>BodytextCol2</Style>
						</Text>
					</List>
				</ComboList>
	</Combo8>
	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>
	</mba:when>
	</mba:choose>
	
	<Combo7>
				<Type>StructuredCombo</Type>
				<ComboList>
					<List>
						<Text>
							<Type>Display</Type>
							<Content>Remarks</Content>
							<Style>clsBodyText</Style>
							<BlockStyle>SCBodytextCol1</BlockStyle>
						</Text>
					</List>
					
					<List>
						<Remarks>
							<Type>Text</Type>
							<Size>25</Size>
							<Value></Value>
							<Style>clsBodyText</Style>
							<BlockStyle>SCBodytextCol1</BlockStyle>
						</Remarks>
					</List>
				</ComboList>
	</Combo7>
	
	
		
	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>
	<mba:authorization/>
	<TXN_TYPE>
			<Type>HiddenDisplay</Type>
			<Content><mba:out name="TXN_TYPE" object="cache" /></Content>
	</TXN_TYPE>
	<ReferenceID>
			<Type>HiddenDisplay</Type>
			<!-- 1024 recon start -->
			<mba:choose>

					<mba:when test="${transfer.hostReferenceNumber ne ''&& not empty(transfer.hostReferenceNumber)}" >
					
						<Content><mba:out value="${transfer.hostReferenceNumber}" /></Content>
					
					</mba:when>
					
					<mba:otherwise>
					
						<Content><mba:out value="${transfer.referenceId}"/></Content>
					
					</mba:otherwise>
					
			</mba:choose>
			<!-- 1024 recon start -->
			<!--  <Content>${fn:split(transactionDetails,delim)[0] }</Content> -->
	</ReferenceID>
		<FrequencyType>
			<Type>HiddenDisplay</Type>
			<Content>R</Content>
	</FrequencyType>
	<ConfirmRq>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Submit</Value>
		<BtnValue>Submit</BtnValue>
		<ValidationEnabled>True</ValidationEnabled>
		<Style>SelectButton</Style>
	</ConfirmRq>

	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</Stop_ScheduledRecurringTxn_Submit>