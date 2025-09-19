<%@ include file="CommonInclude.jsp" %>
<iPhone_PreviewSinglePaymentEdit>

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
	
	<mba:set var="selectedAccount" value="${ValueObject3}"></mba:set>
	<mba:set var="selectedBiller" value="${ValueObject9}"></mba:set>
	
		<TransactionConfirmationSegment>
        <Type>SegmentControl</Type>                                                                                       
        <SegmentFrame X="10" Y="35" Width="300" Height="0" />    
        <TargetFrame X="0" Y="35" Width="320" Height="220" />       
        <Style>Hidden_Segment</Style>
        <Segments>
          <Segment>
            <Title></Title>                                                                               
               <Selected>1</Selected>

	<SuccessPageForm_GenericView border="0">
		<Type>Table</Type>
		<Style></Style>
		 <Mode View="GenericView" X="" Y="35" Width="300" Height="330"/>
        <Canvas>
            <Frame X="10" Y="35" Width="300" Height="330" Style=""/>
			<Column1>

				<GenericViewBackgroundImage>
					<Type>Image</Type>
					<ImgSrc>bg1.png</ImgSrc>
					<AltText>Secure Lock</AltText>
					<Frame X="0" Y="0" Width="300" Height="160" />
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
					<Content><mba:out name="ENTRY_AMT" object="cache" /> <mba:out name="TXN_CRN" object="cache" /></Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="150" Y="45" Width="200" Height="60" />
				</Text>

				<seperator>
					<Type>Image</Type>
					<ImgSrc>seperator.png</ImgSrc>
					<AltText></AltText>
					<Style></Style>
					<Frame X="0" Y="90" Width="320" Height="2" />
				</seperator>

				<Text>
					<Type>Display</Type>
					<Content>Date</Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="15" Y="75" Width="200" Height="60" />
				</Text>

				<Text>
					<Type>Display</Type>
					<Content><mba:out name="TXN_DATE" object="cache" /></Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="150" Y="75" Width="200" Height="60" />
				</Text>

				<seperator>
					<Type>Image</Type>
					<ImgSrc>seperator.png</ImgSrc>
					<AltText></AltText>
					<Style></Style>
					<Frame X="0" Y="120" Width="320" Height="2" />
				</seperator>

				<Text>
					<Type>Display</Type>
					<Content>Remarks</Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="15" Y="105" Width="200" Height="60" />
				</Text>

				<Text>
					<Type>Display</Type>
					<Content><mba:out name="REMARKS" object="cache" /></Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="150" Y="105" Width="200" Height="60" />
				</Text>

			</Column1>
		</Canvas>
	</SuccessPageForm_GenericView>
	
	 </Segment>
        </Segments>
        </TransactionConfirmationSegment>

	<mba:authorization/>
	
			
	<ButtonCancel>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value>Cancel</Value>
		 <Frame X="20" Y="0" Width="60" Height="30" Style=""/>
		<Style>Transaction_Confirmation_Button_Cancel</Style>
		<ImgSrc>greyButtonRechargeMobile.png</ImgSrc>
		<Target Action="Back">iPhone_PaymentMenu</Target>
	</ButtonCancel>

	<ButtonSubmit>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value>Submit</Value>
		 <Frame X="90" Y="0" Width="60" Height="30" Style=""/>
		<Style>Transaction_Confirmation_Button_Submit</Style>
		<ImgSrc>go_normal.png</ImgSrc>
		<Target Action="Submit"></Target>
	</ButtonSubmit>

</iPhone_PreviewSinglePaymentEdit>