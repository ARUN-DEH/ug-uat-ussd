<%@ include file="CommonInclude.jsp" %>
<iPhone_IncompleteCompleteTxnCriteria>

	<NavigationHeader>
		<Type>Navigation</Type>
		<Title></Title>
		<ImgSrc>Finacle_Logo.png</ImgSrc>
		<Style></Style>
	</NavigationHeader>
	
    <mba:mbparam/>
    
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
		<Content>View Transfer Details</Content>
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
		<Target Action="New">
			FMB_10.2.1_Accounts_SearchTransactions
		</Target>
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
		<TargetFrame X="0" Y="75" Width="320" Height="250" />
		<Style>FMB_10.2.1_TransferSegment</Style>
		<Segments>

			<Segment>
				<Title>Incomplete</Title>
				<Selected>1</Selected>

				<SearchTransactionsFormGenericView border="1">
					<Type>Table</Type>
					<Style></Style>
					<Mode View="GenericView" X="10" Y="0" Width="300"
						Height="170" />
					<Rec1>
						<Frame X="10" Y="0" Width="300" Height="170"
							Style="" />
						<Column1>

							<FirstHeaderImage>
								<Type>Image</Type>
								<ImgSrc>bg1.png</ImgSrc>
								<AltText></AltText>
								<Frame X="0" Y="0" Width="300"
									Height="140" />
								<Style>
									FMB_10.2.1_SearchTransaction_GenericBGImage
								</Style>
							</FirstHeaderImage>

<BalanceDisplay>
					<Type>Display</Type>
					<Content>Account Balance :</Content>
					<Style>BalanceDisplayStyle</Style>
					<Frame X="5" Y="25" Width="100" Height="30" />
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
<Frame X="110" Y="25" Width="200" Height="30" />
</SingleDisplay>


							<CancelRq>
								<Type>Button</Type>
								<DisplayType>Image</DisplayType>
								<Value>Cancel</Value>
								<Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
								<ImgSrc>cancel_normal.png</ImgSrc>
								<Target Action="Back">iPhone_TransactionMenu</Target>
								<Frame X="100" Y="100" Width="55" Height="27" />
							</CancelRq>

							<IncompleteTxnReq>
								<Type>Button</Type>
								<DisplayType>Image</DisplayType>
								<Value>Go</Value>
								<Style>FMB_10.2.1_SearchTransactions_GoButton</Style>
								<ImgSrc>go_normal.png</ImgSrc>
								<Target Action="Submit"></Target>
								<Frame X="170" Y="100" Width="45" Height="27" />
							</IncompleteTxnReq>

						</Column1>


					</Rec1>
				</SearchTransactionsFormGenericView>

				<INITOR_ID>
					<Type>Custom</Type>
					<Content>Select Account</Content>
                    <DataTypeName>0|SingleDisplay</DataTypeName>
					<Data>
						<mba:forEach items="${ValueObject1}" var="accounts" >
			            <Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>$-<mba:out value="${accounts.accountBalance}"/></Content>			            
			            <Value><mba:out value="${accounts.accountNumber}"/>|<mba:out value="${accounts.accountType}"/>|<mba:out value="${accounts.bankCode}"/>|<mba:out value="${accounts.branchCode}"/>|<mba:out value="${accounts.currencyCode}"/>|<mba:out value="${accounts.accountNickName}"/>
			            </Value>
			            </mba:forEach>
					</Data>

				</INITOR_ID>



				<DEST_ID>
					<Type>Custom</Type>
					<DataTypeName>Select Beneficiary</DataTypeName>
					<Data>
						<mba:forEach items="${ValueObject2}" var="beneficiaries" >
				        <Content><mba:out value="${beneficiaries.beneficiaryNickName}"/></Content>
						<Value><mba:out value="${beneficiaries.beneficiaryNickName}"/>|<mba:out value="${beneficiaries.payeeListId}"/>|<mba:out value="${beneficiaries.beneficiaryId}"/>|<mba:out value="${beneficiaries.beneficiaryAccountCurrency}"/>|<mba:out value="${beneficiaries.beneficiaryName}"/>|<mba:out value="${beneficiaries.beneficiaryAccountNumber}"/>
						</Value>
				   	    </mba:forEach>
					</Data>

				</DEST_ID>


			</Segment>

			<Segment>
				<Title>Complete</Title>
				<Selected>0</Selected>


				<SearchTransactionsFormGenericView border="1">
					<Type>Table</Type>
					<Style></Style>
					<Mode View="GenericView" X="10" Y="0" Width="300"
						Height="170" />
					<Rec1>
						<Frame X="10" Y="0" Width="300" Height="170"
							Style="" />
						<Column1>

							<FirstHeaderImage>
								<Type>Image</Type>
								<ImgSrc>bg1.png</ImgSrc>
								<AltText></AltText>
								<Frame X="0" Y="0" Width="300"
									Height="140" />
								<Style>
									FMB_10.2.1_SearchTransaction_GenericBGImage
								</Style>
							</FirstHeaderImage>

<BalanceDisplay>
					<Type>Display</Type>
					<Content>Account Balance :</Content>
					<Style>BalanceDisplayStyle</Style>
					<Frame X="5" Y="25" Width="100" Height="30" />
				</BalanceDisplay>

				<RecurringDisplay>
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
<Frame X="110" Y="25" Width="200" Height="30" />
</RecurringDisplay>

							<CancelRq>
								<Type>Button</Type>
								<DisplayType>Image</DisplayType>
								<Value>Cancel</Value>
								<Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
								<ImgSrc>cancel_normal.png</ImgSrc>
								<Target Action="Back">iPhone_TransactionMenu</Target>
								<Frame X="100" Y="100" Width="55" Height="27" />
							</CancelRq>

							<CompleteTxnReq>
								<Type>Button</Type>
								<DisplayType>Image</DisplayType>
								<Value>Go</Value>
								<Style>FMB_10.2.1_SearchTransactions_GoButton</Style>
								<ImgSrc>go_normal.png</ImgSrc>
								<Target Action="Submit"></Target>
								<Frame X="170" Y="100" Width="45" Height="27" />
							</CompleteTxnReq>

						</Column1>


					</Rec1>
				</SearchTransactionsFormGenericView>

				<INITOR_ID>
					<Type>Custom</Type>
					<Content>Select Account</Content>
                    <DataTypeName>0|RecurringDisplay</DataTypeName>
					<Data>
						<mba:forEach items="${ValueObject1}" var="accounts" >
			            <Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>$-<mba:out value="${accounts.accountBalance}"/></Content>			            
			            <Value><mba:out value="${accounts.accountNumber}"/>|<mba:out value="${accounts.accountType}"/>|<mba:out value="${accounts.bankCode}"/>|<mba:out value="${accounts.branchCode}"/>|<mba:out value="${accounts.currencyCode}"/>|<mba:out value="${accounts.accountNickName}"/>
			            </Value>
			            </mba:forEach>
					</Data>

				</INITOR_ID>
 
				<DEST_ID>
					<Type>Custom</Type>
					<DataTypeName>Select Beneficiary</DataTypeName>
					<Data>
						<mba:forEach items="${ValueObject2}" var="beneficiaries" >
				        <Content><mba:out value="${beneficiaries.beneficiaryNickName}"/></Content>
						<Value><mba:out value="${beneficiaries.beneficiaryNickName}"/>|<mba:out value="${beneficiaries.payeeListId}"/>|<mba:out value="${beneficiaries.beneficiaryId}"/>|<mba:out value="${beneficiaries.beneficiaryAccountCurrency}"/>|<mba:out value="${beneficiaries.beneficiaryName}"/>|<mba:out value="${beneficiaries.beneficiaryAccountNumber}"/>
						</Value>
				   	    </mba:forEach>
					</Data>

				</DEST_ID>


			</Segment>

		</Segments>

	</AccountTransferSegment>

<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

</iPhone_IncompleteCompleteTxnCriteria>