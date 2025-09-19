<%@ include file="CommonInclude.jsp" %>
<ViewIMPSBeneficiaryDetails>
    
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
        <Content>View IMPS Beneficiary</Content>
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
    
    			<BeneficiaryDetailsdisplay>
                    <Type>Display</Type>
                    <Content>Beneficiary Details</Content>
                    <Style>FMB_10.2.1_TransferDisplayLarge</Style>
                </BeneficiaryDetailsdisplay>  
                      
                <SuccessPageForm_GenericView border="0">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="5" Y="5" Width="300" height="400"/>
                    <Canvas>
                        <Frame X="10" Y="40" Width="300" Height="250" 
                        Style=""/>
                        <Column1>
                            
                            <GenericViewBackgroundImage>
                                <Type>Image</Type>
                                <ImgSrc>bg1.png</ImgSrc>
                                <AltText>Secure Lock</AltText>
                                <Frame X="0" Y="0" Width="300" Height="240" />
                                <Style>LockImageStyle</Style>
                            </GenericViewBackgroundImage>
                            
<mba:set var="selectedBenfIndex" value="${ValueObject10}"></mba:set>
<mba:forEach items="${ValueObject3}" var="impsBeneficiary" varStatus="position">
<mba:set var="currentIndex" value="${position.index}"></mba:set>
<mba:choose>
<mba:when test="${selectedBenfIndex eq currentIndex}">


                             <SuccessPage_ReasonDisplay>
                    				<Type>Display</Type>
                   					 <Content>Nick Name</Content>
                    				<Style>10.2.1_TransactionList_HeaderLabel</Style>
                    				<Frame X="15" Y="0" Width="200" Height="60"/>
               				 </SuccessPage_ReasonDisplay>
                
               				 <SuccessPage_ReasonValueDisplay>
                   					 	<Type>Display</Type>
                    					<Content><mba:out value="${impsBeneficiary.benNickName}" /></Content>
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
                   <Content><mba:out value="${impsBeneficiary.bnfMmid}" /></Content>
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
                   <Content><mba:out value="${impsBeneficiary.bnfMobileNo}" /></Content>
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
                    <Content><mba:out value="${impsBeneficiary.bnfAcid}" entity="ACCOUNTID"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="155" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
    			
    			<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>IFSC</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="180" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${impsBeneficiary.ifscCode}" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="180" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                 <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="170" Width="320" Height="2" />
    			</seperator>
                
                	

                <NICK_NAME>
		<Type>HiddenDisplay</Type>
		<Content><mba:out value="${impsBeneficiary.benNickName}"/></Content>
	</NICK_NAME>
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
                       
                    <BtnDeleteIMPSBenf>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Delete</Value>
                   	<Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
					<ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    </BtnDeleteIMPSBenf>
                
                
                    <BtnEditIMPSBenf>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Edit</Value>
                    <Style>FMB_10.2.1_ReportLostCard_CancelButton</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    </BtnEditIMPSBenf>
                         
                <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>  
    			<mba:mbparam/>               
             
</ViewIMPSBeneficiaryDetails>