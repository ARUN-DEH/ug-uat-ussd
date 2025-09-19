<%@ include file="CommonInclude.jsp" %>
<ApplyCreditCardConfirm>
    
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
    <mba:mbparam/>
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
        <Content>Apply New Credit Card</Content>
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
                    <Content>Name</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="15" Width="150" Height="60"/>
                </Card_No_Display>
                
                <Card_No_ValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="NAME" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel_CCLink</Style>
                    <Frame X="150" Y="15" Width="150" Height="60"/>
                </Card_No_ValueDisplay>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="60" Width="320" Height="2" />
                </seperator>
                
                <Mail_Address_Display>
                    <Type>Display</Type>
                    <Content>Mailing Address</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="50" Width="150" Height="90"/>
                </Mail_Address_Display>
                
                <Mail_Address_ValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="MADDR" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel_CCLink</Style>
                    <Frame X="150" Y="50" Width="150" Height="90"/>
                </Mail_Address_ValueDisplay>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="125" Width="320" Height="2" />
                </seperator>
                
                <DOB_Display>
                    <Type>Display</Type>
                    <Content>Date of Birth</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="115" Width="150" Height="60"/>
                </DOB_Display>
                
                <DOB_ValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="DOB" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel_CCLink</Style>
                    <Frame X="150" Y="115" Width="150" Height="60"/>
                </DOB_ValueDisplay>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="160" Width="320" Height="2" />
                </seperator>
                
                
                <AccountOpeningDate_Display>
                    <Type>Display</Type>
                    <Content>Income per Month</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="150" Width="150" Height="60"/>
                </AccountOpeningDate_Display>
                
                <AccountOpeningDate_ValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="INCOME_DESC" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel_CCLink</Style>
                    <Frame X="150" Y="150" Width="150" Height="60"/>
                </AccountOpeningDate_ValueDisplay>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="195" Width="320" Height="2" />
                </seperator>
                
                
                <IdentificationNumber_Display>
                    <Type>Display</Type>
                    <Content>Occupation</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="185" Width="150" Height="60"/>
                </IdentificationNumber_Display>
                
                <IdentificationNumber_ValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="OCCUPATION_DESC" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel_CCLink</Style>
                    <Frame X="150" Y="185" Width="150" Height="60"/>
                </IdentificationNumber_ValueDisplay>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="230" Width="320" Height="2" />
                </seperator>
                
                
                <Branch_Display>
                    <Type>Display</Type>
                    <Content>Type Of Card</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="220" Width="150" Height="60"/>
                </Branch_Display>
                
                <Branch_ValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="CARDTYPE_DESC" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel_CCLink</Style>
                    <Frame X="150" Y="220" Width="150" Height="60"/>
                </Branch_ValueDisplay>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="265" Width="320" Height="2" />
                </seperator>
                           
                
                
            </Column1>
        </Canvas>
    </Link_Credit_Card_GenericView>
	
	  		</Segment>
	   </Segments>
	 </TransactionConfirmationSegment>

    <c:set var="Authorization"  value="${requestScope['UI_CACHE_MANAGER'].cache['TXN_AUTH_RQD']}" />
   <c:if test="${Authorization=='Y'}">
    
     </c:if>
<mba:authorization/>
 			
     <c:set var="flag"  value="0" />
               
            <c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['APCC_ONLINE']}" />
		<c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['APCC_OFFLINE']}" />
	
     <c:if test="${online=='Y'}">
     	 <c:if test="${offline=='Y'}">
	 <c:set var="flag"  value="1" />
    <CancelButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Cancel</Value>                      
       <Frame X="20" Y="0" Width="60" Height="30" Style=""/>
<Style>Transaction_Confirmation_Button_Cancel</Style>
        <ImgSrc>greyButtonRechargeMobile.png</ImgSrc>
        <Target Action="Submit">iPhone_ServiceRqs</Target>
    </CancelButton> 
    </c:if>  
    </c:if>
    
	<c:if test="${online=='Y'}">
	 <c:if test="${offline=='Y'}">
	 <c:set var="flag"  value="1" />
    <SubmitOnline>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Submit Online</Value>                      
        <Frame X="90" Y="0" Width="90" Height="30" Style=""/>
<Style>Transaction_Confirmation_Button_Submit</Style>
        <ImgSrc>go_normal.png</ImgSrc>
        <Target Action="Submit"></Target>
        
    </SubmitOnline> 
   	
    <SubmitOFFline>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Submit to RM</Value>                      
       <Frame X="90" Y="0" Width="90" Height="30" Style=""/>
<Style>Transaction_Confirmation_Button_Submit</Style>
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
                    <Frame X="20" Y="0" Width="60" Height="30" Style=""/>
<Style>Transaction_Confirmation_Button_Cancel</Style>
            <ImgSrc>greyButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Submit">iPhone_ServiceRqs</Target>
            
                </CancelButton>
    	</c:if>
			<c:if test="${offline=='Y'}">
     	<c:if test="${flag=='0'}">
                <SubmitOFFline>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Submit to RM</Value>
             <Frame X="90" Y="0" Width="90" Height="30" Style=""/>
<Style>Transaction_Confirmation_Button_Submit</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit"></Target>
             
                </SubmitOFFline>
      	</c:if>  
			</c:if>
                	<c:if test="${online=='Yes'}">	
         <c:if test="${flag=='0'}">
                <SubmitOnline>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Submit online</Value>
                 <Frame X="90" Y="0" Width="90" Height="30" Style=""/>
<Style>Transaction_Confirmation_Button_Submit</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                 
                </SubmitOnline>
            	</c:if>
    	</c:if>
    

<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>


</ApplyCreditCardConfirm>