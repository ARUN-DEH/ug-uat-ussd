<%@ include file="CommonInclude.jsp"%>
<FixedDeposit_BreakConfirm>
    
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
        <Target Action="Logout">iPhone_LoginTabRq.xml</Target>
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
        <Content>Break Fixed Deposit</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    
  <mba:Help/>  
   <!--  <DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
    </DashBoard_HelpButton > -->
    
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
        <Mode View="GenericView" X="5" Y="35" Width="300" height="150"/>
        <Canvas>
            <Frame X="10" Y="35" Width="300" Height="150" 
                  Style=""/>
            <Column1>
                
                <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
                    <Frame X="0" Y="0" Width="300" Height="150" />
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>
                         

              <SuccessPage_ReferenceDisplay>
                  <Type>Display</Type>
                  <Content>Deposit account</Content>
                  <Style>10.2.1_TransactionList_HeaderLabel</Style>
                  <Frame X="15" Y="-15" Width="200" Height="60"/>
              </SuccessPage_ReferenceDisplay>
                
                
                <SuccessPage_AccountDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="Deposit_Account" object="cache" entity="ACCOUNTID"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="145" Y="-15" Width="200" Height="60"/>
                </SuccessPage_AccountDisplay>  
                
                    <seperator>
        <Type>Image</Type>
        <ImgSrc>seperator.png</ImgSrc>
        <AltText></AltText>
        <Style></Style>
        <Frame X="0" Y="30" Width="320" Height="2" />
    </seperator> 

                <SuccessPage_AmountDisplay>
                    <Type>Display</Type>
                    <Content>Amount to be broken</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="15" Width="200" Height="60"/>
                </SuccessPage_AmountDisplay>

                <SuccessPage_AmountValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="AMOUNT" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="145" Y="15" Width="200" Height="60"/>
                </SuccessPage_AmountValueDisplay>
                
                   <seperator>
        <Type>Image</Type>
        <ImgSrc>seperator.png</ImgSrc>
        <AltText></AltText>
        <Style></Style>
        <Frame X="0" Y="60" Width="320" Height="2" />
    </seperator> 

                <SuccessPage_DateDisplay>
                    <Type>Display</Type>
                    <Content>Date</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="45" Width="200" Height="60"/>
                </SuccessPage_DateDisplay>
                
                <SuccessPage_DateValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="DATE" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="145" Y="45" Width="200" Height="60"/>
                </SuccessPage_DateValueDisplay>
                
                   <seperator>
        <Type>Image</Type>
        <ImgSrc>seperator.png</ImgSrc>
        <AltText></AltText>
        <Style></Style>
        <Frame X="0" Y="90" Width="320" Height="2" />
    </seperator> 
      <SuccessPage_TransferDisplay>
                        <Type>Display</Type>
                        <Content>Transfer proceeds to</Content>
                        <Style>10.2.1_TransactionList_HeaderLabel</Style>
                        <Frame X="15" Y="75" Width="200" Height="60"/>
                    </SuccessPage_TransferDisplay>
                    
                    <SuccessPage_TransferValueDisplay>
                        <Type>Display</Type>
                        <Content><mba:out name="TRANSFER_TYPE" object="cache" /></Content>
                        <Style>10.2.1_TransactionList_HeaderLabel</Style>
                        <Frame X="145" Y="75" Width="200" Height="60"/>
                    </SuccessPage_TransferValueDisplay>
                    
                       <seperator>
            <Type>Image</Type>
            <ImgSrc>seperator.png</ImgSrc>
            <AltText></AltText>
            <Style></Style>
            <Frame X="0" Y="120" Width="320" Height="2" />
    </seperator> 
    <c:set var="Transfermode"  value="${requestScope['UI_CACHE_MANAGER'].cache['TRANSFERTYPE']}" />
	<c:if test="${Transfermode=='account'}">
      <SuccessPage_DepositDisplay>
                        <Type>Display</Type>
                        <Content>Account no.</Content>
                        <Style>10.2.1_TransactionList_HeaderLabel</Style>
                        <Frame X="15" Y="105" Width="200" Height="60"/>
                    </SuccessPage_DepositDisplay>
                    
                    <SuccessPage_DepositValueDisplay>
                        <Type>Display</Type>
                        <Content><mba:out name="DEPSITACCOUNT" object="cache" entity="ACCOUNTID"/></Content>
                        <Style>10.2.1_TransactionList_HeaderLabel</Style>
                        <Frame X="145" Y="105" Width="200" Height="60"/>
                    </SuccessPage_DepositValueDisplay>
                    
                       <seperator>
            <Type>Image</Type>
            <ImgSrc>seperator.png</ImgSrc>
            <AltText></AltText>
            <Style></Style>
            <Frame X="0" Y="150" Width="320" Height="2" />
    </seperator> 
    </c:if>
   
          
   
          </Column1>
            </Canvas>
        </SuccessPageForm_GenericView>
      
<c:set var="Authorization"  value="${requestScope['UI_CACHE_MANAGER'].cache['TXN_AUTH_RQD']}" />
ÃÂÃÂÃÂÃÂ ÃÂÃÂÃÂÃÂ ÃÂÃÂÃÂÃÂ ÃÂÃÂÃÂÃÂ    <c:if test="${Authorization=='Y'}">

      <NewATMPinRequestTxnPasswordBGImage>
        <Type>Image</Type>
        <ImgSrc>box_314x81.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_BillPayments_TxnPasswordGenericBGImage</Style>
    </NewATMPinRequestTxnPasswordBGImage>
    ÃÂÃÂÃÂÃÂ ÃÂÃÂÃÂÃÂ ÃÂÃÂÃÂÃÂ ÃÂÃÂÃÂÃÂ    </c:if> 

    <mba:authorization/>
  
     <c:set var="flag"  value="0" />
    <c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDB_ONLINE']}" />
 <c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDB_OFFLINE']}" /> 
	
     <c:if test="${online=='Y'}">
     	 <c:if test="${offline=='Y'}">
	 <c:set var="flag"  value="1" />
    <CancelButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Cancel</Value>                      
        <Style>FMB_10.2.1_FixedDeposit_CancelButton</Style>
        <ImgSrc>greyButtonRechargeMobile.png</ImgSrc>
        <Target Action="Back">iPhone_ServiceRqs</Target>
        
    </CancelButton> 
    </c:if>  
    </c:if>
    
	<c:if test="${online=='Y'}">
	 <c:if test="${offline=='Y'}">
	 <c:set var="flag"  value="1" />
    <SubmitOnline>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Submit online</Value>                      
        
        <Style>FMB_10.2.1_FixedDeposit_SubmitButton1New</Style>
        <ImgSrc>go_normal.png</ImgSrc>
        <Target Action="Submit"></Target>
        
    </SubmitOnline> 
   	
    <SubmitOFFline>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Submit to RM</Value>                      
        <Style>FMB_10.2.1_FixedDeposit_SubmitButton2New</Style>
        <ImgSrc>go_normal.png</ImgSrc>
        <Target Action="Submit"></Target>
        
    </SubmitOFFline> 
    </c:if>  
    </c:if>
    <c:if test="${flag=='0'}">
    <CancelButton>
            <Type>Button</Type>
            <DisplayType>Image</DisplayType>
            <Value>Cancel</Value>                      
            <Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
            <ImgSrc>greyButtonRechargeMobile.png</ImgSrc>
            <Target Action="Back">iPhone_ServiceRqs</Target>
            
    </CancelButton>
    </c:if>
    <c:if test="${offline=='Y'}">
     <c:if test="${flag=='0'}">
      <SubmitOFFline>
             <Type>Button</Type>
             <DisplayType>Image</DisplayType>
             <Value>Submit to RM</Value>                      
             
             <Style>FMB_10.2.1_FixedDeposit_SubmitButton3</Style>
             <ImgSrc>go_normal.png</ImgSrc>
             <Target Action="Submit"></Target>
             
    </SubmitOFFline> 
      </c:if>  
    </c:if>
     <c:if test="${online=='Y'}">
         <c:if test="${flag=='0'}">
          <SubmitOnline>
                 <Type>Button</Type>
                 <DisplayType>Image</DisplayType>
                 <Value>Submit online</Value>                      
                 
                 <Style>FMB_10.2.1_FixedDeposit_SubmitButton3</Style>
                 <ImgSrc>go_normal.png</ImgSrc>
                 <Target Action="Submit"></Target>
                 
        </SubmitOnline> 
          </c:if>  
    </c:if>
    
  <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
  
 
</FixedDeposit_BreakConfirm>