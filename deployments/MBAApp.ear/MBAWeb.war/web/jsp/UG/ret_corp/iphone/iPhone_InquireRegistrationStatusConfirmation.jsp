<%@ include file="CommonInclude.jsp" %>
<c:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />

<iPhone_InquireRegistrationStatusConfirmation>

    <NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </NavigationHeader> 

    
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
        <Content>Customer Self Enrollment Details</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    <mba:favorite/>
    
    <HelpButton>
     <Type>Button</Type>
     <DisplayType>Image</DisplayType>
     <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
     <ImgSrc>faq_btn.png</ImgSrc>
     <Target Action="New">NonLoggedInnContextHelp_Android_Iphone&amp;helpPage=iPhone_InquireRegistrationStatusConfirmation&amp;__AUTHENTICATE__=true&amp;USER_TYPE=1&amp;AUTHENTICATION_REQUEST=True</Target>
    </HelpButton>
 	   

       <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="35" Width="300" height="580"/>
        <Canvas>
            <Frame X="10" Y="45" Width="300" Height="580" Style=""/>
            <Column1>
                
                <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
                    <Frame X="0" Y="0" Width="300" Height="520"/>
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
                    <Content>Request ID</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="-15" Width="200" Height="60"/>
                </SuccessPage_AccountDisplay>
                
                <SuccessPage_AccountValueDisplay>
                    <Type>Display</Type>
					<Content><mba:out value="${REQUEST_ID_OUTPUT}"/></Content>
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
					<Content>Request Type</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="15" Width="200" Height="60"/>
                </SuccessPage_ChequeDisplay>
                
                <SuccessPage_ToAccountValueDisplay>
                    <Type>Display</Type>
					<Content>Offline</Content>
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
					<Content>Request Date</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="45" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <referenceNumber>
                     <Type>Display</Type>
					<Content><mba:out value="${REQUEST_DATE}"/></Content>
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
					<Content>Request Status</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="75" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                     <Type>Display</Type>
					<Content>Approved</Content>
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
					<Content>Name</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="105" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                
                <SuccessPage_ReasonValueDisplay>
                     <Type>Display</Type>
                     <Content>
						<mba:out value="${USERDEATILSVO.firstName}"/> <mba:out value="${USERDEATILSVO.middleName}"/> <mba:out value="${USERDEATILSVO.lastName}"/>
					</Content>                    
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
					<Content>Customer ID</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="135" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_DateValueDisplay>
                    <Type>Display</Type>
					<Content><mba:out value="${USERDEATILSVO.customerId}"/></Content>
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
					<Content>Account No.</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="165" Width="200" Height="60"/>
                </DisplayLabel>
                
                <DisplayLabel>
                    <Type>Display</Type>
					<Content><mba:out value="${USERDEATILSVO.accountId}"/></Content>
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
					<Content>Gender</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="195" Width="200" Height="60"/>
                </DisplayLabel>
                
                <DisplayLabel>
                    <Type>Display</Type>
                    <Content>
						<mba:if test="${USERDEATILSVO.gender eq 'M'}">
							Male
						</mba:if>
						<mba:if test="${USERDEATILSVO.gender eq 'F'}">
							Female
						</mba:if>
					</Content>                    
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="135" Y="195" Width="200" Height="60"/>
                </DisplayLabel>

                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="240" Width="320" Height="2" />
    			</seperator>
    			
    			<DisplayLabel>
                    <Type>Display</Type>
					<Content>Date of Birth</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="225" Width="200" Height="60"/>
                </DisplayLabel>
                
                <DisplayLabel>
                    <Type>Display</Type>
					<Content><mba:out value="${USERDEATILSVO.dob}"/></Content>                    
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="135" Y="225" Width="200" Height="60"/>
                </DisplayLabel>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="270" Width="320" Height="2" />
    			</seperator>
    			
    			<DisplayLabel>
                    <Type>Display</Type>
					<Content>Mobile Number</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="255" Width="200" Height="60"/>
                </DisplayLabel>
                
                <DisplayLabel>
                    <Type>Display</Type>
					<Content><mba:out value="${USERDEATILSVO.mobileNumber}"/></Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="135" Y="255" Width="200" Height="60"/>
                </DisplayLabel>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="300" Width="320" Height="2" />
    			</seperator>
    			
    			<DisplayLabel>
                    <Type>Display</Type>
					<Content>Email ID</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="285" Width="200" Height="60"/>
                </DisplayLabel>
                
                <DisplayLabel>
                    <Type>Display</Type>
					<Content><mba:out value="${USERDEATILSVO.emailId}"/></Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="135" Y="285" Width="200" Height="60"/>
                </DisplayLabel>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="330" Width="320" Height="2" />
    			</seperator>
                
                <ContinueButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Continue</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="150" Y="375" Width="70" Height="30" />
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
                    <Frame X="75" Y="375" Width="70" Height="30" />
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
                    <Frame X="75" Y="375" Width="70" Height="30" />
                </CancelButton> 
    	</mba:otherwise>  
    	</mba:choose>  
             
            </Column1>
        </Canvas>
    </SuccessPageForm_GenericView>
    
    	
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	
</iPhone_InquireRegistrationStatusConfirmation>
