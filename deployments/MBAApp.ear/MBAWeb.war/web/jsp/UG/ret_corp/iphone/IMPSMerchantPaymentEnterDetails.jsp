<%@ include file="CommonInclude.jsp" %>
<IMPSMerchantPaymentEnterDetails>
    
    <SuccessPage_NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </SuccessPage_NavigationHeader>
    
    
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
        <Content>IMPS Merchant Payment</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    
    <mba:favorite/>
    <mba:Help/>
    
    <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>
    
    
    <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="40" Width="300" height="300"/>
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
                
                <SuccessPage_AccountDisplay>
                    <Type>Display</Type>
                    <Content>From</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="-10" Width="200" Height="60"/>
                </SuccessPage_AccountDisplay>
                
              
                     <account>
                    <Type>Options</Type>
                    <Title></Title>
                    <Options>
				  	<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
					 <mba:if test="${not empty accounts.accountNumber}">
						<Option>
							<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Content>
							<Value><mba:out value="${accounts.accountNumber}"/>|<mba:out value="${accounts.accountBankCode}"/>|<mba:out value="${accounts.accountBranchCode}"/>|<mba:out value="${accounts.currencyCode}"/></Value>
						</Option>
					 </mba:if>
					</mba:forEach>   
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder></Placeholder>
                    <Frame X="150" Y="-30" Width="140" Height="35"/>
					</account>
              
                
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="40" Width="320" Height="2" />
    			</seperator>
                
                <SuccessPage_ReferenceDisplay>
                    <Type>Display</Type>
                    <Content>MMID</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="40" Width="200" Height="60"/>
                </SuccessPage_ReferenceDisplay>
                
                <MMID>
                    <Type>Number</Type>
                    <Title></Title>
                    <Rqd>True</Rqd>
                    <Size>7</Size>
                    <Value></Value>
                    <Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
                    <Placeholder></Placeholder>
                    <Frame X="150" Y="60" Width="140" Height="27"/>
                </MMID>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="95" Width="320" Height="2" />
    			</seperator>
				
                <SuccessPage_AccountDisplay>
                    <Type>Display</Type>
                    <Content>Mobile No.</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="85" Width="200" Height="60"/>
                </SuccessPage_AccountDisplay>
                
                <MobileNumber>
                    <Type>Number</Type>
                    <Title></Title>
                    <Rqd>True</Rqd>
                    <Size>10</Size>
                    <Value></Value>
                    <Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
                    <Placeholder></Placeholder>
                    <Frame X="150" Y="105" Width="140" Height="27"/>
                </MobileNumber>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="135" Width="320" Height="2" />
    			</seperator>
				
                <SuccessPage_ReferenceDisplay>
                    <Type>Display</Type>
                    <Content>Amount</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="140" Width="200" Height="60"/>
                </SuccessPage_ReferenceDisplay>
                
                
				<SuccessPage_ReferenceDisplay>
                    <Type>Display</Type>
                    <Content>INR</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="85" Y="140" Width="200" Height="60"/>
                </SuccessPage_ReferenceDisplay>
				
				
               <ENTRY_AMT>
                     <Type>Number</Type>
					<Title></Title>
					<Rqd>True</Rqd>
					<Size>12</Size>
					<Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
					<Placeholder></Placeholder>
                    <Frame X="150" Y="155" Width="140" Height="27"/>

                </ENTRY_AMT>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="195" Width="320" Height="2" />
    			</seperator>
                              
             
    			<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Reference</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="190" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
     			
     		   <REFERENCE>
                    <Type>Text</Type>
					<Title></Title>
					<Rqd>True</Rqd>
					<Size>15</Size>
					<Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
					<Placeholder></Placeholder>                  
                    <Frame X="150" Y="210" Width="140" Height="27"/>
                </REFERENCE>
                
                </Column1>
        </Canvas>
    </SuccessPageForm_GenericView> 
    			
    		
    		
                <NewATMPinRequestCancelButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Cancel</Value>
        <Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
        <ImgSrc>greyButtonRechargeMobile.png</ImgSrc>
        <Target Action="Back">iPhone_PaymentMenu</Target>
    </NewATMPinRequestCancelButton>
    
    <BtnIMPSMerchantPmt>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Submit</Value>
        <Style>FMB_10.2.1_ReportLostCard_CancelButton</Style>
        <ImgSrc>go_normal.png</ImgSrc>
        <Target Action="Submit"></Target>
    </BtnIMPSMerchantPmt>
        
           	
	
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</IMPSMerchantPaymentEnterDetails>