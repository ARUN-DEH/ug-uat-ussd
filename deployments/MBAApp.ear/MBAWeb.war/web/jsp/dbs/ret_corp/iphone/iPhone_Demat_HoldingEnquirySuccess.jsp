<%@ include file="CommonInclude.jsp" %>
<iPhone_Demat_HoldingEnquirySuccessRq>
    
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
    
    <mba:mbparam />
    
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Demat Account</Content>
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
    
    <mba:set value="${DEMATISIN_INQUIRY}" var="isindetails"/>
    <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="90" Width="300" height="260"/>
        <Canvas>
            <Frame X="10" Y="50" Width="300" Height="260"
            Style=""/>
            <Column1>
              
                <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
                    <Frame X="0" Y="0" Width="300" Height="230" />
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>
                
                <ISINDisplay>
                    <Type>Display</Type>
                    <Content>ISIN</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="-15" Width="150" Height="60"/>
                </ISINDisplay>
                
                <ISINDisplayValue>
                    <Type>Display</Type>
                    <Content><mba:out value="${isindetails.isinNo}"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="-15" Width="150" Height="60"/>
                </ISINDisplayValue>
                
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="30" Width="320" Height="2" />
    			</seperator>
                
                
                
                <CompanyNameDisplay>
                    <Type>Display</Type>
                    <Content>Company Name</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="15" Width="150" Height="60"/>
                </CompanyNameDisplay>
                
                <CompanyNameDisplayValue>
                    <Type>Display</Type>
                    <Content><mba:out value="${isindetails.compName}"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="15" Width="150" Height="60"/>
                </CompanyNameDisplayValue>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="60" Width="320" Height="2" />
    			</seperator>
                
                <ScriptNameDisplay>
                    <Type>Display</Type>
                    <Content>Scrip Name</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="45" Width="150" Height="60"/>
                </ScriptNameDisplay>
                
                <ScriptNameDisplayValue>
                    <Type>Display</Type>
                    <Content><mba:out value="${isindetails.scripName}"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="45" Width="150" Height="60"/>
                </ScriptNameDisplayValue>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="90" Width="320" Height="2" />
    			</seperator>
                
                <FaceValueDisplay>
                    <Type>Display</Type>
                    <Content>Face Value</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="75" Width="150" Height="60"/>
                </FaceValueDisplay>
                
                <FaceValueDisplayValue>
                    <Type>Display</Type>
                    <Content><mba:out value="${isindetails.faceVal}"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="75" Width="150" Height="60"/>
                </FaceValueDisplayValue>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="120" Width="320" Height="2" />
    			</seperator>
                
                <StatusDisplay>
                    <Type>Display</Type>
                    <Content>Status</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="105" Width="150" Height="60"/>
                </StatusDisplay>
                
                <StatusDisplayValue>
                    <Type>Display</Type>
                    <Content><mba:out value="${isindetails.isinStatus}"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="105" Width="150" Height="60"/>
                </StatusDisplayValue>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="150" Width="320" Height="2" />
    			</seperator>
                
                <DematStatusDisplay>
                    <Type>Display</Type>
                    <Content>Demat Status</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="135" Width="150" Height="60"/>
                </DematStatusDisplay>
                
                
                <DematStatusDisplayValue>
                    <Type>Display</Type>
                    <Content><mba:out value="${isindetails.dematStatus}"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="135" Width="150" Height="60"/>
                </DematStatusDisplayValue>
                
                
                 <BackButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Ok</Value>
                    <Style>10.2.1_ContactUsPhoneNumber</Style>
                    <ImgSrc>logout_plain.png</ImgSrc>
                    <Target Action="Submit">iPhone_AccountHome</Target>
                    <Frame X="120" Y="185" Width="50" Height="30" />
                </BackButton>
                
            </Column1>
        </Canvas>
    </SuccessPageForm_GenericView>
    
<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>

</iPhone_Demat_HoldingEnquirySuccessRq>