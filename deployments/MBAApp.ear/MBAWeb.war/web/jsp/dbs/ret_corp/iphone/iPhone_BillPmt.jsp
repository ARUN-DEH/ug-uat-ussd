<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<iPhone_BillPmt>
	<NavigationHeader>
		<Type>Navigation</Type>
		<Title></Title>
		<ImgSrc>Finacle_Logo.png</ImgSrc>
		<Style></Style>
	</NavigationHeader>

	<LogoutButton>
		<Type>Button</Type>
		<DisplayType>NavigationButton</DisplayType>
		<Alignment>Right</Alignment>
		<Title>Logout</Title>
		<ImgSrc>logout_plain.png</ImgSrc>
		<Target Action="Logout">FutureBank_LoginTabPage</Target>
		<Style>10.2.1_LogoutButtonStyle</Style>
	</LogoutButton>


	<BackButton>
		<Type>Button</Type>
		<DisplayType>NavigationButton</DisplayType>
		<Alignment>Left</Alignment>
		<Title>Back</Title>
		<ImgSrc>back.png</ImgSrc>
		<Target Action="Cancel"></Target>
		<Style>10.2.1_LogoutButtonStyle_Back</Style>
	</BackButton>


	<DashBoard_MainHeader>
		<Type>Image</Type>
		<ImgSrc>tobbar_bg.png</ImgSrc>
		<AltText></AltText>
		<Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
	</DashBoard_MainHeader>

	<DashBoard_MainHeaderDisplay>
		<Type>Display</Type>
		<Content>Bill Payments</Content>
		<Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
	</DashBoard_MainHeaderDisplay>

	<mba:Help/>
	<mba:favorite/>
	<!--<DashBoard_HelpButton>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value></Value>
		<Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
		<ImgSrc>faq_btn.png</ImgSrc>
		<Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
	</DashBoard_HelpButton>-->

	<DashBoard_SearchButton>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value></Value>
		<Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
		<ImgSrc>More_icon.png</ImgSrc>
		<Target Action="Submit"></Target>
	</DashBoard_SearchButton>



	<AccountTransferSegment>
		<Type>SegmentControl</Type>
		<SegmentFrame X="10" Y="35" Width="300" Height="35" />
		<TargetFrame X="0" Y="75" Width="320" Height="350" />
		<Style>FMB_10.2.1_TransferSegment</Style>
		<Segments>

			<Segment>
				<Title>Single Payment</Title>
				<Selected>1</Selected>

				<SearchTransactionsFormGenericView
					border="1">
					<Type>Table</Type>
					<Style></Style>
					<Mode View="GenericView" X="9" Y="0" Width="300" Height="350" />
					<Rec1>
						<Frame X="9" Y="0" Width="300" Height="350" Style="" />
						<Column1>


							<FirstHeaderImage>
								<Type>Image</Type>
								<ImgSrc>bg1.png</ImgSrc>
								<AltText></AltText>
								<Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
								<Frame X="0" Y="0" Width="300" Height="310" />
							</FirstHeaderImage>
							
							<mba:set var="ACCIDX" value="${cm.cache['accountIndex']}"/>

							<INITOR_ID>
								<Type>Custom</Type>
								 <Content>Select Account</Content>
                    <DataTypeName>0|SingleDisplay</DataTypeName>
								<Data>
							
									<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
										<Content>
											<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>$-<mba:out value="${accounts.accountBalance}"/>
										</Content>
										<Value><mba:out value="${accounts.accountNumber}" />|<mba:out value="${accounts.accountType}" />|<mba:out value="${accounts.bankCode}" />|<mba:out value="${accounts.branchCode}" />|<mba:out value="${accounts.currencyCode}" />|<mba:out value="${accounts.accountNickName}" /></Value>
									</mba:forEach>
								</Data>

							</INITOR_ID>
							
							<BalanceDisplay>
<Type>Display</Type>
<Content>Account Balance :</Content>
<Style>BalanceDisplayStyle</Style>
<Frame X="5" Y="30" Width="100" Height="30" />
</BalanceDisplay>

<SingleDisplay>
<Type>Display</Type>
<mba:forEach items="${ValueObject1}" var="AccDetails" varStatus="RowCount">
<mba:if test="${ACCIDX eq RowCount.index}">
<Content><mba:out value="${AccDetails.accountBalance}"/></Content>
</mba:if>
<mba:if test="${ACCIDX eq null}">
<Content><mba:out value="${AccDetails.accountBalance}"/></Content>
</mba:if>
</mba:forEach>
<Style>BalanceDisplayStyle</Style>
<Frame X="110" Y="30" Width="200" Height="30" />
</SingleDisplay>

							<BILL_ID>
								<Type>Custom</Type>
								<DataTypeName>Select Biller</DataTypeName>
								<Data>
									<mba:forEach items="${ValueObject2}" var="biller" varStatus="position">
										<Content>
											<mba:out value="${biller.billerNickName}" />
										</Content>
										<Value>${biller.index}</Value>
									</mba:forEach>
								</Data>
							</BILL_ID>




							<AmountDisplay>
								<Type>Display</Type>
								<Content>Amount</Content>
								<Style>FMB_10.2.1_NormalDisplayStyle</Style>
								<Frame X="5" Y="90" Width="100" Height="40" />
							</AmountDisplay>

							<ENTRY_AMT>
								<Type>Number</Type>
								<Title></Title>
								<Rqd>True</Rqd>
								<Value></Value>
								<Size>16</Size>
								<Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
								<Placeholder>0.00</Placeholder>
								<Frame X="90" Y="91" Width="190" Height="30" />
							</ENTRY_AMT>
							<!--
								<CurrencyDisplay> <Type>Display</Type> <Content>INR</Content>
								<Style>FMB_10.2.1_NormalDisplayStyle</Style> <Frame X="255"
								Y="83" Width="45" Height="30" /> </CurrencyDisplay>
							-->

							<CurrencyDisplay>
								<Type>Display</Type>
								<Content>Currency</Content>
								<Style>FMB_10.2.1_NormalDisplayStyle</Style>
								<Frame X="5" Y="130" Width="100" Height="30" />
							</CurrencyDisplay>


							<TXN_CRN>
								<Type>Options</Type>
								<Title></Title>
								<Rqd></Rqd>
								<Options>
									
									<mba:forEach items="${ValueObject3}" var="cocd">
										<Option>
											<Content>
												<mba:out value="${cocd.description}" />
											</Content>
											<Value><mba:out value="${cocd.code}" /></Value>
										</Option>
									</mba:forEach>
								</Options>
								<Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
								<Placeholder></Placeholder>
								<Frame X="90" Y="90" Width="100" Height="35" />
							</TXN_CRN>



							<DateDisplay>
								<Type>Display</Type>
								<Content>Date</Content>
								<Style>FMB_10.2.1_NormalDisplayStyle</Style>
								<Frame X="5" Y="167" Width="100" Height="30" />

							</DateDisplay>

							<TXN_DATE>
								<Type>Date</Type>
								<Title></Title>
								<DefDay></DefDay>
								<DefMonth></DefMonth>
								<DefYear></DefYear>
								<Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
								<Placeholder></Placeholder>
								<ValidationEnabled>False</ValidationEnabled>
								<Frame X="90" Y="166" Width="100" Height="30" />
							</TXN_DATE>





							<!--
								<InstallmentsDisplay> <Type>Display</Type>
								<Content>Installments:</Content>
								<Style>FMB_10.2.1_NormalDisplayStyle</Style> <Frame X="5"
								Y="312" Width="100" Height="30" /> </InstallmentsDisplay>



								<InstallmentsTextField> <Type>Text</Type> <Title></Title>
								<Value></Value> <Size></Size> <Rqd></Rqd>
								<Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
								<Placeholder></Placeholder> <Frame X="90" Y="312" Width="175"
								Height="30" /> </InstallmentsTextField> <InstallmentsSelection>
								<Type>Options</Type> <Title></Title> <Rqd></Rqd> <Options>
								<Option> <Content>1000</Content> <Value>1</Value>
								<Selected>0</Selected> </Option> <Option>
								<Content>2000</Content> <Value>2</Value> <Selected>0</Selected>
								</Option> </Options>
								<Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
								<Placeholder>Select</Placeholder> <Frame X="90" Y="350"
								Width="100" Height="40" /> </InstallmentsSelection>
							-->



							<RemarkDisplay>
								<Type>Display</Type>
								<Content>Remarks</Content>
								<Style>FMB_10.2.1_NormalDisplayStyle</Style>
								<Frame X="5" Y="197" Width="100" Height="40" />
							</RemarkDisplay>

							<ENTRY_REMARKS>
								<Type>Text</Type>
								<Title></Title>
								<Value></Value>
								<Size>25</Size>
								<Rqd></Rqd>
								<Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
								<Placeholder></Placeholder>
								<Frame X="90" Y="205" Width="190" Height="30" />
							</ENTRY_REMARKS>

							<CancelButton>
								<Type>Button</Type>
								<DisplayType>Image</DisplayType>
								<Value>Cancel</Value>
								<Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
								<ImgSrc>cancel_normal.png</ImgSrc>
								<Target Action="Back"></Target>
								<Frame X="75" Y="260" Width="70" Height="30" />
							</CancelButton>

							<SinglePmtRq>
								<Type>Button</Type>
								<DisplayType>Image</DisplayType>
								<Value>Continue</Value>
								<Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
								<ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
								<Target Action="Submit"></Target>

								<Frame X="150" Y="260" Width="70" Height="30" />
							</SinglePmtRq>







						</Column1>


					</Rec1>
				</SearchTransactionsFormGenericView>

			</Segment>

			<Segment>
				<Title>Recurring Payment</Title>
				<Selected>0</Selected>

				<SearchTransactionsFormGenericView
					border="1">
					<Type>Table</Type>
					<Style></Style>
					<Mode View="GenericView" X="9" Y="0" Width="300" Height="530" />
					<Rec1>
						<Frame X="9" Y="0" Width="300" Height="530" Style="" />
						<Column1>


							<FirstHeaderImage>
								<Type>Image</Type>
								<ImgSrc>bg1.png</ImgSrc>
								<AltText></AltText>
								<Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
								<Frame X="0" Y="0" Width="300" Height="530" />
							</FirstHeaderImage>
							
							<mba:set var="ACCIDX" value="${cm.cache['accountIndex']}"/>

							<INITOR_ID>
								<Type>Custom</Type>
						<Content>Select Account</Content>
                 <DataTypeName>0|ToRecurringDisplay</DataTypeName>
								<Data>
							
									<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
										<Content>
											<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>$-<mba:out value="${accounts.accountBalance}"/>
										</Content>
										<Value><mba:out value="${accounts.accountNumber}" />|<mba:out value="${accounts.accountType}" />|<mba:out value="${accounts.bankCode}" />|<mba:out value="${accounts.branchCode}" />|<mba:out value="${accounts.currencyCode}" />|<mba:out value="${accounts.accountNickName}" /></Value>
									</mba:forEach>
								</Data>

							</INITOR_ID>
							
							<BalanceDisplay1>
<Type>Display</Type>
<Content>Account Balance :</Content>
<Style>BalanceDisplayStyle</Style>
<Frame X="5" Y="30" Width="100" Height="30" />
</BalanceDisplay1>

<ToRecurringDisplay>
<Type>Display</Type>
<mba:forEach items="${ValueObject1}" var="AccDetails" varStatus="RowCount">
<mba:if test="${ACCIDX eq RowCount.index}">
<Content><mba:out value="${AccDetails.accountBalance}"/></Content>
</mba:if>
<mba:if test="${ACCIDX eq null}">
<Content><mba:out value="${AccDetails.accountBalance}"/></Content>
</mba:if>
</mba:forEach>
<Style>BalanceDisplayStyle</Style>
<Frame X="110" Y="30" Width="200" Height="30" />
</ToRecurringDisplay>

							<BILL_ID>
								<Type>Custom</Type>
								<DataTypeName>Select Biller</DataTypeName>
								<Data>
									<mba:forEach items="${ValueObject2}" var="biller" varStatus="position">
										<Content>
											<mba:out value="${biller.billerNickName}" />
										</Content>
										<Value>${biller.index}</Value>
									</mba:forEach>
								</Data>
							</BILL_ID>


							<AmountDisplay>
								<Type>Display</Type>
								<Content>Amount</Content>
								<Style>FMB_10.2.1_NormalDisplayStyle</Style>
								<Frame X="5" Y="88" Width="100" Height="40" />
							</AmountDisplay>

							<ENTRY_AMT>
								<Type>Number</Type>
								<Title></Title>
								<Rqd>True</Rqd>
								<Size>16</Size>
								<Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
								<Placeholder>0.00</Placeholder>
								<Frame X="90" Y="90" Width="190" Height="30" />
							</ENTRY_AMT>
							<!--
								<INRDisplay> <Type>Display</Type> <Content>INR</Content>
								<Style>FMB_10.2.1_NormalDisplayStyle</Style> <Frame X="255"
								Y="78" Width="100" Height="40" /> </INRDisplay>
							-->
							<CurrencyDisplay>
								<Type>Display</Type>
								<Content>Currency</Content>
								<Style>FMB_10.2.1_NormalDisplayStyle</Style>
								<Frame X="5" Y="130" Width="100" Height="30" />
							</CurrencyDisplay>


							<TXN_CRN>
								<Type>Options</Type>
								<Title></Title>
								<Rqd></Rqd>
								<Options>
									
									<mba:forEach items="${ValueObject3}" var="cocd">
										<Option>
											<Content>
												<mba:out value="${cocd.description}" />
											</Content>
											<Value><mba:out value="${cocd.code}" /></Value>
										</Option>
									</mba:forEach>
								</Options>
								<Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
								<Placeholder></Placeholder>
								<Frame X="90" Y="88" Width="100" Height="35" />
							</TXN_CRN>

							<FrequencyDisplay>
								<Type>Display</Type>
								<Content>Frequency</Content>
								<Style>FMB_10.2.1_NormalDisplayStyle</Style>
								<Frame X="5" Y="163" Width="100" Height="30" />
							</FrequencyDisplay>


							<REC_FREQ>
								<Type>Options</Type>
								<Title></Title>
								<Rqd></Rqd>
								<Options>
									
									<mba:forEach items="${ValueObject5}" var="cocd">
										<Option>
											<Content>
												<mba:out value="${cocd.description}" />
											</Content>
											<Value><mba:out value="${cocd.code}" /></Value>
										</Option>
									</mba:forEach>
								</Options>
								<Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
								<Placeholder></Placeholder>
								<Frame X="90" Y="124" Width="100" Height="35" />
							</REC_FREQ>


							<AmountDisplay>
								<Type>Display</Type>
								<Content>No. of Days</Content>
								<Style>FMB_10.2.1_NormalDisplayStyle</Style>
								<Frame X="5" Y="197" Width="70" Height="20" />
							</AmountDisplay>

							<REC_NDAYS>
								<Type>Number</Type>
								<Title></Title>
								<Rqd></Rqd>
								<Size>5</Size>
								<Style>FMB_10.2.1_SearchTransactions_TextStyleThree</Style>
								<Placeholder>Enter if the Frequency is Every 'N' Days</Placeholder>
								<Frame X="90" Y="201" Width="180" Height="30" />
							</REC_NDAYS>


							<HolidayDisplay>
								<Type>Display</Type>
								<Content>Holiday</Content>
								<Style>FMB_10.2.1_NormalDisplayStyle</Style>
								<Frame X="5" Y="265" Width="100" Height="40" />
							</HolidayDisplay>

							<Holiday_Criteria>
								<Type word-wrap="True">RadioButton</Type>
								<Title></Title>
								<DisplayStyle>OBO</DisplayStyle>
								<Options>
								    <mba:set  var="firstIndex" value="0"></mba:set>
									<mba:forEach items="${ValueObject4}" var="cocd" varStatus="position">
										<Option>
											<Content><mba:out value="${cocd.description}" /></Content>
											<Value><mba:out value="${cocd.code}" /></Value>
											<mba:choose>
                                             	<mba:when test="${position.index eq firstIndex}">
                                             	<Checked>1</Checked>
                                             	</mba:when>
                                            </mba:choose>											
										</Option>
									</mba:forEach>
								</Options>
								<Style>RadioButtonStyleGrey</Style>
								<Frame X="90" Y="245" Width="210" Height="120" />
							</Holiday_Criteria>


							<DateDisplay>
								<Type>Display</Type>
								<Content>Date</Content>
								<Style>FMB_10.2.1_NormalDisplayStyle</Style>
								<Frame X="5" Y="240" Width="100" Height="30" />

							</DateDisplay>

							<TXN_DATE>
								<Type>Date</Type>
								<Title></Title>
								<DefDay></DefDay>
								<DefMonth></DefMonth>
								<DefYear></DefYear>
								<Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
								<Placeholder></Placeholder>
								<ValidationEnabled>False</ValidationEnabled>
								<Frame X="90" Y="238" Width="100" Height="30" />
							</TXN_DATE>



							<!--
								<BeforeDisplay> <Type>Display</Type> <Content>Before</Content>
								<Style>FMB_10.2.1_NormalDisplayStyle</Style> <Frame X="130"
								Y="255" Width="100" Height="40" /> </BeforeDisplay>



								<AfterDisplay> <Type>Display</Type> <Content>After</Content>
								<Style>FMB_10.2.1_NormalDisplayStyle</Style> <Frame X="130"
								Y="275" Width="100" Height="40" /> </AfterDisplay>



								<AfterDisplay> <Type>Display</Type> <Content>Don't Pay</Content>
								<Style>FMB_10.2.1_NormalDisplayStyle</Style> <Frame X="130"
								Y="295" Width="100" Height="40" /> </AfterDisplay>
							-->
							<InstallmentsDisplay>
								<Type>Display</Type>
								<Content>Installments</Content>
								<Style>FMB_10.2.1_NormalDisplayStyle</Style>
								<Frame X="5" Y="400" Width="100" Height="30" />
							</InstallmentsDisplay>


							<!-- Fix for ticket 648742. Datatype changed from Text to Number -->

							<REC_INSTLMNT>
								<Type>Number</Type>
								<Title></Title>
								<Value></Value>
								<Size>5</Size>
								<Rqd></Rqd>
								<Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
								<Placeholder></Placeholder>
								<Frame X="90" Y="400" Width="100" Height="30" />
							</REC_INSTLMNT>


							<!--
								<InstallmentsSelection> <Type>Options</Type> <Title></Title>
								<Rqd></Rqd> <Options> <Option> <Content>1000</Content>
								<Value>1</Value> <Selected>0</Selected> </Option> <Option>
								<Content>2000</Content> <Value>2</Value> <Selected>0</Selected>
								</Option> </Options>
								<Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
								<Placeholder>Select</Placeholder> <Frame X="90" Y="350"
								Width="100" Height="40" /> </InstallmentsSelection>
							-->



							<RemarkDisplay>
								<Type>Display</Type>
								<Content>Remarks</Content>
								<Style>FMB_10.2.1_NormalDisplayStyle</Style>
								<Frame X="5" Y="440" Width="100" Height="40" />
							</RemarkDisplay>

							<ENTRY_REMARKS>
								<Type>Text</Type>
								<Title></Title>
								<Value></Value>
								<Size>25</Size>
								<Rqd></Rqd>
								<Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
								<Placeholder></Placeholder>
								<Frame X="90" Y="440" Width="190" Height="30" />
							</ENTRY_REMARKS>



							<CancelButton>
								<Type>Button</Type>
								<DisplayType>Image</DisplayType>
								<Value>Cancel</Value>
								<Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
								<ImgSrc>cancel_normal.png</ImgSrc>
								<Target Action="Back"></Target>
								<Frame X="75" Y="480" Width="70" Height="30" />
							</CancelButton>

							<RecurringPmtRq>
								<Type>Button</Type>
								<DisplayType>Image</DisplayType>
								<Value>Continue</Value>
								<Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
								<ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
								<Target Action="Submit"></Target>

								<Frame X="150" Y="480" Width="70" Height="30" />
							</RecurringPmtRq>


						</Column1>


					</Rec1>
				</SearchTransactionsFormGenericView>


			</Segment>

		</Segments>

	</AccountTransferSegment>

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />
<UserType>
		<Type>HiddenDisplay</Type>
		<Content><mba:out name="USER_TYPE" object="cache" scope="session"/></Content>
		</UserType>
</iPhone_BillPmt>