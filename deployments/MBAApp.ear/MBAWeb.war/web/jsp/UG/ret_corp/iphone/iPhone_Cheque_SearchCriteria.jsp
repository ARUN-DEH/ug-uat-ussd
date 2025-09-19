<%@ include file="CommonInclude.jsp" %>
<iPhone_Cheque_SearchCriteria>
    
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
        <Content>Cheques Inquiry</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
     <mba:Help/>
     <mba:favorite/>
     <!--<DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_twoTwo</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="Back">FMB_10.2.1_Accounts_SearchTransactions</Target>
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
                    <Mode View="GenericView" X="4" Y="40" Width="312" Height="160"/>
                    <Canvas>
                        <Frame X="4" Y="40" Width="312" Height="160" Style="FMB_10.2."/>
                        <Column1>
                        
                        
                            <FirstHeaderImage>
                                <Type>Image</Type>
                                <ImgSrc>bg1.png</ImgSrc>
                                <AltText></AltText>
                                <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
                                <Frame X="" Y="0" Width="312" Height="150" />
                            </FirstHeaderImage>
                            
                            
                            
                     
                 <OPERATIVEACCOUNTID>
		        <Type>Custom</Type> 
		        <DataTypeName>Select Account</DataTypeName> 
		        <Data> 
		            <mba:forEach items="${ValueObject1}" var="account" >
		            <Title><mba:out value="${account.accountNumber}" entity="ACCOUNTID"/></Title> 
                    <Value><mba:out value="${account.accountNumber}"/></Value>
		            </mba:forEach>                   
		        </Data>
               </OPERATIVEACCOUNTID> 
                            
                            
                           <DateDisplay>
                    <Type>Display</Type>
                    <Content>Date Range</Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_SearchListDisplayTwo</Style>
                     <Frame X="10" Y="50" Width="100" Height="35" />


                </DateDisplay>
                
                <FROM_DATE>
                    <Type>Date</Type>
                    <Title></Title>
                    <Rqd></Rqd> 
                    <Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
                    <Placeholder></Placeholder>
                    <Frame X="105" Y="57" Width="90" Height="28" />
                    <ValidationEnabled>false</ValidationEnabled>
                </FROM_DATE> 
                
                <TO_DATE>
                    <Type>Date</Type>
                    <Title></Title>
                    <Rqd></Rqd>                  
                    <Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
                    <Placeholder></Placeholder>
                    <Frame X="200" Y="57" Width="90" Height="28" />
		      <ValidationEnabled>false</ValidationEnabled>
                </TO_DATE> 

    
                 <!--
                            <Gobutton>
                                    <Type>Button</Type>
                                    <DisplayType>Image</DisplayType>
                                    <Value>Go</Value>                      
                                    <Style>FMB_10.2.1_SearchTransactions_GoButton</Style>
                                    <ImgSrc>chq_go.png</ImgSrc>
                                    <Target Action="Submit"></Target>
                                    <Frame X="90" Y="100" Width="38" Height="30" />
                            </Gobutton>
                        -->
                             <ChequeInq>
                                    <Type>Button</Type>
                                    <DisplayType>Image</DisplayType>
                                    <Value>Inquire</Value>                      
                                    <Style>FMB_10.2.1_SearchTransactions_GoButton</Style>
                                    <ImgSrc>make.png</ImgSrc>
                                    <Target Action="Submit"></Target>
                                    <Frame X="110" Y="100" Width="130" Height="30" />
                            </ChequeInq>

                                                                                                                                                             
                        </Column1>
                    </Canvas>
                </TransactionList_GenericView>
                
 	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
     
</iPhone_Cheque_SearchCriteria>
