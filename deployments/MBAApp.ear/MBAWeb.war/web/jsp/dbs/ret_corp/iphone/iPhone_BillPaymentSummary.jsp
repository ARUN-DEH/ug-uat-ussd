<%@ include file="CommonInclude.jsp" %>
<iPhone_BillPaymentSummary>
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
		<Content>Bill Payments</Content>
		<Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
	</DashBoard_MainHeaderDisplay>

	<!--<DashBoard_HelpButton>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value></Value>
		<Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
		<ImgSrc>faq_btn.png</ImgSrc>
		<Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
	</DashBoard_HelpButton>-->
	
	<mba:Help/>

	<DashBoard_SearchButton>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value></Value>
		<Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
		<ImgSrc>More_icon.png</ImgSrc>
		<Target Action="Submit"></Target>
	</DashBoard_SearchButton>

	<SuccessPageForm_GenericView border="0">
		<Type>Table</Type>
		<Style></Style>
		<Mode View="GenericView" X="5" Y="40" Width="300" height="210" />
		<Canvas>
			<Frame X="10" Y="40" Width="300" Height="210" Style="" />
			<Column1>

				<GenericViewBackgroundImage>
					<Type>Image</Type>
					<ImgSrc>bg1.png</ImgSrc>
					<AltText>Secure Lock</AltText>
					<Frame X="0" Y="0" Width="300" Height="160" />
					<Style>LockImageStyle</Style>
				</GenericViewBackgroundImage>

				<SuccessPage_ReferenceDisplay>
					<Type>Display</Type>
					<Content>From</Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="15" Y="-15" Width="200" Height="60" />
				</SuccessPage_ReferenceDisplay>

				<SuccessPage_ReferenceValueDisplay>
					<Type>Display</Type>
					<Content>
						<mba:out name="FromAccount" object="cache" entity="ACCOUNTID"/>
					</Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="150" Y="-15" Width="200" Height="60" />
				</SuccessPage_ReferenceValueDisplay>

				<seperator>
					<Type>Image</Type>
					<ImgSrc>seperator.png</ImgSrc>
					<AltText></AltText>
					<Style></Style>
					<Frame X="0" Y="30" Width="320" Height="2" />
				</seperator>

				<SuccessPage_AccountDisplay>
					<Type>Display</Type>
					<Content>To</Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="15" Y="15" Width="200" Height="60" />
				</SuccessPage_AccountDisplay>

				<SuccessPage_AccountValueDisplay>
					<Type>Display</Type>
					<Content>
						<mba:out name="BILLER_NICK_NAME" object="cache" />
					</Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="150" Y="15" Width="200" Height="60" />
				</SuccessPage_AccountValueDisplay>

				<seperator>
					<Type>Image</Type>
					<ImgSrc>seperator.png</ImgSrc>
					<AltText></AltText>
					<Style></Style>
					<Frame X="0" Y="60" Width="320" Height="2" />
				</seperator>

				<SuccessPage_ChequeDisplay>
					<Type>Display</Type>
					<Content>Amount</Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="15" Y="45" Width="200" Height="60" />
				</SuccessPage_ChequeDisplay>

				<SuccessPage_ChequeValueDisplay>
					<Type>Display</Type>
					<Content>
						<mba:out name="BilAmtRq" object="cache" />
					</Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="150" Y="45" Width="200" Height="60" />
				</SuccessPage_ChequeValueDisplay>

				<seperator>
					<Type>Image</Type>
					<ImgSrc>seperator.png</ImgSrc>
					<AltText></AltText>
					<Style></Style>
					<Frame X="0" Y="90" Width="320" Height="2" />
				</seperator>

				<SuccessPage_ReasonDisplay>
					<Type>Display</Type>
					<Content>Due Date</Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="15" Y="75" Width="200" Height="60" />
				</SuccessPage_ReasonDisplay>

				<SuccessPage_ReasonValueDisplay>
					<Type>Display</Type>
					<Content>
						<mba:out name="DUE_DATE" object="cache" />
					</Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="150" Y="75" Width="200" Height="60" />
				</SuccessPage_ReasonValueDisplay>

				<seperator>
					<Type>Image</Type>
					<ImgSrc>seperator.png</ImgSrc>
					<AltText></AltText>
					<Style></Style>
					<Frame X="0" Y="120" Width="320" Height="2" />
				</seperator>
				<SuccessPage_ReasonDisplay>
					<Type>Display</Type>
					<Content>Txn. Date</Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="15" Y="105" Width="200" Height="60" />
				</SuccessPage_ReasonDisplay>
				
				<SuccessPage_ReasonValueDisplay>
					<Type>Display</Type>
					<Content>
						<mba:out name="TXN_DATE" object="cache" />
					</Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="150" Y="105" Width="200" Height="60" />
				</SuccessPage_ReasonValueDisplay>

				<seperator>
					<Type>Image</Type>
					<ImgSrc>seperator.png</ImgSrc>
					<AltText></AltText>
					<Style></Style>
					<Frame X="0" Y="150" Width="320" Height="2" />
				</seperator>
				<SuccessPage_ReasonDisplay>
					<Type>Display</Type>
					<Content>Remarks</Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="15" Y="135" Width="200" Height="60" />
				</SuccessPage_ReasonDisplay>

				<SuccessPage_ReasonValueDisplay>
					<Type>Display</Type>
					<Content>
						<mba:out name="TextRemarks" object="cache" />
					</Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="150" Y="135" Width="200" Height="60" />
				</SuccessPage_ReasonValueDisplay>

			</Column1>
		</Canvas>
	</SuccessPageForm_GenericView>

	<NewATMPinRequestTxnPasswordBGImage>
		<Type>Image</Type>
		<ImgSrc>box_314x81.png</ImgSrc>
		<AltText></AltText>
		<Style>FMB_10.2.1_AccountTransfer_TxnPasswordGenericBGImage</Style>
	</NewATMPinRequestTxnPasswordBGImage>

	<mba:authorization />

	<ButtonCancel>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value>Cancel</Value>
		<Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
		<ImgSrc>greyButtonRechargeMobile.png</ImgSrc>
		<Target Action="Back"></Target>
	</ButtonCancel>

	<ButtonSubmit>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value>Submit</Value>
		<Style>FMB_10.2.1_ReportLostCard_CancelButton</Style>
		<ImgSrc>go_normal.png</ImgSrc>
		<Target Action="Submit"></Target>
	</ButtonSubmit>
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
</iPhone_BillPaymentSummary>