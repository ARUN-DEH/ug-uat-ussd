<%@include file="CommonInclude.jsp"%>
<iPhone_RecBillPmtPreview>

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


	<SuccessPageForm_GenericView border="0">
		<Type>Table</Type>
		<Style></Style>
		<Mode View="GenericView" X="5" Y="35" Width="300" height="280" />
		<Canvas>
			<Frame X="10" Y="35" Width="300" Height="280" Style="" />
			<Column1>

				<GenericViewBackgroundImage>
					<Type>Image</Type>
					<ImgSrc>bg1.png</ImgSrc>
					<AltText>Secure Lock</AltText>
					<Frame X="0" Y="0" Width="300" Height="280" />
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
						<mba:out name="FROM_ACCOUNT" object="cache" entity="ACCOUNTID"/>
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
						<mba:out name="TO_ACCOUNT" object="cache"/>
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
						<mba:out name="AMT_CUR_DISP" object="cache" />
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
					<Content>Frequency</Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="15" Y="75" Width="200" Height="60" />
				</SuccessPage_ReasonDisplay>

				<SuccessPage_ReasonValueDisplay>
					<Type>Display</Type>
					<Content>
						<mba:out name="REC_FREQ_DISPLAY" object="cache" />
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
					<Content>No of Days</Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="15" Y="105" Width="200" Height="60" />
				</SuccessPage_ReasonDisplay>

				<SuccessPage_ReasonValueDisplay>
					<Type>Display</Type>
					<Content>
						<mba:out name="REC_NDAYS" object="cache" />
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
					<Content>Date</Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="15" Y="135" Width="200" Height="60" />
				</SuccessPage_ReasonDisplay>

				<SuccessPage_ReasonValueDisplay>
					<Type>Display</Type>
					<Content>
						<mba:out name="TXN_DATE_DISPLAY" object="cache" />
					</Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="150" Y="135" Width="200" Height="60" />
				</SuccessPage_ReasonValueDisplay>

				<seperator>
					<Type>Image</Type>
					<ImgSrc>seperator.png</ImgSrc>
					<AltText></AltText>
					<Style></Style>
					<Frame X="0" Y="180" Width="320" Height="2" />
				</seperator>

				<SuccessPage_ReasonDisplay>
					<Type>Display</Type>
					<Content>Installments</Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="15" Y="165" Width="200" Height="60" />
				</SuccessPage_ReasonDisplay>

				<SuccessPage_ReasonValueDisplay>
					<Type>Display</Type>
					<Content>
						<mba:out name="REC_INSTLMNT" object="cache" />
					</Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="150" Y="165" Width="200" Height="60" />
				</SuccessPage_ReasonValueDisplay>

				<seperator>
					<Type>Image</Type>
					<ImgSrc>seperator.png</ImgSrc>
					<AltText></AltText>
					<Style></Style>
					<Frame X="0" Y="210" Width="320" Height="2" />
				</seperator>







				<SuccessPage_ReasonDisplay>
					<Type>Display</Type>
					<Content>Holiday</Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="15" Y="195" Width="200" Height="60" />
				</SuccessPage_ReasonDisplay>

				<SuccessPage_ReasonValueDisplay>
					<Type>Display</Type>
					<Content>
						<mba:out name="HOL_CRIT_DISPLAY" object="cache" />
					</Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="150" Y="195" Width="200" Height="60" />
				</SuccessPage_ReasonValueDisplay>

				<seperator>
					<Type>Image</Type>
					<ImgSrc>seperator.png</ImgSrc>
					<AltText></AltText>
					<Style></Style>
					<Frame X="0" Y="240" Width="320" Height="2" />
				</seperator>


				<SuccessPage_ReasonDisplay>
					<Type>Display</Type>
					<Content>Remarks</Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="15" Y="225" Width="200" Height="60" />
				</SuccessPage_ReasonDisplay>

				<SuccessPage_ReasonValueDisplay>
					<Type>Display</Type>
					<Content>
						<mba:out name="ENTRY_REMARKS" object="cache" />
					</Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="150" Y="225" Width="200" Height="60" />
				</SuccessPage_ReasonValueDisplay>


			</Column1>
		</Canvas>
	</SuccessPageForm_GenericView>







	<NewATMPinRequestTxnPasswordBGImage>
		<Type>Image</Type>
		<ImgSrc>box_314x81.png</ImgSrc>
		<AltText></AltText>
		<Style>FMB_10.2.1_BillPayments_TxnPasswordGenericBGImage</Style>
	</NewATMPinRequestTxnPasswordBGImage>

	<mba:authorization />

	<!--
		<NewATMPinRequestTransactionPasswordDisplay> <Type>Display</Type>
		<Content>Transaction Password:</Content>
		<Style>FMB_10.2.1_ReportLostCardTxnPwdDisplay</Style>

		</NewATMPinRequestTransactionPasswordDisplay> <TXN_PWD>
		<Type>Password</Type> <Title></Title> <Rqd></Rqd>
		<Style>FMB_10.2.1_ReportLostCardTxnPwdField</Style>
		<Placeholder>*******</Placeholder> </TXN_PWD>
	-->

	<TransferRq>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value>Cancel</Value>
		<Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
		<ImgSrc>greyButtonRechargeMobile.png</ImgSrc>
		<Target Action="Back">iPhone_PaymentMenu</Target>
	</TransferRq>

	<RecPmtRq>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value>Submit</Value>
		<Style>FMB_10.2.1_ReportLostCard_CancelButton</Style>
		<ImgSrc>go_normal.png</ImgSrc>
		<Target Action="Submit"></Target>
	</RecPmtRq>


	<MB_TXN_TYPE>
		<Type>HiddenDisplay</Type>
		<Content>
			<mba:out name="MB_TXN_TYPE" object="cache" />
		</Content>

	</MB_TXN_TYPE>

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />


</iPhone_RecBillPmtPreview>