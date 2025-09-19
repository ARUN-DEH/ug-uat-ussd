<%@ include file="CommonInclude.jsp" %>

<OperativeAccountOpening_Confirm>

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
        <Content>Open Operative Account</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <mba:Help/>   
     
	  <TransactionConfirmationSegment>
        <Type>SegmentControl</Type>                                                                                       
        <SegmentFrame X="10" Y="35" Width="300" Height="0" />    
        <TargetFrame X="0" Y="35" Width="320" Height="220" />       
        <Style>Hidden_Segment</Style>
        <Segments>
            <Segment>
            <Title></Title>                                                                               
                <Selected>1</Selected>
				
    <Link_Credit_Card_GenericView border="0">
        <Type>Table</Type>
		        <Style></Style>
		        <Mode View="GenericView" X="" Y="35" Width="300" Height="330"/>
		        <Canvas>
            <Frame X="10" Y="35" Width="300" Height="330" Style=""/>
            <Column1>

                <Card_No_Display>
                    <Type>Display</Type>
                    <Content>Date</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="15" Width="200" Height="60"/>
                </Card_No_Display>
                
                <PROCESS_DATE_P>
                    <Type>Display</Type>
                    <Content><mba:out name="PROCESS_DATE" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="15" Width="150" Height="60"/>
                </PROCESS_DATE_P>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="60" Width="320" Height="2" />
                </seperator>
                
                <Mail_Address_Display>
                    <Type>Display</Type>
                    <Content>Minimum Opening Amount</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="50" Width="150" Height="60"/>
                </Mail_Address_Display>
                
                <USERENTEREDAMOUNT_P>
                    <Type>Display</Type>
                    <Content><mba:out name="USERENTEREDAMOUNT" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="50" Width="150" Height="60"/>
                </USERENTEREDAMOUNT_P>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="95" Width="320" Height="2" />
                </seperator>
                
                <AccountOpeningDate_Display>
                    <Type>Display</Type>
                    <Content>Currency</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="85" Width="200" Height="60"/>
                </AccountOpeningDate_Display>
                
                <USERCHOSENCURRENCY_P>
                    <Type>Display</Type>
                    <Content><mba:out name="USERCHOSENCURRENCYDESC" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="85" Width="150" Height="60"/>
                </USERCHOSENCURRENCY_P>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="130" Width="320" Height="2" />
                </seperator>
                
                
                <IdentificationNumber_Display>
                    <Type>Display</Type>
                    <Content>Account Number</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="120" Width="200" Height="60"/>
                </IdentificationNumber_Display>
                
                <USERCHOSENACCID_P>
                    <Type>Display</Type>
                    <Content><mba:out name="USERCHOSENACCID" object="cache" entity="ACCOUNTID"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="120" Width="150" Height="60"/>
                </USERCHOSENACCID_P>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="165" Width="320" Height="2" />
                </seperator>
                
                
                <Branch_Display>
                    <Type>Display</Type>
                    <Content>Operative Branch</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="155" Width="200" Height="60"/>
                </Branch_Display>
                
                <OPERATIVEBRANCH_P>
                    <Type>Display</Type>
                    <Content><mba:out name="OPERATIVEBRANCHDESC" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="155" Width="150" Height="60"/>
                </OPERATIVEBRANCH_P>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="200" Width="320" Height="2" />
                </seperator>
                
                <Renew_Display>
                    <Type>Display</Type>
                    <Content>Personal Details</Content>
                    <Style>FB_LocSrchGenViewTabBoldDisplay</Style>
                    <Frame X="15" Y="185" Width="200" Height="60"/>
                </Renew_Display>
                
                <TransferProceed_Display>
                    <Type>Display</Type>
                    <Content>Name</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="210" Width="200" Height="60"/>
                </TransferProceed_Display>
                
                <USERNAME_P>
                    <Type>Display</Type>
                    <Content><mba:out name="USERNAME" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="210" Width="150" Height="60"/>
                </USERNAME_P>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="260" Width="320" Height="2" />
                </seperator>
                <Address_Display>
                    <Type>Display</Type>
                    <Content>Address</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="250" Width="200" Height="60"/>
                </Address_Display>
                
                <ADDRESS_P>
                    <Type>Display</Type>
                    <Content><mba:out name="ADDRESS" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="250" Width="150" Height="60"/>
                </ADDRESS_P>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="295" Width="320" Height="2" />
                </seperator>   
                <City_Display>
                    <Type>Display</Type>
                    <Content>City</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="280" Width="200" Height="60"/>
                </City_Display>
                
                <CITY_P>
                    <Type>Display</Type>
                    <Content><mba:out name="CITY" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="280" Width="150" Height="60"/>
                </CITY_P>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="325" Width="320" Height="2" />
                </seperator>
                
                
                <Postal_Display>
                    <Type>Display</Type>
                    <Content>Postal Code</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="315" Width="200" Height="60"/>
                </Postal_Display>
                
                <PINCODE_P>
                    <Type>Display</Type>
                    <Content><mba:out name="PINCODE" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="315" Width="150" Height="60"/>
                </PINCODE_P>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="360" Width="320" Height="2" />
                </seperator>                
                 
                
                <Country_Display>
                    <Type>Display</Type>
                    <Content>Country</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="350" Width="200" Height="60"/>
                </Country_Display>
                
                <COUNTRY_P>
                    <Type>Display</Type>
                    <Content><mba:out name="COUNTRYNAME" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="350" Width="150" Height="60"/>
                </COUNTRY_P>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="395" Width="320" Height="2" />
                </seperator>   
              
			  		   </Column1>
        </Canvas>
    </Link_Credit_Card_GenericView>
	
	</Segment>
	            </Segments>
	            </TransactionConfirmationSegment>
				
                  <mba:authorization/>
                
				
		

                <c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['OAO_ONLINE']}" />
				<c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['OAO_OFFLINE']}" />
	
				
				<CancelButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>
                    <Frame X="20" Y="0" Width="60" Height="30" Style=""/>
	<Style>Transaction_Confirmation_Button_Cancel</Style>
                    <ImgSrc>logout_plain.png</ImgSrc>
                    <Target Action="Back">iPhone_ServiceRqs</Target>
                    <Frame X="70" Y="530" Width="60" Height="30"/>
                </CancelButton>
                
                <c:if test="${offline=='Y'}">				
                <SubmitOFFline>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Submit to RM</Value>
                    <Frame X="90" Y="0" Width="90" Height="30" Style=""/>
	 <Style>Transaction_Confirmation_Button_Submit</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="150" Y="530" Width="60" Height="30"/>
                </SubmitOFFline>
                </c:if>
				
				 <c:if test="${online=='Y'}">				
                <SubmitOnline>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Submit Online</Value>
                    <Frame X="90" Y="0" Width="90" Height="30" Style=""/>
	 <Style>Transaction_Confirmation_Button_Submit</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="150" Y="530" Width="60" Height="30"/>
                </SubmitOnline>
                </c:if>
 	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
</OperativeAccountOpening_Confirm>