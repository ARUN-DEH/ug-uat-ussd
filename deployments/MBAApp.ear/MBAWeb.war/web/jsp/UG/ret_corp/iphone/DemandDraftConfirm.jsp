<%@ include file="CommonInclude.jsp" %>
<DemandDraftConfirm>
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
        <Content>Request Demand Draft</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    
       
     <mba:Help/> 
    
     <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton> 
	
    <TransactionConfirmationSegment>
        <Type>SegmentControl</Type>                                                                                       
        <SegmentFrame X="10" Y="35" Width="300" Height="0" />    
        <TargetFrame X="0" Y="35" Width="320" Height="220" />       
        <Style>Hidden_Segment</Style>
        <Segments>
            <Segment>
            <Title></Title>                                                                               
                <Selected>1</Selected>
    
    <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
		        <Style></Style>
		        <Mode View="GenericView" X="" Y="35" Width="300" Height="330"/>
		        <Canvas>
            <Frame X="10" Y="35" Width="300" Height="330" Style=""/>
            <Column1>
                
                <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
                    <Frame X="0" Y="0" Width="300" Height="170" />
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>
                         

                <SuccessPage_AccountDisplay>
                    <Type>Display</Type>
                    <Content>Account No.</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="0" Width="200" Height="60"/>
                </SuccessPage_AccountDisplay>

  				<c:set var="acc"  value="${requestScope['UI_CACHE_MANAGER'].cache['ACCOUNT_NO']}" />

                <ACCNO>
                    <Type>Display</Type>
                    <Content><mba:out value="${acc}" entity="ACCOUNTID"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="0" Width="200" Height="60"/>
                </ACCNO>
                
                <seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="45" Width="320" Height="2" />
    			</seperator>  

                <SuccessPage_ChequeDisplay>
                    <Type>Display</Type>
                    <Content>Beneficiary Name</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="30" Width="200" Height="60"/>
                </SuccessPage_ChequeDisplay>
                
                <BNAME>
                    <Type>Display</Type>
                    <Content><mba:out name="BENIF_NAME" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="30" Width="200" Height="60"/>
                </BNAME>
                
                <seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="75" Width="320" Height="2" />
    			</seperator>  

                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Payable at</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="60" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <CITY>
                    <Type>Display</Type>
                    <Content><mba:out name="CITY" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="60" Width="200" Height="60"/>
                </CITY>
                
                <seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="105" Width="320" Height="2" />
    			</seperator>
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Amount</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="90" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <AMOUNT>
                    <Type>Display</Type>
                    <Content><mba:out name="AMOUNT" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="90" Width="200" Height="60"/>
                </AMOUNT>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="135" Width="320" Height="2" />
    			</seperator>
                
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Branch</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="120" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <BRANCH>
                    <Type>Display</Type>
                    <Content><mba:out name="BRANCH" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="120" Width="200" Height="60"/>
                </BRANCH>
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="170" Width="320" Height="2" />
    			</seperator>
                
                
          </Column1>
            </Canvas>
        </SuccessPageForm_GenericView>
		
       </Segment>
	            </Segments>
	            </TransactionConfirmationSegment>
    			<mba:authorization/>
  
     <c:set var="flag"  value="0" />
               
            <c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['ODR_ONLINE']}" />
		<c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['ODR_OFFLINE']}" />
	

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
        <Value>Submit online</Value>                      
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
                	<c:if test="${online=='Y'}">	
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
	
<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	

</DemandDraftConfirm>
