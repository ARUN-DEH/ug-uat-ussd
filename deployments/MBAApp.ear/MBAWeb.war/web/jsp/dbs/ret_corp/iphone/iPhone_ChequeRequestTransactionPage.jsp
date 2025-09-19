<%@ include file="CommonInclude.jsp" %>
<iPhone_ChequeRequestTransactionPage>
    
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
<mba:mbparam/>
    
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>New Cheque Book Request</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
      <mba:Help/>
     <mba:favorite/>
    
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

      
    
    <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="90" Width="300" height="300"/>
        <Canvas>
            <Frame X="10" Y="40" Width="300" Height="300" 
                  Style=""/>
            <Column1>
                
                <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
                    <Frame X="0" Y="0" Width="300" Height="245" />
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>

              <SuccessPage_ReferenceDisplay>
                  <Type>Display</Type>
                  <Content>Account ID</Content>
                  <Style>10.2.1_TransactionList_HeaderLabel</Style>
                  <Frame X="15" Y="-15" Width="200" Height="60"/>
              </SuccessPage_ReferenceDisplay>
                
                <SuccessPage_ReferenceValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="AccountIDCHK" object="cache" entity="ACCOUNTID"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="-15" Width="200" Height="60"/>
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
                    <Content>Total Cheques</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="15" Width="200" Height="60"/>
                </SuccessPage_AccountDisplay>

                <SuccessPage_AccountValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="Leaves" object="cache"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="15" Width="200" Height="60"/>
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
                    <Content>Charge Account</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="45" Width="200" Height="60"/>
                </SuccessPage_ChequeDisplay>
                
                <SuccessPage_ChequeValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="ChargeAccountIDCHK" object="cache" entity="ACCOUNTID"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="45" Width="200" Height="60"/>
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
                    <Content>Addressee Name</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="75" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="AddresseeName" object="cache"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="75" Width="200" Height="60"/>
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
                    <Content>Address 1</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="105" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="Address1" object="cache"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="105" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                   <seperator>
        <Type>Image</Type>
        <ImgSrc>seperator.png</ImgSrc>
        <AltText></AltText>
        <Style></Style>
        <Frame X="0" Y="150" Width="320" Height="2" />
    </seperator>        
                
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Address 2</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="135" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="Address2" object="cache"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="135" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                   <seperator>
        <Type>Image</Type>
        <ImgSrc>seperator.png</ImgSrc>
        <AltText></AltText>
        <Style></Style>
        <Frame X="0" Y="180" Width="320" Height="2" />
    </seperator>        
                
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>City, state</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="165" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="Address3" object="cache"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="165" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                  <seperator>
        <Type>Image</Type>
        <ImgSrc>seperator.png</ImgSrc>
        <AltText></AltText>
        <Style></Style>
        <Frame X="0" Y="210" Width="320" Height="2" />
    </seperator>       
                
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Pin Code</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="195" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="Address4" object="cache"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="195" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
             <!--   
                 <seperator>
        <Type>Image</Type>
        <ImgSrc>seperator.png</ImgSrc>
        <AltText></AltText>
        <Style></Style>
        <Frame X="0" Y="240" Width="320" Height="2" />
    </seperator>       
              
          -->      
         
               
          </Column1>
            </Canvas>
        </SuccessPageForm_GenericView>
    
    
    
   <!--  <NewATMPinRequestTxnPasswordBGImage>
        <Type>Image</Type>
        <ImgSrc>box_314x81.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_AccountTransfer_TxnPasswordGenericBGImage</Style>
    </NewATMPinRequestTxnPasswordBGImage>
    
    <NewATMPinRequestTransactionPasswordDisplay>
        <Type>Display</Type>
        <Content>Enter Transaction Password:</Content>
        <Style>FMB_10.2.1_ReportLostCardTxnPwdDisplay</Style>
        
    </NewATMPinRequestTransactionPasswordDisplay>
    
    <Mode>
        <Type>Password</Type>
        <Title></Title>
        <Rqd></Rqd>     
        <Style>FMB_10.2.1_ReportLostCardTxnPwdField</Style>
        <Placeholder></Placeholder>
    </Mode> -->
    <c:set var="Authorization"  value="${requestScope['UI_CACHE_MANAGER'].cache['TXN_AUTH_RQD']}" />
ÃÂ ÃÂ ÃÂ ÃÂ    <c:if test="${Authorization=='Y'}">

      <NewATMPinRequestTxnPasswordBGImage>
        <Type>Image</Type>
        <ImgSrc>box_314x81.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_BillPayments_TxnPasswordGenericBGImage</Style>
    </NewATMPinRequestTxnPasswordBGImage>
    ÃÂ ÃÂ ÃÂ ÃÂ    </c:if> 

    <mba:authorization/>
    
    <NewATMPinRequestCancelButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Cancel</Value>                      
        <Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
        <ImgSrc>greyButtonRechargeMobile.png</ImgSrc>
        <Target Action="Back">iPhone_ChequesLandingPage</Target>
    </NewATMPinRequestCancelButton> 
    
    <TransRq>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Submit</Value>                      
        <Style>FMB_10.2.1_ReportLostCard_CancelButton</Style>
        <ImgSrc>go_normal.png</ImgSrc>
        <Target Action="Submit"></Target>
    </TransRq>
    
    
    <MB_TXN_TYPE>
		<Type>HiddenDisplay</Type>
		<Content>CHK</Content>
	</MB_TXN_TYPE>
   <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

</iPhone_ChequeRequestTransactionPage>