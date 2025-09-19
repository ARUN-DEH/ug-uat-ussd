<%@ include file="CommonInclude.jsp" %>
<c:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />

<iPhone_SelfEnrollmentOnlineCredit>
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
        <Content>Authorization</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <HelpButton>
     <Type>Button</Type>
     <DisplayType>Image</DisplayType>
     <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
     <ImgSrc>faq_btn.png</ImgSrc>
     <Target Action="New">NonLoggedInnContextHelp_Android_Iphone&amp;helpPage=iPhone_SelfEnrollmentOnlineCredit&amp;__AUTHENTICATE__=true&amp;USER_TYPE=1&amp;AUTHENTICATION_REQUEST=True</Target>
    </HelpButton>
       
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
    
	 
	   
  
  
       <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="35" Width="300" height="580"/>
        <Canvas>
            <Frame X="10" Y="45" Width="300" Height="580" Style=""/>
            <mba:set var="SelfenrollOnlineDetails" value="${USERDEATILSVO}"></mba:set>
            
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
                    <Content>Name</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="-15" Width="200" Height="60"/>
                </SuccessPage_AccountDisplay>
                
                <SuccessPage_AccountValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${SelfenrollOnlineDetails.firstName}"/> <mba:out value="${SelfenrollOnlineDetails.middleName}"/> <mba:out value="${SelfenrollOnlineDetails.lastName}"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="135" Y="-15" Width="200 " Height="60"/>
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
                    <Content>Please enter your Credit Card details</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="10" Y="180" Width="285" Height="120"/>
                </DisplayLabel>

    			
    			 <DisplayLabel>
                    <Type>Display</Type>
                    <Content>Card Number</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="260" Width="200" Height="30"/>
                </DisplayLabel>
                
  
                <CardNumber1>
                    <Type>Password</Type>
                    <Title></Title>
                    <Value></Value>
                    <Placeholder></Placeholder>
                    <Size></Size>
                    <Rqd>True</Rqd>
                    <Style></Style>
                    <Frame X="9" Y="288" Width="65" Height="30" />
                </CardNumber1>
                <DisplayLabel>
                    <Type>Display</Type>
                    <Content>-</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="76" Y="288" Width="5" Height="30"/>
                </DisplayLabel>
                <CardNumber2>
                    <Type>Password</Type>
                    <Title></Title>
                    <Value></Value>
                    <Placeholder></Placeholder>
                    <Size></Size>
                    <Rqd>True</Rqd>
                    <Style></Style>
                    <Frame X="83" Y="288" Width="65" Height="30" />
                </CardNumber2>
                <DisplayLabel>
                    <Type>Display</Type>
                    <Content>-</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="288" Width="5" Height="30"/>
                </DisplayLabel>
                <CardNumber3>
                    <Type>Password</Type>
                    <Title></Title>
                    <Value></Value>
                    <Placeholder></Placeholder>
                    <Size></Size>
                    <Rqd>True</Rqd>
                    <Style></Style>
                    <Frame X="157" Y="288" Width="65" Height="30" />
                </CardNumber3>
                <DisplayLabel>
                    <Type>Display</Type>
                    <Content>-</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="224" Y="288" Width="5" Height="30"/>
                </DisplayLabel>
                <CardNumber4>
                    <Type>Password</Type>
                    <Title></Title>
                    <Value></Value>
                    <Placeholder></Placeholder>
                    <Size></Size>
                    <Rqd>True</Rqd>
                    <Style></Style>
                    <Frame X="229" Y="288" Width="65" Height="30" />
                </CardNumber4>
                
                
                 <DateRangeDisplay>
                    <Type>Display</Type>
                    <Content>Card Expiry Date</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="323" Width="100" Height="30" />
                </DateRangeDisplay>
                
                
                
                
                 <CardExpiryMonth>               
					<Type>Options</Type>
					<Rqd>True</Rqd>
				    <PlaceHolder></PlaceHolder>
				    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Frame X="9" Y="320" Width="100" Height="30" />
					<Options>
					<Option>
							<Content>Month</Content>
							<Value>Month</Value>
							<Selected>1</Selected>
						</Option>
						<mba:out name="CC_MONTH_LIST" object="cache"/>
					</Options>
				</CardExpiryMonth>
                
                
                
                <CardExpiryYear>               
					<Type>Options</Type>
					<Rqd>True</Rqd>
				    <PlaceHolder></PlaceHolder>
				    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Frame X="119" Y="320" Width="100" Height="30" />
					<Options>						
						<mba:out name="CC_YEAR_LIST" object="cache"/>
					</Options>
                </CardExpiryYear>
      
                <login_MPIN>
                    <Type>Display</Type>
                    <Content>PIN</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="386" Width="90" Height="30" />
                </login_MPIN>
                
               <AtmPin>
		        <Type>Password</Type>
		        <Title></Title>
		        <Value></Value>
		        <Placeholder></Placeholder>
		        <Size>4</Size>
		        <Rqd>True</Rqd>
		        <Style></Style>
		        <Frame X="9" Y="413" Width="100" Height="30" />
    		   </AtmPin>
                
                <ContinueButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Continue</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="150" Y="468" Width="70" Height="30" />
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
                    <Frame X="75" Y="468" Width="70" Height="30" />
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
                    <Frame X="75" Y="468" Width="70" Height="30" />
                </CancelButton> 
    	</mba:otherwise>  
    	</mba:choose> 
             
            </Column1>
        </Canvas>
    </SuccessPageForm_GenericView>
    
 
	
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

</iPhone_SelfEnrollmentOnlineCredit>
           