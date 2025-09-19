<%@ include file="CommonInclude.jsp" %>
<iPhone_AccountStatement_Cnf>
    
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
        <Content>Account Statements</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    
    
    <DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
    </DashBoard_HelpButton >
    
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
        <Mode View="GenericView" X="5" Y="35" Width="300" height="210"/>
        <Canvas>
            <Frame X="10" Y="45" Width="300" Height="180"
            Style=""/>
            <Column1>
                
                <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
                    <Frame X="0" Y="0" Width="300" Height="120" />
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>
                
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="30" Width="320" Height="2" />
    			</seperator>
                
                
                
                <SuccessPage_AccountDisplay>
                    <Type>Display</Type>
                    <Content>From</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="-15" Width="200" Height="60"/>
                </SuccessPage_AccountDisplay>
                
                <SuccessPage_AccountValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="AccountID" object="cache"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="-15" Width="200" Height="60"/>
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
                    <Content>Frequency</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="15" Width="200" Height="60"/>
                </SuccessPage_ChequeDisplay>
                
                <SuccessPage_ToAccountValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="StatementFreq" object="cache"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="15" Width="200" Height="60"/>
                </SuccessPage_ToAccountValueDisplay>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="90" Width="320" Height="2" />
    			</seperator>
                
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Statement Date</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="45" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <referenceNumber>
                    <Type>Display</Type>
                    <Content><mba:dateUtil tname="TXN_DATE"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="45" Width="200" Height="60"/>
                </referenceNumber>
                
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Dispatch Mode</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="75" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                
                <DispatchModeValue>
                    <Type>Display</Type>
                    <Content><mba:out name="Dispatch" object="cache"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="75" Width="200" Height="60"/>
                </DispatchModeValue>
                
               <SuccessPage_EmailDisplay>
                    <Type>Display</Type>
                    <Content>Dispatch Mode</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="75" Width="200" Height="60"/>
                </SuccessPage_EmailDisplay>
                
                
                <EmailValue>
                    <Type>Display</Type>
                    <Content><mba:out name="Email" object="cache"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="75" Width="200" Height="60"/>
                </EmailValue>
                
                
            </Column1>
        </Canvas>
    </SuccessPageForm_GenericView>
    
    
    
    
    
    
    
    <NewATMPinRequestTxnPasswordBGImage>
        <Type>Image</Type>
        <ImgSrc>box_314x81.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_AccountTransfer_TxnPasswordGenericBGImage</Style>
    </NewATMPinRequestTxnPasswordBGImage>
    
   <mba:authorization/>
    
    <AccountStatementCancelButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Cancel</Value>
        <Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
        <ImgSrc>greyButtonRechargeMobile.png</ImgSrc>
        <Target Action="Back"></Target>
    </AccountStatementCancelButton>
    
    <AccountStatementSubmitButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Submit</Value>
        <Style>FMB_10.2.1_ReportLostCard_CancelButton</Style>
        <ImgSrc>go_normal.png</ImgSrc>
        <Target Action="Submit"></Target>
    </AccountStatementSubmitButton>
    
    
    
    	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>
    
    
</iPhone_AccountStatement_Cnf>