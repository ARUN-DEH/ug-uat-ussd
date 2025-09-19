<%@ include file="CommonInclude.jsp" %>
<iPhone_DematMenuRq>
    
     <Request1_NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </Request1_NavigationHeader> 
    
    <LogoutButton>
         <Type>Button</Type>
         <DisplayType>NavigationButton</DisplayType>
         <Alignment>Right</Alignment> 
         <Title>Logout</Title>
         <ImgSrc>logout_plain.png</ImgSrc>
         <Target Action="Logout">FutureBank_LoginTabPage</Target>
         <Style>10.2.1_LogoutButtonStyle</Style>
     </LogoutButton>
       <mba:mbparam/>   
    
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
        <Content>Demat Account</Content>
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
    </DashBoard_HelpButton >-->
    
     <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>                 
   
   
        <TransactionList_GenericView border="1">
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
                                <Frame X="20" Y="15" Width="280" Height="30" />
                            </BackgroundButton>
                            
                            <TransactionList_AccountNumber>
                                <Type>Display</Type>
                                <Content><mba:out name="DRPDWN_AccountNumber" object="cache" entity="ACCOUNTID"/></Content>
                                <Style>FMB_10.2.1_Accounts_TransactionList_WhiteDisplay</Style>
                                <Frame X="30" Y="15" Width="300" Height="30" />
                            </TransactionList_AccountNumber>
                            
                                                                                                                                                                 
                        </Column1>
                    </Canvas>
                </TransactionList_GenericView>
               
     
    <BillEnquiry>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>
        <Style>FMB_10.2.1_DematAccountButton</Style>
        <ImgSrc>grey.png</ImgSrc>
         <Target Action="Submit"></Target>
    </BillEnquiry>
    
    <DisplayList>
        <Type>Display</Type>
        <Content>Bill Enquiry Details</Content>
        <Style>FMB_10.2.1_VAS_RechargeMobileImageLinkDisplay</Style>
    </DisplayList>
    
     <TransactionStatus>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>
        <Style>FMB_10.2.1_DematAccountButton</Style>
        <ImgSrc>grey.png</ImgSrc>
         <Target Action="Submit"></Target>
       </TransactionStatus>
   
    <DisplayList>
        <Type>Display</Type>
        <Content>Transaction Status</Content>
        <Style>FMB_10.2.1_VAS_RechargeMobileImageLinkDisplay</Style>
    </DisplayList>
    
     <HoldingEnquiry>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>
        <Style>FMB_10.2.1_DematAccountButton</Style>
        <ImgSrc>grey.png</ImgSrc>
         <Target Action="Submit"></Target>
       </HoldingEnquiry>
   
    <DisplayList>
        <Type>Display</Type>
        <Content>Holding Enquiry</Content>
        <Style>FMB_10.2.1_VAS_RechargeMobileImageLinkDisplay</Style>
    </DisplayList>
    
     <ViewHolding>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>
        <Style>FMB_10.2.1_DematAccountButton</Style>
        <ImgSrc>grey.png</ImgSrc>
         <Target Action="Submit"></Target>
    </ViewHolding>
    
    <DisplayList>
        <Type>Display</Type>
        <Content>View Holding</Content>
        <Style>FMB_10.2.1_VAS_RechargeMobileImageLinkDisplay</Style>
    </DisplayList>
     
     <ISINEnquiry>
       <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>
        <Style>FMB_10.2.1_DematAccountButton</Style>
        <ImgSrc>grey.png</ImgSrc>
         <Target Action="Submit"></Target>
    </ISINEnquiry>
    
    <DisplayList>
        <Type>Display</Type>
        <Content>ISIN Enquiry</Content>
        <Style>FMB_10.2.1_VAS_RechargeMobileImageLinkDisplay</Style>
    </DisplayList>
    
    
    <!-- 
      <ISINEnquiry>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>
        <Style>FMB_10.2.1_DematAccountButton</Style>
        <ImgSrc>grey.png</ImgSrc>
         <Target Action="Submit"></Target>
    </ISINEnquiry>
    
    
   
    
	  
    <BillEnquiryDetailLink>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>
        <URL>FMB_DematAccount_BillEnquryDetailsLandingPage</URL>
        <Style>FMB_10.2.1_ServiceRequest_FirstImageLinkTwo</Style>
    </BillEnquiryDetailLink>
    
    <BillEnquiryDetailLinkDisplay>
        <Type>Display</Type>
        <Content>Bill Enquiry Details</Content>
        <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </BillEnquiryDetailLinkDisplay>

    
    <TransactionStatusLink>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>
        <URL>FMB_DematAccount_TransactionStatusLandingPage</URL>
        <Style>FMB_10.2.1_Request_SubsequentImageLink</Style>
    </TransactionStatusLink>
    
    
    <TransactionStatusLinkDisply>
        <Type>Display</Type>
        <Content>Transaction Status</Content>
        <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </TransactionStatusLinkDisply>  
    
    <HoldingEnquiryLink>
        <Type>ImageLink</Type>
        <URL>FMB_DematAccount_HoldingEnquryLandingPage</URL>        
        <ImgSrc>grey.png</ImgSrc>
        <Style>FMB_10.2.1_Request_SubsequentImageLink</Style>
    </HoldingEnquiryLink>
    
    
    <HoldingEnquiryLinkDisply>
        <Type>Display</Type>
        <Content>Holding Enquiry</Content>
        <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </HoldingEnquiryLinkDisply>
    
    
    <ViewHolding>
        <Type>ImageLink</Type>
        <URL>iPhone_ViewHoldingSummary</URL>
        <ImgSrc>grey.png</ImgSrc>
        <Style>FMB_10.2.1_Request_SubsequentImageLink</Style>
    </ViewHolding>
    
    
    <ViewHoldingLinkDisply>
        <Type>Display</Type>
        <Content>View Holding</Content>
        <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </ViewHoldingLinkDisply>
    
    
    <ISINEnquiry>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>
        <URL>iPhone_DematISINEnquiry</URL>
        <Style>FMB_10.2.1_Request_SubsequentImageLink</Style>
    </ISINEnquiry>
    
    
    <ISINEnquiryLinkDisply>
        <Type>Display</Type>
        <Content>ISIN Enquiry</Content>
        <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </ISINEnquiryLinkDisply>
    -->
   <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>   
         
</iPhone_DematMenuRq>