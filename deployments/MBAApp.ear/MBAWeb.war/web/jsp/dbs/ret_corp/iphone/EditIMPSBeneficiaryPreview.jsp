<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<EditIMPSBeneficiaryPreview>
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
        <Content>Modify Beneficiaries</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
     <mba:Help/>
	 
    <SuccessPageForm_GenericView border="5">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="35" Width="300" height="260"/>
        <Canvas>
            <Frame X="10" Y="35" Width="300" Height="260" 
            Style=""/>
            <Column1>
                
                <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
                    <Frame X="0" Y="0" Width="300" Height="250" />
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>
                
               
                
                <SuccessPage_AccountDisplay>
                    <Type>Display</Type>
                    <Content>Nick Name</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="0" Width="200" Height="60"/>
                </SuccessPage_AccountDisplay>

  
                <SuccessPage_AccountValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="NICK_NAME" object="cache"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="0" Width="200" Height="60"/>
                </SuccessPage_AccountValueDisplay>
                
                <seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="45" Width="320" Height="2" />
    			</seperator>  
	
	
                <SuccessPage_ChequeDisplay>
                    <Type>Display</Type>
                   <Content>MMID &amp; Mobile No. of Beneficiary</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="30" Width="200" Height="60"/>
                </SuccessPage_ChequeDisplay>
                
               
                
             <seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="75" Width="320" Height="2" />
    			</seperator>  

                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>MMID</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="60" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="MMID" object="cache"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="60" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                 
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Mobile No.</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="90" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
               <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="MOBILE_NO" object="cache"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="90" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="135" Width="320" Height="2" />
    			</seperator>
                
    		

	
	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>
    			 <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                   <Content>Account No. &amp; IFSC of Beneficiary</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="120" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
	
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="170" Width="320" Height="2" />
    			</seperator>
    			
    			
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
             	
    			
    			<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>IFSC</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="185" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="IFSC_CODE" object="cache"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="185" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
               
    			
          </Column1>
            </Canvas>
        </SuccessPageForm_GenericView>
        
        <NewATMPinRequestTxnPasswordBGImage>
        <Type>Image</Type>
        <ImgSrc>box_314x81.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_BillPayments_TxnPasswordGenericBGImage</Style>
    </NewATMPinRequestTxnPasswordBGImage>
   
	<mba:authorization/>
 

                
             	 <Cancel>
        			<Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>
                   <Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
					<ImgSrc>greyButtonRechargeMobile.png</ImgSrc>

                    <Target Action="Back"></Target>
                   
                </Cancel>      
                
                <BtnEditIMPSBenfConfirm>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Submit</Value>
                    <Style>FMB_10.2.1_ReportLostCard_CancelButton</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                   
                </BtnEditIMPSBenfConfirm>       
               
                


<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	
</EditIMPSBeneficiaryPreview>