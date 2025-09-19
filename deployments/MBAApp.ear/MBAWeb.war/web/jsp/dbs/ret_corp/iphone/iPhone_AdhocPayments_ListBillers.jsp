<%@ include file="CommonInclude.jsp" %>
<iPhone_AdhocPayments_ListBillers>
    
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

    <mba:mbparam/>
        
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Select Biller</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
     <!--<DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
    </DashBoard_HelpButton >-->
    
    <mba:Help/>
    <mba:favorite/>
    <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>   
    
          
                   
                <DashBoard_MainHeader>
                    <Type>Image</Type>
                    <ImgSrc>tobbar_bg.png</ImgSrc>
                    <AltText></AltText>
                    <Style>FMB_10.2.1_LocationSrchTextfieldBGImageTwo</Style>
                </DashBoard_MainHeader>
                
                <ADHOC_SEARCH_BILLER>
                    <Type>Text</Type>
                    <Title></Title>
                    <Value></Value>
                    <Placeholder>Name</Placeholder>
                    <Size></Size>
                    <Rqd>False</Rqd>
                    <Style>FMB_10.2.1_LocationSearchtextField</Style>
                 </ADHOC_SEARCH_BILLER>
                
                
                <AdhocPaymentsSearchBillerRq>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value></Value>                      
                    <Style>FMB_10.2.1_LocationSearch_SearchButton</Style>
                    <ImgSrc>search.png</ImgSrc>
                    <Target Action="Submit"></Target>
                </AdhocPaymentsSearchBillerRq>
                
        <TransactionList_MainTable border="0.1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericViewInTable" X="4" Y="70" Width="312" Height="290"/>
        <mba:forEach items="${ValueObject2}" var="billers" varStatus="position">
        <Rec1>
            <Frame X="0" Y="0" Width="312" Height="30" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" TargetURL="iPhone_AdhocPayments_InitiateTransaction&amp;ADHOC_BILLER=<mba:out value="${billers.key}"/>&amp;CREDIT_ACCOUNT=<mba:out value="${position.index}"/>"/>
            <Column1>
            
                <TransactionList_Date>
                    <Type>Display</Type>
                    <Content><mba:out value="${billers.key}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="15" Y="2" Width="250" Height="27"/>
                </TransactionList_Date>
                
                              
                <ArrowImage>
                        <Type>Image</Type>
                        <ImgSrc>arrow.png</ImgSrc>
                        <AltText></AltText>
                        <Style>10.2.1_Dashboard_WelcomeImageStyle</Style>
                        <Frame X="290" Y="10" Width="7" Height="10"/>
                </ArrowImage>
                   
            </Column1>
        </Rec1>
        </mba:forEach>
        
    </TransactionList_MainTable>

        <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>  
  
  </iPhone_AdhocPayments_ListBillers>