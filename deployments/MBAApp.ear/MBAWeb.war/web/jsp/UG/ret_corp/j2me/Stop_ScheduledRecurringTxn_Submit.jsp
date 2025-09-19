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
					<BtnValue>Back</BtnValue>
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
					<Content>Stop Scheduled Recurring Transaction</Content>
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
      
	  <helpPage>
      <Type>HiddenDisplay</Type>
      <Content>Stop_ScheduledRecurringTxn_Submit</Content>
     </helpPage>
	  
      <Line>
		<Type>LineBreak</Type>
	</Line>
	<!-- from account and biller name added for ticket 645963 --> <!-- 1024 recon -->
	<mba:set var="transfer" value="${ValueObject4}"/>
	<Combo1>
			<Type>Combo</Type>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>From A/c</Content>
						<Style>BodytextCol1</Style>
					</Text>
				</List>
				<List>
					<Text>
						<Type>Display</Type>
						<%-- <Content>${fn:split(transactionDetails,delim)[1] }</Content> --%>
						<!-- <Content><mba:out value="${fn:split(transactionDetails,delim)[1]}" entity="ACCOUNTID"/></Content> -->
						<Content><mba:out value="${transfer.initiatorsAccountId}" entity="ACCOUNTID"/></Content> <!--  1024 recon -->
						
						<Style>BodytextCol2</Style>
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
				<Space1>
					<Type>Space</Type>
					<Value>&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;
					</Value>
				</Space1>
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
	</linebreak>-->
	<Combo2>
			<Type>Combo</Type>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>Date</Content>
						<Style>BodytextCol1</Style>
					</Text>
				</List>
				<List>
					<Text>
						<Type>Display</Type>
						<Content><mba:out value="${transfer.transactionDate}"/></Content>
						
						<Style>BodytextCol2</Style>
					</Text>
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
					<Content>Amount</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${transfer.totalAmount}"/></Content>
					
					<Style>BodytextCol2</Style>
				</Text>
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
					<Content>Currency</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${transfer.transactionCurrency}"/></Content>
					<Style>BodytextCol2</Style>
				</Text>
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
						<Content>Frequency</Content>
						<Style>BodytextCol1</Style>
					</Text>
				</List>
				<List>
					<Text>
						<Type>Display</Type>
						<Content><mba:out value="${transfer.recurringFrequency}"/></Content>
						<Style>BodytextCol2</Style>
					</Text>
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
							<Content>Installments</Content>
							<Style>BodytextCol1</Style>
						</Text>
					</List>
					<List>
						<Text>
							<Type>Display</Type>
							<Content><mba:out value="${transfer.noOfInstallments}"/></Content>
							<Style>BodytextCol2</Style>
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
			        <Space>
				   <Type>Space</Type>
				    <Value>&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;</Value>
			       </Space>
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
				<Type>Combo</Type>
				<ComboList>
					<List>
						<Text>
							<Type>Display</Type>
							<Content>Remarks</Content>
							<Style>BodytextCol1</Style>
						</Text>
					</List>
					<List>
			        <Space>
				   <Type>Space</Type>
				    <Value>&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;&amp;#160;</Value>
			       </Space>
		          </List>
					<List>
						<Remarks>
							<Type>Text</Type>
							<Size>25</Size>
							<Value></Value>
							<Style>BodytextCol2</Style>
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
			
			<!-- 1024 recon -->
			<mba:choose> 
				<mba:when test="${transfer.hostReferenceNumber ne ''&& not empty(transfer.hostReferenceNumber)}" >
					
						<Content><mba:out value="${transfer.hostReferenceNumber}" /></Content>
					
					</mba:when>
					
					<mbatherwise>
					
						<Content><mba:out value="${transfer.referenceId}"/></Content>
					
					</mbatherwise>
					
			</mba:choose>
			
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