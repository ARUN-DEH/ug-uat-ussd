<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<ModifyBillerPreviewConfirmation>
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
        <Content>Modify Biller</Content>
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
                    <Frame X="0" Y="0" Width="300" Height="260" />
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>
                
                <mba:set value="${ValueObject8}" var="billers" ></mba:set>
                
                <SuccessPage_AccountDisplay>
                    <Type>Display</Type>
                    <Content>Biller Name</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="0" Width="200" Height="60"/>
                </SuccessPage_AccountDisplay>

  
                <SuccessPage_AccountValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${billers.billerName}"/></Content>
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
                    <Content>Biller Type</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="30" Width="200" Height="60"/>
                </SuccessPage_ChequeDisplay>
                
                <SuccessPage_ChequeValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${billers.billerDesc}"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="30" Width="200" Height="60"/>
                </SuccessPage_ChequeValueDisplay>
                
             <seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="75" Width="320" Height="2" />
    			</seperator>  

                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Nick Name</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="60" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="NickName" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="60" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                   <seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="105" Width="320" Height="2" />
    			</seperator>
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Subscription Date</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="90" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
               <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${billers.subscriptionDate}"/></Content>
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
                
   	<mba:set var="status" value="SN"></mba:set>
	<mba:choose>
	<mba:when test="${billers.regBillerType eq status}">
    			 <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Auto Pay Required</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="120" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${billers.autoPayRequired}"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                     <Frame X="170" Y="120" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                </mba:when>
                </mba:choose>
                
                <mba:set var="billType" value="SB"></mba:set>
	<mba:set var="bilType" value="SP"></mba:set>
	<mba:choose>
	<mba:when test="${billers.regBillerType eq billType or billers.regBillerType eq bilType}">
	
				<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Auto Pay Required</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="120" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="AutoPayRequired" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="120" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                <mba:set var="autoPay" value="Y"></mba:set>
				<mba:set var="autoPayRq" value="${cm.cache['AUTO_PAY_REQUIRED']}"></mba:set>
				<mba:choose>
				<mba:when test="${autoPayRq eq autoPay}">
	
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="170" Width="320" Height="2" />
    			</seperator>
    			
    			
    			<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Auto Pay Mode</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="155" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="AutoPayMode" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="155" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                
                <mba:set var="autoPayMode" value="L"></mba:set>
				<mba:set var="autoPayM" value="${cm.cache['AUTO_PAY_MODE']}"></mba:set>
				<mba:choose>
				<mba:when test="${autoPayM eq autoPayMode}">
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="200" Width="320" Height="2" />
    			</seperator>
    			
    			
    			<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Limit Amount</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="185" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="LimitAmount" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="185" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="230" Width="320" Height="2" />
    			</seperator>
    			
                </mba:when>
                </mba:choose>
                
               
    			
    			<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Debit Account</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="220" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="DebitAccount" object="cache" entity="ACCOUNTID"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="220" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                </mba:when>
                </mba:choose>
                </mba:when>
                </mba:choose>
                
                
               <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="265" Width="320" Height="2" />
    			</seperator>
    			
    			
            
          </Column1>
            </Canvas>
        </SuccessPageForm_GenericView>
        
         </Segment>
         </Segments>
        </TransactionConfirmationSegment>
    
    <mba:authorization/>
                
             	 <ButtonCancel>
        			<Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>
                   <Frame X="20" Y="0" Width="60" Height="30" Style=""/>
            <Style>Transaction_Confirmation_Button_Cancel</Style>
					<ImgSrc>greyButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Back">iPhone_RegBillersList</Target>
                   
                </ButtonCancel>      
                
                <ModifyBillerSubmit>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Submit</Value>
                    <Frame X="90" Y="0" Width="60" Height="30" Style=""/>
	    <Style>Transaction_Confirmation_Button_Submit</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                   
                </ModifyBillerSubmit>       
               


<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	
</ModifyBillerPreviewConfirmation>