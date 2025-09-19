<%@ include file="CommonInclude.jsp" %>
<Success_RDC_Transfer>
    
     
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
     
    
     
     <mba:mbparam/>  
     
     
     <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Deposit Cheque</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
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
       
  
               
                <SearchTransactionsFormGenericView border="1">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="9" Y="0" Width="300" Height="350"/>
            <Rec1>
            <Frame X="0" Y="0" Width="320" Height="350" Style=""/>
            <Column1>
            <Line1>
								<Type>Image</Type>
								<ImgSrc>bg_title.png</ImgSrc>
								<AltText></AltText>
								<UMEEnabled>True</UMEEnabled>
								<DisplayStyle>IMG</DisplayStyle>
								<Frame X="0" Y="30" Width="320" Height="50" />								
							</Line1>
            <TransactionList_Date>
                                <Type>Display</Type>
                                <Content>Check Deposited Successfully</Content>
                                <ImgSrc></ImgSrc>
                                <Style>RDC_Header</Style>
                                <Frame X="50" Y="45" Width="320" Height="20"/>
             </TransactionList_Date>
             <mba:menuAccess menuid="RINFT,CINFT">	
             <BtnAnotherDeposit>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Make Another Deposit</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Submit">iPhone_Initiate_RDC_Transfer&amp;menuId=MRDC</Target>
                    <Frame X="75" Y="310" Width="150" Height="30" />
                </BtnAnotherDeposit>
                </mba:menuAccess>
             <TransactionList_MainTable border="1">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericViewInTable" X="0" Y="90" Width="320" Height="192"/>
                    <Rec1>
                        <Frame X="0" Y="0" Width="280" Height="48" Style="" TargetURL=""/>
                        <Column1>
                            
                            <TransactionList_Date>
                                <Type>Display</Type>
                                <Content>Transaction ID</Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="20" Y="10" Width="100" Height="20"/>
                            </TransactionList_Date>
                            <Deposit_To>
                                <Type>Display</Type>
                                <Content>${TRANSACTION_ID}</Content>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Frame X="20" Y="30" Width="280" Height="20"/>
                            </Deposit_To>
                       
                                  
                        </Column1>
                    </Rec1>
                    <Rec1>
                        <Frame X="0" Y="0" Width="280" Height="48" Style="" TargetURL=""/>
                        <Column1>
                            
                            <TransactionList_Date>
                                <Type>Display</Type>
                                <Content>Deposit To</Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="20" Y="10" Width="100" Height="20"/>
                            </TransactionList_Date>
                            <Deposit_To>
                                <Type>Display</Type>
								<Content><mba:out value="${ValueObject1[CREDIT_ACCOUNT].accountNumber}" entity="ACCOUNTID" /> - ${ValueObject1[CREDIT_ACCOUNT].accountNickName}</Content>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Frame X="20" Y="30" Width="280" Height="20"/>
                            </Deposit_To>
                       
                                  
                        </Column1>
                    </Rec1>
                    <Rec1>
                        <Frame X="0" Y="0" Width="280" Height="48" Style="" TargetURL=""/>
                        <Column1>
                           <TransactionList_Date>
                                <Type>Display</Type>
                                <Content>Amount</Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="20" Y="10" Width="100" Height="20"/>
                            </TransactionList_Date>
                            <Deposit_To>
                                <Type>Display</Type>
								<Content>${TXN_CRN} ${ENTRY_AMT}</Content>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Frame X="20" Y="30" Width="100" Height="20"/>
                            </Deposit_To>
                        </Column1>
                    </Rec1> 
                    </TransactionList_MainTable>
          	
                    
                
               
            </Column1>
            </Rec1>
            </SearchTransactionsFormGenericView>
  

             
                                              
     <UserType>
		<Type>HiddenDisplay</Type>
		<Content><mba:out name="USER_TYPE" object="cache" scope="session"/></Content>
	</UserType>            
      

 	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
     
</Success_RDC_Transfer>