<%@ include file="CommonInclude.jsp" %>

<DeleteIMPSBeneficiaryPreview>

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
        <Content>Delete IMPS Beneficiary</Content>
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
        <Mode View="GenericView" X="5" Y="40" Width="300" height="70"/>
        <Canvas>
            <Frame X="10" Y="40" Width="300" Height="70"
            Style=""/>
            <Column1> 
            
            <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
                    <Frame X="0" Y="0" Width="300" Height="60" />
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>
                
                 <SuccessPage_AccountDisplay>
                    <Type>Display</Type>
                    <Content>Remarks</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="0" Width="200" Height="60"/>
                </SuccessPage_AccountDisplay>

  
                <Remarks>
                    <Type>Text</Type>
					<Value><mba:out value="${impsBeneficiary.benNickName}"/></Value>
                    <Style>FMB_10.2.1_ReportLostCardTxnPwdField</Style>
                     <Frame X="150" Y="15" Width="128" Height="27"/>
                </Remarks>
                
                </Column1>
        </Canvas>
    </SuccessPageForm_GenericView>
     
         </Segment>
         </Segments>
        </TransactionConfirmationSegment>
   
	<mba:authorization/>
 
                
             	 <Cancel>
        			<Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>
                   <Frame X="20" Y="0" Width="60" Height="30" Style=""/>
            <Style>Transaction_Confirmation_Button_Cancel</Style>
					<ImgSrc>greyButtonRechargeMobile.png</ImgSrc>

                    <Target Action="Back"></Target>
                   
                </Cancel>      
                
                <BtnDelImpsBenfConfirm>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Submit</Value>
                    <Frame X="90" Y="0" Width="60" Height="30" Style=""/>
	    <Style>Transaction_Confirmation_Button_Submit</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit"></Target>         
                </BtnDelImpsBenfConfirm>  
		
          
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>  
    <mba:mbparam/>             

</DeleteIMPSBeneficiaryPreview>