<%@ include file="CommonInclude.jsp" %>

<iPhone_SinglePaymentDetail>

	<SuccessPage_NavigationHeader>
		<Type>Navigation</Type>
		<Title></Title>
		<ImgSrc>Finacle_Logo.png</ImgSrc>
		<Style></Style>
	</SuccessPage_NavigationHeader>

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
	
	<mba:set var="payment" value="${ValueObject4}"></mba:set>
	<mba:set var="selectedAccount" value="${ValueObject3}"></mba:set>
	<mba:set var="selectedBiller" value="${ValueObject9}"></mba:set>
	<mba:set var="txnStatus" value="${ValueObject5}"></mba:set>	
	<mba:set var="dummyStatus" value="CAN"></mba:set>
    

	<SuccessPageForm_GenericView border="0">
		<Type>Table</Type>
		<Style></Style>
		<Mode View="GenericView" X="5" Y="40" Width="300" height="230" />
		<Canvas>
			<Frame X="10" Y="40" Width="300" Height="230" Style="" />
			<Column1>

				<GenericViewBackgroundImage>
					<Type>Image</Type>
					<ImgSrc>bg1.png</ImgSrc>
					<AltText>Secure Lock</AltText>
					<Frame X="0" Y="0" Width="300" Height="180" />
					<Style>LockImageStyle</Style>
				</GenericViewBackgroundImage>

				<Text>
					<Type>Display</Type>
					<Content>From</Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="15" Y="-15" Width="200" Height="60" />
				</Text>

				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${selectedAccount.accountNumber}" entity="ACCOUNTID"/></Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="150" Y="-15" Width="200" Height="60" />
				</Text>

				<seperator>
					<Type>Image</Type>
					<ImgSrc>seperator.png</ImgSrc>
					<AltText></AltText>
					<Style></Style>
					<Frame X="0" Y="30" Width="320" Height="2" />
				</seperator>

				<Text>
					<Type>Display</Type>
					<Content>To</Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="15" Y="15" Width="200" Height="60" />
				</Text>

				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${selectedBiller.billerNickName}"/></Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="150" Y="15" Width="200" Height="60" />
				</Text>

				<seperator>
					<Type>Image</Type>
					<ImgSrc>seperator.png</ImgSrc>
					<AltText></AltText>
					<Style></Style>
					<Frame X="0" Y="60" Width="320" Height="2" />
				</seperator>

				<Text>
					<Type>Display</Type>
					<Content>Amount</Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="15" Y="45" Width="200" Height="60" />
				</Text>

				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${payment.totalAmount}"/> <mba:out value="${payment.transactionCurrency}"/></Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="150" Y="45" Width="200" Height="60" />
				</Text>

				<seperator>
					<Type>Image</Type>
					<ImgSrc>seperator.png</ImgSrc>
					<AltText></AltText>
					<Style></Style>
					<Frame X="0" Y="60" Width="320" Height="2" />
				</seperator>

				<Text>
					<Type>Display</Type>
					<Content>Date</Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="15" Y="75" Width="200" Height="60" />
				</Text>

				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${payment.transactionDate}"/></Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="150" Y="75" Width="200" Height="60" />
				</Text>

				<seperator>
					<Type>Image</Type>
					<ImgSrc>seperator.png</ImgSrc>
					<AltText></AltText>
					<Style></Style>
					<Frame X="0" Y="90" Width="320" Height="2" />
				</seperator>

				<ButtonEdit>
					<Type>Button</Type>
					<DisplayType>Image</DisplayType>
					<Value>Edit</Value>
					<Style>10.2.1_SuccessPage_OK_ButtonStyle</Style>
					<ImgSrc>make.png</ImgSrc>
					<ShowAlertOnClick>EDIT_ALERT</ShowAlertOnClick>
					<Frame X="55" Y="130" Width="80" Height="30" />
				</ButtonEdit>

				<StopRq>
				<Type>Button</Type>
				<DisplayType>Image</DisplayType>
				<Value>Stop</Value>
				<Style>FMB_10.2.1_ReportLostCard_CancelButton</Style>
				<ImgSrc>go_normal.png</ImgSrc>
				<Target Action="New">Stop_ScheduledTxn_Submit&amp;TXN_TYPE=<mba:out name="TXN_TYPE" object="cache" />&amp;UserType=<mba:out name="USER_TYPE" object="cache" scope="session"/>&amp;FrequencyType=O&amp;ROLE_DETAILS=</Target>
				<Frame X="145" Y="130" Width="80" Height="30" />
				</StopRq>

			</Column1>
		</Canvas>
	</SuccessPageForm_GenericView>

	<EDIT_ALERT>
		<Type>Dialog</Type>
		<Title>Alert</Title>
		<Style></Style>
		<Message>
			<Type>Display</Type>
			<mba:choose>
			<mba:when test="${txnStatus  eq dummyStatus}">
			<Content> This transaction will be unstopped if you continue with modification.Would you like to Edit Payment?</Content>
			</mba:when>
			<mba:otherwise>
			<Content>Would you like to Edit Payment?</Content>
			</mba:otherwise>
			</mba:choose>
			<Style></Style>
		</Message>

		<ButtonTag>
			<Type>Button</Type>
			<DisplayType>DialogButton</DisplayType>
			<Value>YES</Value>
			<Target Action="Continue">iPhone_EditSinglePayment</Target>
		</ButtonTag>

		<ButtonTag>
			<Type>Button</Type>
			<DisplayType>DialogButton</DisplayType>
			<Value>NO</Value>
			<Target Action="Dismiss"></Target>
		</ButtonTag>
	</EDIT_ALERT>

</iPhone_SinglePaymentDetail>