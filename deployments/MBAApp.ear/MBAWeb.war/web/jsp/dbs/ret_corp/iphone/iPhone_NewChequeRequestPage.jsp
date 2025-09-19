<%@ include file="CommonInclude.jsp" %>
<iPhone_NewChequeRequestPage>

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
        <Content>New Cheque Book Request</Content>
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
  
    <FirstHeaderImage>
        <Type>Image</Type>
        <ImgSrc>bg1.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_chequebokrequest_GenericBGImageThree</Style>
    </FirstHeaderImage>

       <!-- FMB_10.2.1_ChequeBookRequestSuccessHeaderGenericView-->
    <SearchTransactionsFormGenericView border="1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="4" Y="40" Width="312" Height="320"/>
        <Rec1>
            <Frame X="4" Y="40" Width="312" Height="320" Style=""/>
            <Column1>
            
            
                
                
                <AccountID>
                    <Type>Custom</Type> 
        			<DataTypeName>Select Account</DataTypeName> 
        			<Data> 
            		<mba:out name="FROM_ACCOUNTS_NEW_CHEQ" object="cache"/>                  
        			</Data>                 
                </AccountID>
                

            
                
                                
                <TotalChequesDisplay>
                    <Type>Display</Type>
                    <Content>Total Cheques</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="10" Y="44" Width="100" Height="40" />
                </TotalChequesDisplay>

                
               
                <Leaves>
                    <Type>Options</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Options>
                         <mba:out name="NO_OF_CHEQ_NEW_CHEQ" object="cache"/>

                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleSmall</Style>
                    <Placeholder>Select</Placeholder>
                    <Frame X="110" Y="4" Width="70" Height="40" />                    
                </Leaves> 
                <!--
                <RechargeModeDisplay>
                    <Type>Display</Type>
                    <Content>Amount: 25 INR:</Content>
                    <Style>FMB_10.2.1_ItallicDisplayStyle</Style>
                    <Frame X="190" Y="44" Width="100" Height="40" />
                </RechargeModeDisplay>

              -->
                
               
                
                
                
                <ChargeAccountID>
                    <Type>Custom</Type> 
        <DataTypeName>Select Account</DataTypeName> 
        <Data> 
            <mba:out name="FROM_ACCOUNTS_NEW_CHEQ" object="cache"/>                   
        </Data>                  
                </ChargeAccountID> 
                
                
      <AddresseeNameDisplay>
        <Type>Display</Type>
        <Content>Addressee Name</Content>
        <Style>FMB_10.2.1_NormalDisplayStyle</Style>
        <Frame X="10" Y="123" Width="100" Height="40" />
    </AddresseeNameDisplay>  
    
     <AddresseeName>
        <Type>Text</Type>
        <Title></Title>
        <Rqd>True</Rqd>       
        <Style></Style>
        <Frame X="110" Y="130" Width="192" Height="30" /> 
        <Placeholder></Placeholder>
    </AddresseeName>        
    
        <AddressDisplay>
        <Type>Display</Type>
        <Content>Address</Content>
        <Style>FMB_10.2.1_NormalDisplayStyle</Style>
        <Frame X="10" Y="163" Width="100" Height="40" />
    </AddressDisplay>  
    
     <Address1>
        <Type>Text</Type>
        <Title></Title>
        <Rqd>True</Rqd>   
        <Size>30</Size>  
        <Style></Style>
        <Frame X="110" Y="170" Width="192" Height="30" /> 
        <Placeholder></Placeholder>
    </Address1>       
     <Address2Display>
        <Type>Display</Type>
        <Content>Area</Content>
        <Style>FMB_10.2.1_NormalDisplayStyle</Style>
        <Frame X="10" Y="203" Width="100" Height="40" />
    </Address2Display> 
     <Address2>
        <Type>Text</Type>
        <Title></Title>
        <Rqd></Rqd>     
        <Style></Style>
        <Size>30</Size>
        <Frame X="110" Y="210" Width="192" Height="30" /> 
        <Placeholder></Placeholder>
    </Address2>     
    <Address3Display>
        <Type>Display</Type>
        <Content>City</Content>
        <Style>FMB_10.2.1_NormalDisplayStyle</Style>
        <Frame X="10" Y="243" Width="100" Height="40" />
    </Address3Display>     
         <Address3>
        <Type>Text</Type>
        <Title></Title>
        <Rqd></Rqd>     
        <Style></Style>
        <Size>30</Size>
        <Frame X="110" Y="250" Width="192" Height="30" /> 
        <Placeholder></Placeholder>
    </Address3>  
     <Address4Display>
        <Type>Display</Type>
        <Content>Pincode</Content>
        <Style>FMB_10.2.1_NormalDisplayStyle</Style>
        <Frame X="10" Y="283" Width="100" Height="40" />
    </Address4Display>  
    <Address4>
        <Type>Text</Type>
        <Title></Title>
        <Rqd>True</Rqd>  
        <Style></Style>
        <Size>30</Size>
        <Frame X="110" Y="290" Width="192" Height="30" /> 
        <Placeholder></Placeholder>
    </Address4>                                              
            </Column1>         
        </Rec1>
    </SearchTransactionsFormGenericView>
    
    
      <NewATMPinRequestTxnPasswordBGImage>
        <Type>Image</Type>
        <ImgSrc>box_314x81.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_ChqBookRequest_TxnPasswordGenericBGImageThree</Style>
    </NewATMPinRequestTxnPasswordBGImage>
    
    <TransactionPasswordDisplay>
        <Type>Display</Type>
        <Content>Transaction remarks:</Content>
        <Style>FMB_10.2.1_chequebookrequestTxnPwdDisplay</Style>
    </TransactionPasswordDisplay>
    
    <TransactionPasswordField>
        <Type>Text</Type>
        <Title></Title>
        <Rqd></Rqd>     
        <Style>FMB_10.2.1_chequebookrequestTxnPwdField</Style>
        <Placeholder></Placeholder>
        <Size>25</Size>
    </TransactionPasswordField>  
    
    
    <VAS_RechargeMobileCancelButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Cancel</Value>                      
        <Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
        <ImgSrc>greyButtonRechargeMobile.png</ImgSrc>
        <Target Action="Back"></Target>
    </VAS_RechargeMobileCancelButton>
    
     <SubmitOfflineRq>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Submit</Value>                      
        <Style>FMB_10.2.1_ReportLostCard_CancelButton</Style>
        <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
        <Target Action="Submit"></Target>
    </SubmitOfflineRq>
 

	<HiddenHead>
		<Type>HiddenDisplay</Type>
		<Content>New Chequebook request</Content>
	</HiddenHead>
	
	<REQUESTID>
		<Type>HiddenDisplay</Type>
		<Content>CHK</Content>
	</REQUESTID>


    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

</iPhone_NewChequeRequestPage>