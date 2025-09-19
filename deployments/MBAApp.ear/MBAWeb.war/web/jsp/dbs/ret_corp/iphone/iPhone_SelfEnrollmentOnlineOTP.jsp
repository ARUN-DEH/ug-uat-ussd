<%@ include file="CommonInclude.jsp" %>
<c:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />

<iPhone_SelfEnrollmentOnlineOTP>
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
        <Content>Authorization</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <HelpButton>
     <Type>Button</Type>
     <DisplayType>Image</DisplayType>
     <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
     <ImgSrc>faq_btn.png</ImgSrc>
     <Target Action="New">NonLoggedInnContextHelp_Android_Iphone&amp;helpPage=iPhone_SelfEnrollmentOnlineOTP&amp;__AUTHENTICATE__=true&amp;USER_TYPE=1&amp;AUTHENTICATION_REQUEST=True</Target>
    </HelpButton>
       
     <!--<DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
    </DashBoard_HelpButton >-->
    
    <!--  <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>         
     -->
	 
	   
     	
     
       <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="35" Width="300" height="500"/>
        <Canvas>
            <Frame X="10" Y="45" Width="300" Height="500" Style=""/>
             <mba:set var="SelfenrollOnlineDetails" value="${USERDEATILSVO}"></mba:set>
            
            <Column1>
                
                <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
                    <Frame X="0" Y="0" Width="300" Height="420"/>
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>
                
                              
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="30" Width="320" Height="2" />
    			</seperator>  
                
                
                
                <SuccessPage_AccountDisplay>
                    <Type>Display</Type>
                    <Content>Name</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="-15" Width="200" Height="60"/>
                </SuccessPage_AccountDisplay>
                
                <SuccessPage_AccountValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${SelfenrollOnlineDetails.firstName}"/> <mba:out value="${SelfenrollOnlineDetails.middleName}"/> <mba:out value="${SelfenrollOnlineDetails.lastName}"/>
                    </Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="135" Y="-15" Width="200" Height="60"/>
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
                    <Content>Customer ID</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="15" Width="200" Height="60"/>
                </SuccessPage_ChequeDisplay>
                
                <SuccessPage_ToAccountValueDisplay>
                    <Type>Display</Type>
					<Content><mba:out value="${SelfenrollOnlineDetails.customerId}"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="135" Y="15" Width="200" Height="60"/>
                </SuccessPage_ToAccountValueDisplay>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="90" Width="320" Height="2" />
    			</seperator>  
                
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Account No.</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="45" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <referenceNumber>
                     <Type>Display</Type>
					<Content><mba:out value="${SelfenrollOnlineDetails.accountId}"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="135" Y="45" Width="200" Height="60"/>
                </referenceNumber>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="120" Width="320" Height="2" />
    			</seperator>  
                
               

			
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Gender</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="75" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                     <Type>Display</Type>
				<Content><mba:out value="${SelfenrollOnlineDetails.gender}"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="135" Y="75" Width="200" Height="60"/>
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
                    <Content>Date of Birth</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="105" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                
                <SuccessPage_ReasonValueDisplay>
                     <Type>Display</Type>
					<Content><mba:out value="${SelfenrollOnlineDetails.dob}"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="135" Y="105" Width="200" Height="60"/>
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
                    <Content>Mobile No.</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="135" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_DateValueDisplay>
                    <Type>Display</Type>
					<Content><mba:out value="${SelfenrollOnlineDetails.mobileNumber}"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="135" Y="135" Width="200" Height="60"/>
                </SuccessPage_DateValueDisplay>
                 <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="180" Width="320" Height="2" />
    			</seperator> 
                
               
 					<DisplayLabel>
                    <Type>Display</Type>
                    <Content>Email ID</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="165" Width="200" Height="60"/>
                </DisplayLabel>
                
                <DisplayLabel>
                    <Type>Display</Type>
					<Content><mba:out value="${SelfenrollOnlineDetails.emailId}"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="135" Y="165" Width="200" Height="60"/>
                </DisplayLabel>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="210" Width="320" Height="2" />
    			</seperator>
    			
    			
    			<DisplayLabel>
                    <Type>Display</Type>
                    <Content>If you have already received OTP, please enter the OTP and Submit. Else, please 'Generate OTP' </Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="10" Y="190" Width="285" Height="120"/>
                </DisplayLabel>
                
               
    			
    			 <DisplayLabel>
                    <Type>Display</Type>
                    <Content>SMS OTP</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="9" Y="275" Width="200" Height="30"/>
                </DisplayLabel>
                
  
                <OTP>
                    <Type>Number</Type>
                    <Title></Title>
                    <Value></Value>
                    <Placeholder></Placeholder>
                    <Size></Size>
                    <Rqd></Rqd>
                    <Style></Style>
                    <Frame X="9" Y="303" Width="160" Height="30" />
                </OTP>
                
                   <SelfEnroll_GenerateOTP>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Generate OTP</Value>                      
                    <Style>FMB_10.2.1_LoginPage_GoButton</Style>
                    <ImgSrc>goNormal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="187" Y="303" Width="100" Height="30" />
                </SelfEnroll_GenerateOTP>
                
                <ContinueButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Continue</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="150" Y="355" Width="70" Height="30" />
                </ContinueButton>
                
              		<mba:choose>
		<mba:when test="${buildtype eq 'Pwd'}">
                <CancelButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="New">iPhone_LoginTabRqUserPwd.xml</Target>
                    <Frame X="75" Y="355" Width="70" Height="30" />
                </CancelButton>    
       </mba:when>
        <mba:otherwise>
                    <CancelButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="New">iPhone_LoginTabRq.xml</Target>
                    <Frame X="75" Y="355" Width="70" Height="30" />
                </CancelButton> 
    	</mba:otherwise>  
    	</mba:choose>   
    	  
               
             
            </Column1>
        </Canvas>
    </SuccessPageForm_GenericView>
    	
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
 
	

</iPhone_SelfEnrollmentOnlineOTP>
           