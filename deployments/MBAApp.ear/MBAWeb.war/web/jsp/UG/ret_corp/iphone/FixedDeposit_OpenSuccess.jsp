<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<FixedDeposit_OpenSuccess>
    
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
        <Target Action="Logout">iPhone_LoginTabRq.xml</Target>
        <Style>10.2.1_LogoutButtonStyle</Style>
    </LogoutButton>
    
    
    <!-- Derrick
    <BackButton>
        <Type>Button</Type>
        <DisplayType>NavigationButton</DisplayType>
        <Alignment>Left</Alignment>
        <Title>Back</Title>
        <ImgSrc>back.png</ImgSrc>
        <Target Action="Cancel"></Target>
        <Style>10.2.1_LogoutButtonStyle_Back</Style>
    </BackButton>
     Derrick--> 
     
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
   
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Open Fixed Deposit</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    
    <!--Derrick
    <DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two_CCLink</Style>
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
   Derrick-->
     
    <OpenFixedDeposit_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="05" Width="300" height="300"/>
        <Canvas>
            <Frame X="10" Y="5" Width="300" Height="350"
            Style=""/>
            <Column1>

                <Success>
                    <Type>Display</Type>
                    <Content><mba:out name="SUCCESS_MESSAGE" object="cache"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="25" Width="290" Height="60"/>
                </Success>
                 <c:set var="onlineflag"  value="${requestScope['UI_CACHE_MANAGER'].cache['ONLINE_FLAG']}" />
                 <c:set var="offlineflag"  value="${requestScope['UI_CACHE_MANAGER'].cache['OFFLINE_FLAG']}" />
                 <c:if test="${onlineflag=='Y'}"> 
                  <c:if test="${offlineflag!='Y'}"> 
                 <c:if test="${requestScope['UI_CACHE_MANAGER'].cache['DEPOSIT_ACCOUNTNO']!=''}">
                 <DEPOSITACCOUNTNO_Display>
                    <Type>Display</Type>
                    <Content>Deposit Account No.</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="55" Width="200" Height="60"/>
                </DEPOSITACCOUNTNO_Display>
                <DEPOSITACCOUNTNO>
                    <Type>Display</Type>
                   <Content><mba:out name="DEPOSIT_ACCOUNTNO" object="cache" /></Content> 
                  
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="157" Y="55" Width="200" Height="60"/>
                </DEPOSITACCOUNTNO>
              
                 <MATURITYAMOUNT_Display>
                    <Type>Display</Type>
                    <Content>Maturity Amount</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="75" Width="200" Height="60"/>
                </MATURITYAMOUNT_Display>
                
                <MATURITYAMOUNT>
                    <Type>Display</Type>
                    <Content><mba:out name="MATURITY_AMOUNT" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="157" Y="75" Width="200" Height="60"/>
                </MATURITYAMOUNT>
              
                 <MATURITYDATE_Display>
                    <Type>Display</Type>
                    <Content>Maturity Date</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="95" Width="200" Height="60"/>
                </MATURITYDATE_Display>
                
                <MATURITYDATE>
                    <Type>Display</Type>
                    <Content><mba:out name="MATURITY_DATE" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="157" Y="95" Width="200" Height="60"/>
                </MATURITYDATE>
                </c:if>
              </c:if>
              </c:if>
                <Ok_Button>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>OK</Value>
                    <Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit">iPhone_ServiceRqs</Target>
                    <Frame X="130" Y="140" Width="60" Height="30"/>
                </Ok_Button>
                
            </Column1>
        </Canvas>
    </OpenFixedDeposit_GenericView>


 <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
  <mba:mbparam/>
</FixedDeposit_OpenSuccess>