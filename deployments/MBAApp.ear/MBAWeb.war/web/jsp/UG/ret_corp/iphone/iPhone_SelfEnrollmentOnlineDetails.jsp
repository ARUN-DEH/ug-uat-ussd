<%@ include file="CommonInclude.jsp" %>
<c:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
<iPhone_SelfEnrollmentOnlineDetails>

    <NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </NavigationHeader> 

      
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
     <Target Action="New">NonLoggedInnContextHelp_Android_Iphone&amp;helpPage=iPhone_SelfEnrollmentOnlineDetails&amp;__AUTHENTICATE__=true&amp;USER_TYPE=1&amp;AUTHENTICATION_REQUEST=True</Target>
    </HelpButton>
           
     <!--<DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
    </DashBoard_HelpButton>
    
     <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton> -->
        

                <SearchTransactionsFormGenericView border="1">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="10" Y="50" Width="300" Height="520"/>
            <Rec1>
            <Frame X="10" Y="35" Width="300" Height="520" Style=""/>
            <Column1>
            
            <FirstHeaderImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText></AltText>
                    <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
                    <Frame X="0" Y="10" Width="300" Height="520" />
                </FirstHeaderImage>
                             
                                        
                            
                
                   <TitleDisplay>
                    <Type>Display</Type>
                    <Content>Title</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="10" Y="30" Width="100" Height="30" />
                </TitleDisplay>
                
                <Title>               
					<Type>Options</Type>
					<Rqd>True</Rqd>
				    <PlaceHolder></PlaceHolder>
				    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Frame X="102" Y="0" Width="100" Height="30" />
					<Options>
						<Option>
						<Content>Select</Content>
						<Value>-1</Value>
						<Selected>1</Selected>
						</Option>
					<mba:out name="SALUTATIONS_LIST" object="cache"/>												
						
					</Options>
                </Title>
                

                 <FirstNameDisplay>
                    <Type>Display</Type>
                    <Content>First Name</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="10" Y="70" Width="100" Height="30" />
                </FirstNameDisplay>
                
                <FirstName>
                    <Type>Text</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Value></Value>
                    <Size>32</Size>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="102" Y="70" Width="150" Height="30" />
                </FirstName> 
                
                
                
                <MiddleNameDisplay>
                    <Type>Display</Type>
                    <Content>Middle Name</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="10" Y="110" Width="100" Height="30" />
                </MiddleNameDisplay>
                
                <MiddleName>
                    <Type>Text</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Value></Value>
                    <Size>32</Size>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="102" Y="110" Width="150" Height="30" />
                </MiddleName> 
                
                
                <LastNameDisplay>
                    <Type>Display</Type>
                    <Content>Last Name</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="10" Y="150" Width="100" Height="30" />
                </LastNameDisplay>
                
                <LastName>
                    <Type>Text</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Value></Value>
                    <Size>32</Size>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="102" Y="150" Width="150" Height="30" />
                </LastName>
                
                
                
                  <CustomerIdDisplay>
                    <Type>Display</Type>
                    <Content>Customer ID</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="10" Y="190" Width="100" Height="30" />
                </CustomerIdDisplay>
                
                <CustomerId>
                    <Type>Text</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Value></Value>
                    <Size>32</Size>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="102" Y="190" Width="150" Height="30" />
                </CustomerId>
                
                
                 <AccountNoDisplay>
                    <Type>Display</Type>
                    <Content>Account No.</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="10" Y="230" Width="100" Height="30" />
                </AccountNoDisplay>
                
                <AccountNumber>
                    <Type>Number</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Value></Value>
                    <Size>32</Size>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="102" Y="230" Width="150" Height="30" />
                </AccountNumber>
                
                
                
                
                   <GenderDisplay>
                    <Type>Display</Type>
                    <Content>Gender</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="10" Y="270" Width="100" Height="30" />
                </GenderDisplay>
                
                <Gender>               
					<Type>Options</Type>
					<Rqd>True</Rqd>
				    <PlaceHolder></PlaceHolder>
				    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
				    <Frame X="102" Y="240" Width="100" Height="30" />				    
					<Options>
						<Option>
						<Content>Select</Content>
						<Value>-1</Value>
						<Selected>1</Selected>
						</Option>
						<mba:out name="GENDER_LIST" object="cache"/>

					</Options>
                </Gender>
                
                <DateDisplay>
                    <Type>Display</Type>
                    <Content>DOB</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="10" Y="310" Width="100" Height="30" />

                </DateDisplay>
                
                <DOB>
                    <Type>Date</Type>
                    <Title></Title>  
                    <Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
                    <Placeholder></Placeholder>
                    <Frame X="102" Y="310" Width="100" Height="27" />
                </DOB> 
                
                
                
                 <MobileNoDisplay>
                    <Type>Display</Type>
                    <Content>Mobile No.</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="10" Y="350" Width="100" Height="30" />
                </MobileNoDisplay>
                
                <MobileNumber>
                    <Type>Number</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Value></Value>
                    <Size>15</Size>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="102" Y="350" Width="150" Height="30" />
                </MobileNumber>
                
                
                
                
                 <EmailIdDisplay>
                    <Type>Display</Type>
                    <Content>Email ID</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="10" Y="390" Width="100" Height="30" />
                </EmailIdDisplay>
                
                <EmailId>
                    <Type>Text</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Value></Value>
                    <Size>32</Size>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="102" Y="390" Width="150" Height="30" />
                </EmailId>
                               
                <SelfEnroll_OnlineSubmit>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Continue</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="150" Y="435" Width="70" Height="30" />
                </SelfEnroll_OnlineSubmit>

		<mba:choose>
		<mba:when test="${buildtype eq 'Pwd'}">
                <CancelButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="New">iPhone_LoginTabRqUserPwd.xml</Target>
                    <Frame X="75" Y="435" Width="70" Height="30" />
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
                    <Frame X="75" Y="435" Width="70" Height="30" />
                </CancelButton> 
    	</mba:otherwise>  
    	</mba:choose>                  
            </Column1>                        
        </Rec1>
          
    </SearchTransactionsFormGenericView>
	
	
                                              
 
    	
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	
</iPhone_SelfEnrollmentOnlineDetails>
