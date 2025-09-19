<%@ include file="CommonInclude.jsp" %>

<iPhone_AccountStatement_main>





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
        <Content>Account Statement</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    
       
     <DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="New">FMB_Accounts_SearchTransactions</Target>
    </DashBoard_HelpButton >
    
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
                <Mode View="GenericView" X="9" Y="0" Width="300" Height="250"/>
                <Rec1>
                    <Frame X="9" Y="40" Width="300" Height="250" Style=""/>
                    <Column1>
                        
                        
                        <FirstHeaderImage>
                            <Type>Image</Type>
                            <ImgSrc>bg1.png</ImgSrc>
                            <AltText></AltText>
                            <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
                            <Frame X="0" Y="0" Width="300" Height="250" />
                        </FirstHeaderImage>
                        
                        
                        
                        <AccountID>
                            <Type>Custom</Type>
                            <DataTypeName>Select Account</DataTypeName>
                            <Data>
			<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
			<AccountNo><mba:out value="${accounts.accountNumber}"/></AccountNo>
			<Style>titleLeftDisplay_Expands</Style>
			<Value><mba:out value="${accounts.accountNumber}"/>|<mba:out value="${accounts.accountType}"/>|<mba:out value="${accounts.bankCode}"/>|<mba:out value="${accounts.branchCode}"/>|<mba:out value="${accounts.currencyCode}"/>|<mba:out value="${accounts.accountNickName}"/></Value>
			</mba:forEach>
                                
                            </Data>
                            
                        </AccountID>
                        
                        
                        <StatementFreqDisplay>
                            <Type>Display</Type>
                            <Content>Frequency</Content>
                            <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                            <Frame X="5" Y="40" Width="100" Height="40" />
                        </StatementFreqDisplay>
                        
                     
                        <StatementFreq>
                            <Type>Options</Type>
                            <Title></Title>
                            <Rqd></Rqd>
                            <Options>
                                    
                                      <mba:out name="statementfrequency" object="cache"/>
                                    
                            </Options>
                            <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                            <Placeholder></Placeholder>
                            <Frame X="112" Y="10" Width="100" Height="35" />
                        </StatementFreq> 

                    
                        
                        
                                 
                <DateDisplay>
                    <Type>Display</Type>
                    <Content>Date:</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="80" Width="100" Height="30" />

                </DateDisplay>
                
                <TXN_DATE>
                    <Type>Date</Type>
                    <Title></Title>
                    <DefDay>25 </DefDay>
                    <DefMonth>03 </DefMonth>
                    <DefYear>2010</DefYear>                    
                    <Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
                    <Placeholder></Placeholder>
                    <Frame X="112" Y="85" Width="100" Height="27" />
                </TXN_DATE>
                        
                        
                        <DispatchModeDisplay>
                            <Type>Display</Type>
                            <Content>Dispatch Mode</Content>
                            <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                            <Frame X="5" Y="120" Width="100" Height="30" />
                        </DispatchModeDisplay>
                        
                        <Dispatch>
                            <Type>Options</Type>
                            <Title></Title>
                            <Rqd></Rqd>
                            <Options>
                               
                                   <mba:out name="dispatchmode" object="cache"/>
                                
                            </Options>
                            <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                            <Placeholder></Placeholder>
                            <Frame X="112" Y="80" Width="100" Height="35" />
                        </Dispatch>


                
                 <EmailDisplay>
                    <Type>Display</Type>
                    <Content>Email</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="150" Width="100" Height="40" />
                </EmailDisplay>
                
                <EmailDisplayValue>
                    <Type>Text</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="112" Y="155" Width="175" Height="30" />
                </EmailDisplayValue> 
                
                 <Continuebutton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Confirm</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    
                    <Frame X="150" Y="200" Width="70" Height="30" />
                </Continuebutton>

                
                
                <CancelButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="Back"></Target>
                    <Frame X="75" Y="200" Width="70" Height="30" />
                </CancelButton>

               
            
            </Column1>
            
            
        </Rec1>
          
    </SearchTransactionsFormGenericView>
  
                                        
            
			<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		<mba:mbparam/>
</iPhone_AccountStatement_main>