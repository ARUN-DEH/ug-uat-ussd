<%@ include file="CommonInclude.jsp" %>

<iPhone_OprMinistatement>
    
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
     
      <LogoutButton>
         <Type>Button</Type>
         <DisplayType>NavigationButton</DisplayType>
         <Alignment>Left</Alignment> 
         <Title>Back</Title>
         <ImgSrc>back.png</ImgSrc>
         <Target Action="Back"></Target>
         <Style>10.2.1_LogoutButtonStyle_Back</Style>
     </LogoutButton>
    
     <mba:mbparam/>  
      
       
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Account Details</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay><!--
    
    
       
     <DashBoard_SearchButton1>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
       	<Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>search.png</ImgSrc>
        <Target Action="New">iPhone_TxnHistory</Target>
    </DashBoard_SearchButton1>
    
     <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>
             
                -->
                <DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="New">FMB_Accounts_OperativeSearchCriteriaPage</Target>
    </DashBoard_HelpButton >
    
    <DashBoard_SearchButton1>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>search.png</ImgSrc>
        <Target Action="New">iPhone_TxnHistory</Target>
    </DashBoard_SearchButton1>
    
    <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>
    
                
                <MiniStatement_GenericView border="1">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="0" Y="35" Width="320" Height="50"/>
                    <Canvas>
                        <Frame X="0" Y="25" Width="320" Height="50" Style=""/>
                        <Column1>
                        
                             <BackgroundButton>
                                <Type>Image</Type>
                                <ImgSrc>topstrip.png</ImgSrc>
                                <AltText></AltText>
                                <Style>FMB_10.2.1_Accounts_TransactionList</Style>
                                <Frame X="3" Y="9" Width="314" Height="40" />
                            </BackgroundButton>
                            
                            <MiniStatement_AccountNumber>
                                <Type>Display</Type>
                                <Content>Account No.</Content>
                                <Style>FMB_10.2.1_Accounts_TransactionList_WhiteDisplay</Style>
                                <Frame X="15" Y="5" Width="100" Height="30" />
                            </MiniStatement_AccountNumber>
                            
                            <MiniStatement_AccountNumber>
                                <Type>Display</Type>
                                <Content><mba:out name="ACCOUNT_ID" object="cache" entity="ACCOUNTID"/></Content>
                                <Style>FMB_10.2.1_Accounts_TransactionList_WhiteDisplay</Style>
                                <Frame X="150" Y="5" Width="150" Height="30" />
                            </MiniStatement_AccountNumber>
                            
                            <MiniStatement_AvailableBalance>
                                <Type>Display</Type>
                                <Content>Available Balance</Content>
                                <Style>FMB_10.2.1_Accounts_TransactionList_WhiteDisplay</Style>
                                <Frame X="15" Y="23" Width="100" Height="30" />
                            </MiniStatement_AvailableBalance>
                            
                            <MiniStatement_AvailableBalance>
                                <Type>Display</Type>
                                <Content><mba:out name="AMOUNT" object="cache"/></Content>
                                <Style>FMB_10.2.1_Accounts_TransactionList_GreenDisplay</Style>
                                <Frame X="150" Y="23" Width="150" Height="30" />
                            </MiniStatement_AvailableBalance>
                                                                                                                                     
                        </Column1>
                    </Canvas>
                </MiniStatement_GenericView>
                
                
    <MiniStatement_RecenetHeader>
        <Type>Image</Type>
        <ImgSrc>recent_trans.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_Accounts_TransactionList_RecentImage</Style>
    </MiniStatement_RecenetHeader>
    
    <MiniStatement_Date>
                <Type>Display</Type>
                <Content>Recent Transactions</Content>
                <Style>FMB_10.2.1_Accounts_TransactionList_RecentDisplay</Style>
    </MiniStatement_Date>
         
    <MiniStatement_Description>
        <Type>Image</Type>
        <ImgSrc>row1.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_Accounts_TransactionList_RecentImageTwo</Style>
    </MiniStatement_Description>
    
    <MiniStatement_Date>
                <Type>Display</Type>
                <Content>Date</Content>
                <Style>FMB_10.2.1_Accounts_TransactionList_RecentDisplay_Black</Style>
    </MiniStatement_Date>
    
    <MiniStatement_Description>
                <Type>Display</Type>
                <Content>Description</Content>
                <Style>FMB_10.2.1_Accounts_TransactionList_DescriptionDisplay</Style>
    </MiniStatement_Description>
    
    <MiniStatement_CrDr>
                <Type>Display</Type>
                <Content>Type</Content>
                <Style>FMB_10.2.1_Accounts_TransactionList_CrDrDisplay</Style>
    </MiniStatement_CrDr>
    
    <MiniStatement_Amount>
                <Type>Display</Type>
                <Content>Amount</Content>
                <Style>FMB_10.2.1_Accounts_TransactionList_AmountDisplay</Style>
    </MiniStatement_Amount>

    <MiniStatement_MainTable border="0.1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericViewInTable" X="4" Y="117" Width="312" Height="220"/>
         <mba:forEach items="${ValueObject1}" var="miniStatement" varStatus="loop"> 
        <Rec1>
            <Frame X="0" Y="0" Width="312" Height="24" Style="${loop.index % 2 == 0 ? 'FMB_10.2.1_Accounts_TransactionList_TableRowLightGray' : 'FMB_10.2.1_Accounts_TransactionList_TableRowDarkGray'}" TargetURL=""/>
            <Column1>
                                
                <MiniStatement_Date>
                    <Type>Display</Type>
                    <Content><mba:out value="${miniStatement.transactionDate}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="10" Y="-1" Width="60" Height="27"/>
                </MiniStatement_Date>
                
                <MiniStatement_Description>
                    <Type>Display</Type>
                    <Content><mba:out value="${miniStatement.transactionRemarks}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="75" Y="-1" Width="95" Height="27"/>
                </MiniStatement_Description>
                
                <MiniStatement_CrDr>
                    <Type>Display</Type>
                    <Content><mba:out value="${miniStatement.amountType}"/></Content>
                    <Style>${miniStatement.amountType == 'DR' ? 'DrText' : 'CrText'}</Style>
                    <Frame X="95" Y="-1" Width="100" Height="27"/>
                </MiniStatement_CrDr>
                
                <MiniStatement_Amount>
                    <Type>Display</Type>
                    <Content><mba:out value="${miniStatement.amount}"/></Content>
                    <Style>${miniStatement.amountType == 'DR' ? 'DrText' : 'CrText'}</Style>
                    <Frame X="200" Y="-1" Width="100" Height="27"/>
                </MiniStatement_Amount>
                
            </Column1>
        </Rec1>
        </mba:forEach>           
    </MiniStatement_MainTable>
    
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey> 
</iPhone_OprMinistatement>
