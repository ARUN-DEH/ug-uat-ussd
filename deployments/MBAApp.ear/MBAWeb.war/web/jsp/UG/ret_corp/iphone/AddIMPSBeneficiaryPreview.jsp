<%@ include file="CommonInclude.jsp" %>
<AddIMPSBeneficiaryPreview>
    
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
        <Content>Add IMPS Beneficiary</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    
    
    <DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
    </DashBoard_HelpButton >
    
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
	
    			<BeneficiaryDetailsdisplay>
                    <Type>Display</Type>
                    <Content>Beneficiary Details</Content>
                    <Style>FMB_10.2.1_TransferDisplayLarge</Style>
                </BeneficiaryDetailsdisplay>  
                      
                <SuccessPageForm_GenericView border="0">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="5" Y="5" Width="300" height="300"/>
                    <Canvas>
                        <Frame X="10" Y="40" Width="300" Height="260" 
                        Style=""/>
                        <Column1>
                            
                            <GenericViewBackgroundImage>
                                <Type>Image</Type>
                                <ImgSrc>bg1.png</ImgSrc>
                                <AltText>Secure Lock</AltText>
                                <Frame X="0" Y="0" Width="300" Height="250" />
                                <Style>LockImageStyle</Style>
                            </GenericViewBackgroundImage>
                            
                            
                             <SuccessPage_ReasonDisplay>
                    				<Type>Display</Type>
                   					 <Content>Nick Name</Content>
                    				<Style>10.2.1_TransactionList_HeaderLabel</Style>
                    				<Frame X="15" Y="0" Width="200" Height="60"/>
               				 </SuccessPage_ReasonDisplay>
                
               				 <SuccessPage_ReasonValueDisplay>
                   					 	<Type>Display</Type>
                    					<Content>${NICK_NAME}</Content>
                    					<Style>10.2.1_TransactionList_HeaderLabel</Style>
                   						 <Frame X="170" Y="0" Width="200" Height="60"/>
               				 </SuccessPage_ReasonValueDisplay>

                            
                 <seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="45" Width="320" Height="2" />
    			</seperator>  
                                                       
                      <mba:choose>
                          <mba:when test="${not empty MMID}">
                            <SuccessPage_ReasonDisplay>
                                <Type>Display</Type>
                                <Content>MMID &amp; Mobile No. of Beneficiary</Content>
                                <Style>10.2.1_TransactionList_HeaderLabel</Style>
                                <Frame X="15" Y="50" Width="300" Height="30"/>
                            </SuccessPage_ReasonDisplay>
                            
                            
                 <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>MMID</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="65" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content>${MMID}</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="65" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                            
                            
                            
                <seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="80" Width="320" Height="2" />
    			</seperator>  
                            
                             <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Mobile No.</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="90" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content>${MOBILE_NO}</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="90" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                </mba:when>
                </mba:choose>
                
                <mba:choose>
                 <mba:when test="${not empty CREDIT_ACCOUNT}">
                 <mba:choose>
                   <mba:when test="${not empty MMID}">
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="135" Width="320" Height="2" />
    			</seperator>
 
	
    			<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Account No. &amp; IFSC of Beneficiary</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="120" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                            
                     <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Account No.</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="155" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="CREDIT_ACCOUNT" object="cache" entity="ACCOUNTID"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="155" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="170" Width="320" Height="2" />
    			</seperator>
    			
    			<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>IFSC</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="180" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content>${IFSC_CODE}</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="180" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                </mba:when>
                <mba:otherwise>

                 	
    			<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Account No. &amp; IFSC of Beneficiary</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="50" Width="300" Height="30"/>
                </SuccessPage_ReasonDisplay>
                            
                     <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Account No.</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                     <Frame X="15" Y="65" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="CREDIT_ACCOUNT" object="cache" entity="ACCOUNTID"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                     <Frame X="170" Y="65" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="80" Width="320" Height="2" />
    			</seperator>
    			
    			<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>IFSC</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                     <Frame X="15" Y="90" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content>${IFSC_CODE}</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                      <Frame X="170" Y="90" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                </mba:otherwise>
               </mba:choose>
                </mba:when>
                </mba:choose>
                </Column1>
                </Canvas>
                </SuccessPageForm_GenericView>
    
	 </Segment>
         </Segments>
        </TransactionConfirmationSegment>
                
                
                <mba:authorization/>
				

                
                 <CancelRq>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>
                    <Frame X="20" Y="0" Width="60" Height="30" Style=""/>
					<Style>Transaction_Confirmation_Button_Cancel</Style>
					<ImgSrc>greyButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Back">iPhone_TransactionMenu</Target>
                    </CancelRq>
                
                
                    <BtnAddIMPSConfirm>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Submit</Value>
                    <Frame X="90" Y="0" Width="60" Height="30" Style=""/>
	    <Style>Transaction_Confirmation_Button_Submit</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    </BtnAddIMPSConfirm>
                            
                 
                     
                <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>  
    			<mba:mbparam/>               
             
</AddIMPSBeneficiaryPreview>