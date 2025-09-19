<%@ include file="CommonInclude.jsp" %>
<iPhone_PreviewAddOtherBankBeneficiary>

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
        <Content>Add Beneficiary</Content>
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
   
    <mba:if test="${USERTYPE eq '2'}">
   	 	 <mba:set var="framesize" value="${(ValueObject9 +9) * 33}"></mba:set>
   </mba:if>
   <mba:if test="${USERTYPE eq '1'}">
   		 <mba:set var="framesize" value="${(ValueObject9 + 8) * 33}"></mba:set>
   </mba:if>
   
    
   <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="35" Width="300" height="${framesize}"/>
        <Canvas>
            <Frame X="10" Y="35" Width="300" Height="${framesize}" 
                  Style=""/>
            <Column1>
                
                <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
                    <Frame X="0" Y="0" Width="300" Height="${framesize}" />
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>
                
                <SuccessPage_ReferenceDisplay>
                    <Type>Display</Type>
                    <Content></Content>
                    <Style>10.2.1_TransactionList_HeaderLabelTwo</Style>
                    <Frame X="0" Y="-15" Width="300" Height="40"/>
                </SuccessPage_ReferenceDisplay>
                
                <SuccessPage_ReferenceDisplay>
                    <Type>Display</Type>
                    <Content>Beneficiary Details</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="-15" Width="200" Height="60"/>
                </SuccessPage_ReferenceDisplay>
                
                
                
                
                <SuccessPage_AccountDisplay>
                    <Type>Display</Type>
                    <Content>Beneficiary Name</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="10" Width="200" Height="60"/>
                </SuccessPage_AccountDisplay>
                
                <SuccessPage_AccountValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="BNF_NAME" object="cache"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="165" Y="10" Width="200" Height="60"/>
                </SuccessPage_AccountValueDisplay>
                
                
                
                <SuccessPage_ChequeDisplay>
                    <Type>Display</Type>
                    <Content>Nick Name</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="35" Width="200" Height="60"/>
                </SuccessPage_ChequeDisplay>
                
                <SuccessPage_ChequeValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="BNF_NICK_NAME" object="cache"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="165" Y="35" Width="200" Height="60"/>
                </SuccessPage_ChequeValueDisplay>
                
                
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Account No</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="65" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="BNF_ACCT_NUMBER" object="cache" entity="ACCOUNTID"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="165" Y="65" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Currency</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="95" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="BNF_ACCT_CRN" object="cache"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="165" Y="95" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Network Type</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="125" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="BNF_NETWORK_TYPE_DISP" object="cache"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="165" Y="125" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Bank</Content>
                        <Style>10.2.1_TransactionList_HeaderLabel</Style>
                        <Frame X="15" Y="155" Width="200" Height="60"/>
                    </SuccessPage_ReasonDisplay>
                    
                    
                    <mba:set var="bank" value="${ValueObject3}"/>
                    
                    <SuccessPage_ReasonDisplay>
                        <Type>Display</Type>
                        <Content><mba:out name="USER_SELECTED_BANK" object="cache"/></Content> <%-- Added By Swagath for CR34 [Ticket ID: 656195] [Routing Number Text Box] Starts --%>
                        <Style>10.2.1_TransactionList_HeaderLabel</Style>
                        <Frame X="165" Y="155" Width="200" Height="60"/>
                    </SuccessPage_ReasonDisplay>
                
                
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Account Type</Content>
                        <Style>10.2.1_TransactionList_HeaderLabel</Style>
                        <Frame X="15" Y="185" Width="200" Height="60"/>
                    </SuccessPage_ReasonDisplay>
                    
                        
                    
                    <SuccessPage_ReasonDisplay>
                        <Type>Display</Type>
                        <Content><mba:out name="BNF_ACCOUNT_TYPE_DISP" object="cache"/></Content>
                        <Style>10.2.1_TransactionList_HeaderLabel</Style>
                        <Frame X="165" Y="185" Width="200" Height="60"/>
                    </SuccessPage_ReasonDisplay>
      <%-- Added By Nisha for CR34 [Ticket ID: 656195] [Routing Number Text Box] Starts --%>              
                     <SuccessPage_ReasonDisplay>
		                        <Type>Display</Type>
		                        <Content>Routing Number</Content>
		                            <Style>10.2.1_TransactionList_HeaderLabel</Style>
		                            <Frame X="15" Y="215" Width="200" Height="60"/>
		                        </SuccessPage_ReasonDisplay>
		                        
		                            
		                        
		                        <SuccessPage_ReasonDisplay>
		                            <Type>Display</Type>
		                            <Content><mba:out name="Routing_Num" object="cache"/></Content>
		                            <Style>10.2.1_TransactionList_HeaderLabel</Style>
		                            <Frame X="165" Y="215" Width="200" Height="60"/>
                    </SuccessPage_ReasonDisplay>
   <%-- Added By Nisha for CR34 [Ticket ID: 656195] [Routing Number Text Box] Ends --%>                 
               
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="50" Width="320" Height="2" />
    			</seperator>
    			
    			<seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="80" Width="320" Height="2" />
    			</seperator>
    			
    			<seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="110" Width="320" Height="2" />
    			</seperator>
    			
    			<seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="140" Width="320" Height="2" />
    			</seperator>
    			
    			<seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="170" Width="320" Height="2" />
    			</seperator>
    			<seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="200" Width="320" Height="2" />
    			</seperator>
    			
    			<mba:set var="ycord" value="${215}"></mba:set>
    			<mba:set var="seperatorcord" value="${200}"></mba:set>
                            
                <mba:if test="${USERTYPE eq '2'}">
                
                 <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Access Type</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="${ycord+30}" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                      
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="ACCESS_TYPE" object="cache"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="165" Y="${ycord+30}" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                            
                <seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="${seperatorcord+30}" Width="320" Height="2" />
    			</seperator>
    			
    			<mba:set var="ycord" value="${ycord+30}"></mba:set>
    			<mba:set var="seperatorcord" value="${seperatorcord+30}"></mba:set>
    				
                </mba:if>
    			
    			<SuccessPage_ReferenceDisplay>
                    <Type>Display</Type>
                    <Content>.</Content>
                    <Style>10.2.1_TransactionList_HeaderLabelTwo</Style>
                    <Frame X="0" Y="${ycord+50}" Width="300" Height="30"/>
                </SuccessPage_ReferenceDisplay>
                
                 <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Confirmation Details Via</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="${ycord+35}" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
    			
    			
    			<mba:set var="ycord" value="${ycord+65}"></mba:set>
    			<mba:set var="seperatorcord" value="${seperatorcord+95}"></mba:set>
    			
    			 <mba:forEach items="${ValueObject8}" var="notificationDetails" varStatus="rowCounter">
    			 
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>${notificationDetails.notificationChannel}</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="${ycord}" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content>${notificationDetails.notificationAddress}</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="${ycord}" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
           
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="${seperatorcord}" Width="320" Height="2" />
    			</seperator> 
    			 
    			<mba:set var="ycord" value="${ycord+30}"></mba:set> 
                <mba:set var="seperatorcord" value="${seperatorcord+30}"></mba:set>
                
    			</mba:forEach>
    			
            </Column1>
            </Canvas>
        </SuccessPageForm_GenericView>

    
    
    <NewATMPinRequestTxnPasswordBGImage>
        <Type>Image</Type>
        <ImgSrc>box_314x81.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_ManageBeneficiaryAddPayee_TxnPasswordGenericBGImage</Style>
    </NewATMPinRequestTxnPasswordBGImage>
    
    <mba:authorization />
    
     <CancelRq>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Cancel</Value>        
        <Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
        <ImgSrc>greyButtonRechargeMobile.png</ImgSrc>
        <Target Action="Back">iPhone_TransactionMenu</Target>
    </CancelRq> 
    
    <SubmitRq>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Submit</Value>                      
       <Style>FMB_10.2.1_ReportLostCard_CancelButton</Style>
        <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
        <Target Action="Submit"></Target>
    </SubmitRq>
    
    
   
       <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>  
    			<mba:mbparam/> 
                

</iPhone_PreviewAddOtherBankBeneficiary>