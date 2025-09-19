<%@ include file="CommonInclude.jsp" %> 
<iPhone_CCDetails>
    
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
 <mba:mbparam/>   
    
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Credit Card Details</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
       	
   	       
    
    <DashBoard_SearchButton1>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>search.png</ImgSrc>
        <Target Action="New">iPhone_CCTxnHistRq</Target>
    </DashBoard_SearchButton1>
    
         <mba:Help/>
 
 <mba:set var="index" value="${CREDIT_ACCOUNT}"/>
 
 	<SuccessPageForm_GenericView border="0">
		<Type>Table</Type>
		<Style></Style>
		<Mode View="GenericView" X="0" Y="35" Width="330" height="350" />
		<Canvas>
			<Frame X="0" Y="35" Width="330" Height="350" Style="" />
			<Column1>
				<mba:if test= "${CREDIT_ACCOUNT ne '0'}">
				<ImageLink1LeftMini>
					<Type>ImageLink</Type>
					<ImgSrc>Black_left.png</ImgSrc>
					<URL>iPhone_CCDetailRq&amp;CREDIT_ACCOUNT=${index-1}</URL>
					<Style>FMB_10.2.1_CheckInquiryStopCheckButton</Style>
					<Frame X="5" Y="130" Width="15" Height="15" />
				</ImageLink1LeftMini>
				</mba:if>
				
				<mba:if test= "${CREDIT_ACCOUNT ne CREDIT_ACCOUNTS_LENGTH}">
				<ImageLink1RightMini>
					<Type>ImageLink</Type>
					<ImgSrc>Black_right.png</ImgSrc>
					<URL>iPhone_CCDetailRq&amp;CREDIT_ACCOUNT=${index+1}</URL>
					<Style>FMB_10.2.1_CheckInquiryStopCheckButtonright</Style>
					<Frame X="305" Y="130" Width="15" Height="15" />
				</ImageLink1RightMini>
				</mba:if>
				   
    <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="0" Y="35" Width="280" height="300" />
        <Canvas>
            <Frame X="20" Y="35" Width="280" Height="300" Style="" />
            <Column1>
                
                <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
                    <Frame X="0" Y="0" Width="280" Height="300" />
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>
                
              
              <SuccessPage_ReferenceDisplay>
                  <Type>Display</Type>
                  <Content>Credit Card No</Content>
                  <Style>10.2.1_TransactionList_HeaderLabel</Style>
                  <Frame X="15" Y="-15" Width="200" Height="60"/>
              </SuccessPage_ReferenceDisplay>
              
                <SuccessPage_ReferenceDisplay>
                  <Type>Display</Type>
                  <Content>
						<mba:set var="cc" value="${ValueObject5}"/>
						<mba:out value="${cc.cardNo}" entity="CREDITCARDNO"/>
				  </Content>
                  <Style>10.2.1_TransactionList_HeaderLabel</Style>
                  <Frame X="150" Y="-15" Width="200" Height="60" />
              </SuccessPage_ReferenceDisplay>

                <seperator>
					<Type>Image</Type>
					<ImgSrc>seperator.png</ImgSrc>
					<AltText></AltText>
					<Style></Style>
					<Frame X="0" Y="30" Width="320" Height="2" />
				</seperator>
 
                 

                <SuccessPage_AccountDisplay>
                    <Type>Display</Type>
                     <Content>Statement Date</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="15" Width="200" Height="60"/>
                </SuccessPage_AccountDisplay>

                <SuccessPage_AccountValueDisplay>
                    <Type>Display</Type>
                    <Content>
						<mba:set var="cc" value="${ValueObject5}"/>
						<mba:out value="${cc.statementDate}"/>
				  </Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="15" Width="120" Height="60"/>
                </SuccessPage_AccountValueDisplay>
                
                  <seperator>
			        <Type>Image</Type>
			        <ImgSrc>seperator.png</ImgSrc>
			        <AltText></AltText>
			        <Style></Style>
			        <Frame X="0" Y="60" Width="320" Height="2" />
			    </seperator> 


                <SuccessPage_ChequeDisplay>
                    <Type>Display</Type>
                    <Content>Amount Due</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="45" Width="200" Height="60"/>
                </SuccessPage_ChequeDisplay>
                
                <SuccessPage_ChequeValueDisplay>
                    <Type>Display</Type>
                   <Content>${ValueObject5.totalAmountDue} ${ValueObject5.currencyCode}</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="45" Width="120" Height="60"/>
                </SuccessPage_ChequeValueDisplay>
                
                <seperator>
			        <Type>Image</Type>
			        <ImgSrc>seperator.png</ImgSrc>
			        <AltText></AltText>
			        <Style></Style>
			        <Frame X="0" Y="90" Width="320" Height="2" />
			    </seperator> 

                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Due Date</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="75" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                     <Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.dueDate}"/>
					</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="75" Width="120" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
               
                 <seperator>
			        <Type>Image</Type>
			        <ImgSrc>seperator.png</ImgSrc>
			        <AltText></AltText>
			        <Style></Style>
			        <Frame X="0" Y="120" Width="320" Height="2" />
			    </seperator> 

                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Available Limit</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="105" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.availableCreditLimit}"/>
					</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="105" Width="120" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                <seperator>
			        <Type>Image</Type>
			        <ImgSrc>seperator.png</ImgSrc>
			        <AltText></AltText>
			        <Style></Style>
			        <Frame X="0" Y="150" Width="320" Height="2" />
			    </seperator> 
                
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Available Cash Limit</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="135" Width="120" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReferenceDisplay>
                  <Type>Display</Type>
                  <Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.availableCashLimit}"/>
					</Content>
                  <Style>10.2.1_TransactionList_HeaderLabel</Style>
                  <Frame X="150" Y="135" Width="120" Height="60"/>
              </SuccessPage_ReferenceDisplay>
             
		    <seperator>
		        <Type>Image</Type>
		        <ImgSrc>seperator.png</ImgSrc>
		        <AltText></AltText>
		        <Style></Style>
		        <Frame X="0" Y="180" Width="320" Height="2" />
		    </seperator> 
		    
			<SuccessPage_ReasonDisplay>
				<Type>Display</Type>
				<Content>Reward Points</Content>
				<Style>10.2.1_TransactionList_HeaderLabel</Style>
				<Frame X="15" Y="165" Width="200" Height="60" />
			</SuccessPage_ReasonDisplay>
			
			<SuccessPage_ReasonValueDisplay>
				<Type>Display</Type>
				<Content>
					<mba:set var="cc" value="${ValueObject5}"/>
					<mba:out value="${cc.rewardPoints}"/>
			    </Content>
				<Style>10.2.1_TransactionList_HeaderLabel</Style>
				<Frame X="150" Y="165" Width="120" Height="60" />
			</SuccessPage_ReasonValueDisplay>
				
				<seperator>
					<Type>Image</Type>
					<ImgSrc>seperator.png</ImgSrc>
					<AltText></AltText>
					<Style></Style>
					<Frame X="0" Y="210" Width="320" Height="2" />
				</seperator>
              <ViewDetails>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>View Details</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Submit"></Target>
          			<Frame X="15" Y="240" Width="130" Height="30" />
              </ViewDetails>
              
              <BtnPay>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Pay</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="150" Y="240" Width="70" Height="30" />
                </BtnPay>
	</Column1>
		</Canvas>
	</SuccessPageForm_GenericView>

                
                                                                                 
          </Column1>
            </Canvas>
        </SuccessPageForm_GenericView>
  
 <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey> 
</iPhone_CCDetails>