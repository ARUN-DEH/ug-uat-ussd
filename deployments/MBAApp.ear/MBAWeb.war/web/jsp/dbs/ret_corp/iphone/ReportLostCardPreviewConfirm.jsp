<%@ include file="CommonInclude.jsp" %>
<ReportLostCardPreviewConfirm>
    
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
        <Content>Report Lost Card</Content>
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
                    <Content>Card No.</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="15" Width="200" Height="60"/>
                </Card_No_Display>
                
                <V_CARDNO>
                    <Type>Display</Type>
                    <Content><mba:out value="${CREDIT_CARD_VO[CARDNO].accId}" entity="CREDITCARDNO" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="15" Width="200" Height="60"/>
                </V_CARDNO>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="60" Width="320" Height="2" />
                </seperator>
                
                                
                <Remarks_Display>
                    <Type>Display</Type>
                    <Content>Remarks</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="50" Width="200" Height="60"/>
                </Remarks_Display>
                
                <V_REMARK>
                    <Type>Display</Type>
                  	<Content><mba:out name="REMARKS" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="50" Width="200" Height="60"/>
                </V_REMARK>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="95" Width="320" Height="2" />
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
    
     
         
                 <mba:set var="flag"  value="0" />
               
           
     <mba:if test="${LCR_ONLINE=='Y'}">
     	  <mba:if test="${LCR_OFFLINE=='Y'}">
	 <mba:set var="flag"  value="1" />
    <CancelRq>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Cancel</Value>                      
        <Frame X="20" Y="0" Width="60" Height="30" Style=""/>
	<Style>Transaction_Confirmation_Button_Cancel</Style>
        <ImgSrc>greyButtonRechargeMobile.png</ImgSrc>
        <Target Action="Submit"></Target>
    </CancelRq> 
   </mba:if>
   </mba:if>
    
	 <mba:if test="${LCR_ONLINE=='Y'}">
	 <mba:if test="${LCR_OFFLINE=='Y'}">
	 <mba:set var="flag"  value="1" />
    <SubmitOnlineRq>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Submit online</Value>        
        <Frame X="90" Y="0" Width="90" Height="30" Style=""/>
	 <Style>Transaction_Confirmation_Button_Submit</Style>
        <ImgSrc>go_normal.png</ImgSrc>
        <Target Action="Submit"></Target>
        
    </SubmitOnlineRq> 
   	
    <SubmitOFFlineRq>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Submit to RM</Value>                      
        <Frame X="90" Y="0" Width="90" Height="30" Style=""/>
	 <Style>Transaction_Confirmation_Button_Submit</Style>
        <ImgSrc>go_normal.png</ImgSrc>
        <Target Action="Submit"></Target>
        
    </SubmitOFFlineRq> 
   </mba:if>
   </mba:if>
   
    <mba:if test="${flag=='0'}">
                <CancelRq>
        			<Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>
                    <Frame X="20" Y="0" Width="60" Height="30" Style=""/>
	<Style>Transaction_Confirmation_Button_Cancel</Style>
           			 <ImgSrc>greyButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Submit"></Target>
            
                </CancelRq>
    	</mba:if>
			 <mba:if test="${LCR_OFFLINE=='Y'}">
     	<mba:if test="${flag=='0'}">
                <SubmitOFFlineRq>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Submit to RM</Value>
           			<Frame X="90" Y="0" Width="90" Height="30" Style=""/>
	 <Style>Transaction_Confirmation_Button_Submit</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit"></Target>
             
                </SubmitOFFlineRq>
      </mba:if>
      </mba:if>
      
      <mba:if test="${LCR_ONLINE=='Y'}">
         <mba:if test="${flag=='0'}">
                <SubmitOnlineRq>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Submit online</Value>
                 <Frame X="90" Y="0" Width="90" Height="30" Style=""/>
				<Style>Transaction_Confirmation_Button_Submit</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                 
                </SubmitOnlineRq>
            	</mba:if>
            	</mba:if>

    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
    
</ReportLostCardPreviewConfirm>