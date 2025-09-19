<%@ include file="CommonInclude.jsp" %>
<iPhone_EditSinglePayment>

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
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />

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
		<Content>View Payment Details</Content>
		<Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
	</DashBoard_MainHeaderDisplay>

	<mba:Help/>
	
	<!--<DashBoard_HelpButton>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value></Value>
		<Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
		<ImgSrc>faq_btn.png</ImgSrc>
		<Target Action="New">FMB_Accounts_SearchTransactions</Target>
	</DashBoard_HelpButton>-->

	<DashBoard_SearchButton>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value></Value>
		<Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
		<ImgSrc>More_icon.png</ImgSrc>
		<Target Action="Submit"></Target>
	</DashBoard_SearchButton>

				<SearchTransactionsFormGenericView border="1">
					<Type>Table</Type>
					<Style></Style>
					<Mode View="GenericView" X="9" Y="0" Width="300" Height="275" />
					<Rec1>
						<Frame X="9" Y="40" Width="300" Height="275" Style="" />
						<Column1>

							<FirstHeaderImage>
								<Type>Image</Type>
								<ImgSrc>bg1.png</ImgSrc>
								<AltText></AltText>
								<Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
								<Frame X="0" Y="0" Width="300" Height="275" />
							</FirstHeaderImage>

				<mba:set var="payment" value="${ValueObject4}"></mba:set>
				<mba:set var="selectedBiller" value="${ValueObject9}"></mba:set>
 
 <mba:choose>
 <mba:when test="${payment.destinationEntityType eq 'B'}">
 <SuccessPage_AccountDisplay>
					<Type>Display</Type>
					<Content>To</Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="05" Y="35" Width="200" Height="60" />
				</SuccessPage_AccountDisplay>

				<SuccessPage_AccountValueDisplay>
					<Type>Display</Type>
					<Content>
						<Content><mba:out value="${selectedBiller.billerNickName}" /></Content>
					</Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="90" Y="35" Width="200" Height="60" />
				</SuccessPage_AccountValueDisplay>
 
 </mba:when>
 <mba:otherwise>
				<BENEFICIARY_ID>
					<Type>Custom</Type>
					
					<DataTypeName>Select Biller</DataTypeName>
					<Data>
					
						<Title><mba:out value="${selectedBiller.billerNickName}" /></Title>
						<Value><mba:out name="CREDIT_ACCOUNT_MOD" object="cache" /></Value>
					
				<mba:forEach items="${ValueObject2}" var="biller" varStatus="position">
					
						<Title><mba:out value="${biller.billerNickName}" /></Title>
						<Title>${position.index}</Title>
					
					</mba:forEach>
					</Data>
				</BENEFICIARY_ID>
				</mba:otherwise>
			</mba:choose>
				
				

							<AmountDisplay>
								<Type>Display</Type>
								<Content>Amount</Content>
								<Style>FMB_10.2.1_NormalDisplayStyle</Style>
								<Frame X="5" Y="80" Width="100" Height="40" />
							</AmountDisplay>

							<ENTRY_AMT>
								<Type>Number</Type>
								<Title></Title>
								<Value><mba:out value="${payment.totalAmount}"/></Value>
								<Rqd></Rqd>
								<Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
								<Frame X="90" Y="83" Width="150" Height="30" />
							</ENTRY_AMT>

							<CurrecnyDisplay>
								<Type>Display</Type>
								<Content>Currency</Content>
								<Style>FMB_10.2.1_NormalDisplayStyle</Style>
								<Frame X="5" Y="120" Width="100" Height="30" />
							</CurrecnyDisplay>

							<TXN_CRN>
								<Type>Options</Type>
								<Title></Title>
								<Rqd></Rqd>
								<Options>
									<mba:set var="currency" value="${payment.transactionCurrency}"></mba:set>
						<mba:forEach items="${ValueObject5}" var="cocd" >
						<Option>
							<Content><mba:out value="${cocd.description}"/></Content>
							<Value><mba:out value="${cocd.code}"/></Value>
							<mba:choose>
				<mba:when test="${cocd.description eq currency}">
							<Selected>1</Selected>
							</mba:when>
				</mba:choose>
							</Option>
</mba:forEach>
								</Options>
								<Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
								<Frame X="90" Y="82" Width="100" Height="35" />
							</TXN_CRN>

							<DateDisplay>
								<Type>Display</Type>
								<Content>Date</Content>
								<Style>FMB_10.2.1_NormalDisplayStyle</Style>
								<Frame X="5" Y="155" Width="100" Height="30" />
							</DateDisplay>

							<TXN_DATE>
								<Type>Date</Type>
								<Title></Title>
								<DefDay><mba:out name="DATE_DAY" object="cache" /></DefDay>
            			<DefMonth><mba:out name="DATE_MONTH" object="cache" /></DefMonth>
            			<DefYear><mba:out name="DATE_YEAR" object="cache" /></DefYear>
								<Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
								<Placeholder></Placeholder>
								<ValidationEnabled>False</ValidationEnabled>
								<Frame X="90" Y="157" Width="100" Height="27" />
							</TXN_DATE>

							<RemarkDisplay>
								<Type>Display</Type>
								<Content>Remarks</Content>
								<Style>FMB_10.2.1_NormalDisplayStyle</Style>
								<Frame X="5" Y="185" Width="100" Height="40" />
							</RemarkDisplay>

							<REMARKS>
								<Type>Text</Type>
								<Title></Title>
								<Rqd></Rqd>
								<Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
								<Placeholder></Placeholder>
								<Size>25</Size>
								<Frame X="90" Y="192" Width="175" Height="30" />
							</REMARKS>

							<ButtonContinue>
								<Type>Button</Type>
								<DisplayType>Image</DisplayType>
								<Value>Confirm</Value>
								<Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
								<ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
								<Target Action="Submit"></Target>
								<Frame X="150" Y="235" Width="70" Height="30" />
							</ButtonContinue>

							<ButtonCancel>
								<Type>Button</Type>
								<DisplayType>Image</DisplayType>
								<Value>Cancel</Value>
								<Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
								<ImgSrc>cancel_normal.png</ImgSrc>
								<Target Action="Back">iPhone_PaymentMenu</Target>
								<Frame X="75" Y="235" Width="70" Height="30" />
							</ButtonCancel>

						</Column1>

					</Rec1>

				</SearchTransactionsFormGenericView>
				
				<mba:set var="selectedAccount" value="${ValueObject3}"></mba:set>
				
				<%-- The below tag is changed from INITOR_ID to EDIT_PAYMENT to handle styling issues
				at client side. However the selected value is sent to server with INITOR_ID as param name --%>
				<EDIT_PAYMENT>
					<Type>Custom</Type>
					
					<DataTypeName>Select Account</DataTypeName>
					<Data>
					
						<Title><mba:out value="${selectedAccount.accountNumber}" entity="ACCOUNTID"/></Title>
						<Value><mba:out name="DEBIT_ACCOUNT_MOD" object="cache" /></Value>
					
					
					<mba:forEach items="${ValueObject1}" var="account" varStatus="position">
					
						<Title><mba:out value="${account.accountNumber}" entity="ACCOUNTID"/></Title>
						<Value>${position.index}</Value>
					
					</mba:forEach>
					</Data>
				</EDIT_PAYMENT>
				
			
				
</iPhone_EditSinglePayment>