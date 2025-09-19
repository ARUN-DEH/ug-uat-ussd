<%@ include file="CommonInclude.jsp" %>
<EditIMPSBeneficiary>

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
    
                  
   
    
   <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="40" Width="300" height="450"/>
        <Canvas>
            <Frame X="10" Y="40" Width="300" Height="310"
            Style=""/>
            <Column1>
                
                <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
                    <Frame X="0" Y="0" Width="300" Height="300" />
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>
                
    <mba:set var="selectedBenfIndex" value="${ValueObject10}"></mba:set>
<mba:forEach items="${ValueObject3}" var="impsBeneficiary" varStatus="position">
<mba:set var="currentIndex" value="${position.index}"></mba:set>
<mba:choose>
<mba:when test="${selectedBenfIndex eq currentIndex}">	         
     
     
                <SuccessPage_AccountDisplay>
                    <Type>Display</Type>
                    <Content>Nick Name</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="0" Width="200" Height="60"/>
                </SuccessPage_AccountDisplay>

  
                <NICK_NAME>
                    <Type>Text</Type>
					<Rqd>True</Rqd>
					<Value><mba:out value="${impsBeneficiary.benNickName}"/></Value>
                    <Style>FMB_10.2.1_ReportLostCardTxnPwdField</Style>
                     <Frame X="150" Y="15" Width="128" Height="27"/>
                </NICK_NAME>

				<seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="55" Width="320" Height="2" />
    			</seperator>  

                <SuccessPage_ChequeDisplay>
                    <Type>Display</Type>
                    <Content>MMID &amp; Mobile No. of Beneficiary</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="43" Width="200" Height="60"/>
                </SuccessPage_ChequeDisplay>
                
                
                <seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="90" Width="320" Height="2" />
    			</seperator>  

                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>MMID</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="75" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <MMID>
                    <Type>Number</Type>
                    <Size>7</Size>
		   <Value><mba:out value="${impsBeneficiary.bnfMmid}"/></Value>
                    <Style>FMB_10.2.1_ReportLostCardTxnPwdField</Style>
                    <Frame X="150" Y="100" Width="135" Height="27"/>
                </MMID>

    			
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Mobile No.</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                   <Frame X="15" Y="115" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <MOBILE_NO>
                     <Type>Number</Type>
                     <Size>10</Size>
					<Value><mba:out value="${impsBeneficiary.bnfMobileNo}"/></Value>
                    <Style>FMB_10.2.1_ReportLostCardTxnPwdField</Style>
                    <Frame X="150" Y="135" Width="135" Height="27"/>
                </MOBILE_NO>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="165" Width="320" Height="2" />
    			</seperator>
                
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Account No. &amp; IFSC of Beneficiary</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="155" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                
                
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="200" Width="320" Height="2" />
    			</seperator>
    			
    			<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Account No.</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                   <Frame X="15" Y="190" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <CREDIT_ACCOUNT>
                 <Type>Text</Type>
                 <Size>15</Size>
						<Value><mba:out value="${impsBeneficiary.bnfAcid}"/></Value>
                    <Style>FMB_10.2.1_ReportLostCardTxnPwdField</Style>
					<Frame X="150" Y="210" Width="128" Height="27"/>
				</CREDIT_ACCOUNT>
			    
    			
    			<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>IFSC</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="230" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <IFSC_CODE>
					<Type>Text</Type>
                    <Title></Title>
                    <Size>15</Size>
                    <Value><mba:out value="${impsBeneficiary.ifscCode}"/></Value>
                    <Style>FMB_10.2.1_ReportLostCardTxnPwdField</Style>
                    <Placeholder></Placeholder>
                    <Frame X="150" Y="250" Width="128" Height="27"/>
                </IFSC_CODE>
				
				  <Line>
		<Type>LineBreak</Type>
	</Line>
		<BENF_ID>
		<Type>HiddenDisplay</Type>
		<Content>${impsBeneficiary.bnfid}</Content>
	</BENF_ID>
	<DB_TS>
		<Type>HiddenDisplay</Type>
		<Content>${impsBeneficiary.dbTs}</Content>
	</DB_TS>
				
             </mba:when>
             </mba:choose>
             </mba:forEach>
        
</Column1>
        </Canvas>
    </SuccessPageForm_GenericView>
    
    <CancelRq>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>
                   	<Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
					<ImgSrc>greyButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Back">iPhone_TransactionMenu</Target>
                    </CancelRq>
                
                
                    <BtnEditIMPSBenfContinue>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Continue</Value>
                    <Style>FMB_10.2.1_ReportLostCard_CancelButton</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    </BtnEditIMPSBenfContinue>
                    
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>


</EditIMPSBeneficiary>