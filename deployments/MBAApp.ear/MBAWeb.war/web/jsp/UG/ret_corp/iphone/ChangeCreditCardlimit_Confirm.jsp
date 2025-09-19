<%@ include file="CommonInclude.jsp" %>
<ChangeCreditCardlimit_Confirm>
    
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
        <Content>Change Credit Card Limit</Content>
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

                <Card_No_Display>
                    <Type>Display</Type>
                    <Content>Card No.</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                   <Frame X="15" Y="15" Width="200" Height="60"/>
                </Card_No_Display>
                
                <CARDNODISPLAY>
                    <Type>Display</Type>
                    <Content><mba:out name="CARD_NO" object="cache" entity="CREDITCARDNO"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                     <Frame X="150" Y="15" Width="200" Height="60"/>
                </CARDNODISPLAY>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="60" Width="320" Height="2" />
                </seperator>
                
                
          <Limit_Display>
		    <Type>Display</Type>
		    <Content>New Limit</Content>
		    <Style>10.2.1_TransactionList_HeaderLabel</Style>
		     <Frame X="15" Y="50" Width="200" Height="60"/>
		</Limit_Display>

		<NEWLIMITDISPLAY>
		    <Type>Display</Type>
		    <Content><mba:out name="NEWLIMIT" object="cache" /></Content>
		    <Style>10.2.1_TransactionList_HeaderLabel</Style>
		   <Frame X="150" Y="50" Width="150" Height="60"/>
		</NEWLIMITDISPLAY>

		<seperator>
		    <Type>Image</Type>
		    <ImgSrc>seperator.png</ImgSrc>
		    <AltText></AltText>
		    <Style></Style>
		      <Frame X="0" Y="95" Width="320" Height="2" />
                </seperator>
                
                <Remarks_Display>
                    <Type>Display</Type>
                    <Content>Remarks</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                     <Frame X="15" Y="88" Width="200" Height="60"/>
                </Remarks_Display>
                
                <REMARK>
                    <Type>Display</Type>
                    <Content><mba:out name="REMARKS" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="89" Width="150" Height="60"/>
                </REMARK>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                     <Frame X="0" Y="142" Width="320" Height="2" />
                </seperator>
             
             
            </Column1>
        </Canvas>
    </SuccessPageForm_GenericView>
	 </Segment>
	            </Segments>
	            </TransactionConfirmationSegment>
				
   <c:set var="Authorization"  value="${requestScope['UI_CACHE_MANAGER'].cache['TXN_AUTH_RQD']}" />
   <c:if test="${Authorization=='Y'}">

     </c:if> 
    		<mba:authorization/>

			
      <c:set var="flag"  value="0" />
        <c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['CCL_ONLINE']}" />
     <c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['CCL_OFFLINE']}" /> 
    	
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
            <Target Action="Back">iPhone_ServiceRqs</Target>
            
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
		
    
                
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
</ChangeCreditCardlimit_Confirm>