<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<c:set var="transactionDetails" value="${requestScope['UI_CACHE_MANAGER'].cache['SELECTED_TXN']}"/>
<c:set var="delim" value="|" scope="request"></c:set>
<Stop_ScheduledTxn_Submit>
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
                              <Content>Stop Scheduled Transaction</Content> <!-- 1024 recon -->
                              <Style>headerText</Style>
                        </Step1>
                  </List>

                  <List>
                        <LogOut>
                              <Type>Button</Type>
                              <BtnValue>Logout</BtnValue>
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
                              <BtnValue>Home</BtnValue>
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
	<Combo1>
			<Type>Combo</Type>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>From A/C</Content>
						<Style>BodytextCol1</Style>
					</Text>
				</List>
				<List>
					<Text>
						<Type>Display</Type>
						<Content><mba:out name="FROM_ACCOUNT" object="cache" entity="ACCOUNTID"/></Content>
						<Style>BodytextCol2</Style>
					</Text>
				</List>
			</ComboList>
	</Combo1>
	<linebreak>
				<Type>LineBreak</Type>
	</linebreak>
	
	<!-- biller added for 645963 --> <!-- 1024 recon -->
	<c:set var="TranType"  value="${requestScope['UI_CACHE_MANAGER'].cache['Hidden']}" />
				<c:if test="${TranType=='XFR'}">
	<Combo1>
			<Type>Combo</Type>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>To A/C</Content>
						<Style>BodytextCol1</Style>
					</Text>
				</List>
				<List>
					<Text>
						<Type>Display</Type>
						<Content><mba:out name="TO_ACCOUNT" object="cache" entity="ACCOUNTID"/></Content>
						
						<Style>BodytextCol2</Style>
					</Text>
				</List>
			</ComboList>
	</Combo1>
	</c:if>
	
				<c:if test="${TranType=='PMT'}">
	<Combo1>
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
						<Content><mba:out name="BILLER_NAME" object="cache" /></Content>
						
						<Style>BodytextCol2</Style>
					</Text>
				</List>
			</ComboList>
	</Combo1>
	</c:if>
	<linebreak>
				<Type>LineBreak</Type>
	</linebreak>
	<%-- <Combo2>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>To A/c</Content>
					<Style>BodytextCol1</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
                    <Content><mba:out value="${fn:split(transactionDetails,delim)[6]}" entity="ACCOUNTID"/></Content>
					<Style>BodytextCol2</Style>
				</Text>
			</List>
		</ComboList>
	</Combo2>
	<linebreak>
			<Type>LineBreak</Type>
	</linebreak> --%>
	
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
					<Content><mba:out name="AMOUNT" object="cache"/></Content>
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
						<Content>Transaction Date</Content>
						<Style>BodytextCol1</Style>
					</Text>
				</List>
				<List>
					<Text>
						<Type>Display</Type>
						<Content><mba:out name="TXN_DATE" object="cache"/></Content>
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
							<Content>Currency</Content>
							<Style>BodytextCol1</Style>
						</Text>
					</List>
					<List>
						<Text>
							<Type>Display</Type>
							<Content><mba:out name="CURRENCY" object="cache"/></Content>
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
							<Content>Remarks</Content>
							<Style>BodytextCol1</Style>
						</Text>
					</List>
					
					<List>
						<Remarks>
							<Type>Text</Type>
							<Value></Value>
							<Size>25</Size>
							<Style>BodytextCol2</Style>
						</Remarks>
					</List>
				</ComboList>
	</Combo6>
	
	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>
	<mba:authorization/>
	
	<TXN_TYPE>
			<Type>HiddenDisplay</Type>
			<Content><mba:out name="Hidden" object="cache" /></Content>
	</TXN_TYPE>
	<ReferenceID>
			<Type>HiddenDisplay</Type>
			<Content><mba:out name="REFERENCE_NUM" object="cache"/></Content>
	</ReferenceID>
	<FrequencyType>
			<Type>HiddenDisplay</Type>
			<Content>O</Content>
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
</Stop_ScheduledTxn_Submit>
