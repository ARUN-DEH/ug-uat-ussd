<%@ include file="CommonInclude.jsp" %>
<iPhone_IncompleteCompletePmtDetails>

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

	<SuccessPage_SuccessMessagebackgroundDisplay>
		<Type>Image</Type>
		<ImgSrc>topstrip.png</ImgSrc>
		<AltText></AltText>
		<Style>10.2.1_SuccessPage_Message_ButtonStyle</Style>
	</SuccessPage_SuccessMessagebackgroundDisplay>

	<SuccessPage_Image>
		<Type>Image</Type>
		<ImgSrc>tickMark.png</ImgSrc>
		<AltText>Secure Lock</AltText>

		<Style>10.2.1_SuccessPage_LockImageStyle</Style>
	</SuccessPage_Image>


	<SuccessDisplay>
		<Type>Display</Type>
		<Content></Content>
		<Style>10.2.1_SuccessPage_HeaderLabel1</Style>

	</SuccessDisplay>
	
<mba:mbparam/>

	<SuccessPageForm_GenericView border="0">
		<Type>Table</Type>
		<Style></Style>
		<Mode View="GenericView" X="5" Y="35" Width="300" height="200" />
		<Canvas>
			<Frame X="10" Y="35" Width="300" Height="200" Style="" />
			<Column1>

				<GenericViewBackgroundImage>
					<Type>Image</Type>
					<ImgSrc>bg1.png</ImgSrc>
					<AltText>Secure Lock</AltText>
					<Frame X="0" Y="0" Width="300" Height="200" />
					<Style>LockImageStyle</Style>
				</GenericViewBackgroundImage>

				<SuccessPage_ReferenceDisplay>
					<Type>Display</Type>
					<Content>From </Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="15" Y="-15" Width="200" Height="60" />
				</SuccessPage_ReferenceDisplay>

				<SuccessPage_ReferenceValueDisplay>
					<Type>Display</Type>
					<Content><mba:out name="FROM_DETAILS" object="cache" entity="ACCOUNTID"/></Content>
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
					<Content>To </Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="15" Y="15" Width="200" Height="60" />
				</SuccessPage_AccountDisplay>
			<!--regBillerId paramter added for cr33  --> <!-- 1024 recon -->
				
				<SuccessPage_AccountValueDisplay>
					<Type>Display</Type>
					<Content><mba:out name="TO_DETAILS" object="cache"/></Content><!-- 1024 recon -->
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
					<Content>Date </Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="15" Y="45" Width="200" Height="60" />
				</SuccessPage_ChequeDisplay>

				<SuccessPage_ChequeValueDisplay>
					<Type>Display</Type>
					<Content><mba:out name="DATE_DETAILS" object="cache"/></Content>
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
					<Content>Amount </Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="15" Y="75" Width="200" Height="60" />
				</SuccessPage_ReasonDisplay>

				<SuccessPage_ReasonValueDisplay>
					<Type>Display</Type>
					<Content><mba:out name="AMOUNT_DETAILS" object="cache"/></Content>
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
					<Content>Status </Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="15" Y="105" Width="200" Height="60" />
				</SuccessPage_ReasonDisplay>

				<SuccessPage_ReasonValueDisplay>
					<Type>Display</Type>
					<Content><mba:out name="STATUS_DETAILS" object="cache"/></Content>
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

				<SuccessPage_StopButton>
					<Type>Button</Type>
					<DisplayType>Image</DisplayType>
					<Value>OK</Value>
					<Style>10.2.1_SuccessPage_OK_ButtonStyle</Style>
					<ImgSrc>cancel_normal.png</ImgSrc>
					<Target Action="Back">iPhone_IncompleteCompletePmtCriteria</Target>
					<Frame X="120" Y="160" Width="60" Height="30" />
				</SuccessPage_StopButton>



			</Column1>
		</Canvas>
	</SuccessPageForm_GenericView>

<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

</iPhone_IncompleteCompletePmtDetails>