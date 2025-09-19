<%@ include file="CommonInclude.jsp" %> 
<iPhone_CCViewDetails>
    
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
        <Content>Billing Details</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <mba:Help/>
    
    <!--<DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="New">FMB_Accounts_DepositSearchCriteriaPage</Target>
    </DashBoard_HelpButton >-->
    
    <DashBoard_SearchButton1>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>search.png</ImgSrc>
        <Target Action="New">iPhone_CCTxnHistRq</Target>
    </DashBoard_SearchButton1>
    
    <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>
    
    
    
    <!--<DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>search.png</ImgSrc>
        <Target Action="New">iPhone_CCTxnHistRq</Target>
    </DashBoard_HelpButton >
    
    <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>

       
    
    --><SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="50" Width="300" height="760"/>
        <Canvas>
            <Frame X="10" Y="50" Width="300" Height="760" 
                  Style=""/>
            <Column1>
                
                <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
                    <Frame X="0" Y="0" Width="300" Height="705" />
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>
                
              
              <SuccessPage_ReferenceDisplay>
                  <Type>Display</Type>
                  <Content>Statement Date</Content>
                  <Style>10.2.1_TransactionList_HeaderLabel</Style>
                  <Frame X="15" Y="-15" Width="200" Height="60"/>
              </SuccessPage_ReferenceDisplay>
              
                <SuccessPage_ReferenceDisplay>
                  <Type>Display</Type>
                  <Content>
						<mba:set var="cc" value="${ValueObject5}"/>
						<mba:out value="${cc.statementDate}"/>
				  </Content>
                  <Style>10.2.1_TransactionList_HeaderLabel</Style>
                  <Frame X="155" Y="-8" Width="120" Height="45"/>
              </SuccessPage_ReferenceDisplay>

                
                               <seperator>
        <Type>Image</Type>
        <ImgSrc>seperator.png</ImgSrc>
        <AltText></AltText>
        <Style></Style>
        <Frame X="0" Y="30" Width="300" Height="2" />
    </seperator> 
 
                 

                <SuccessPage_AccountDisplay>
                    <Type>Display</Type>
                    <Content>Amount Due</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="10" Width="200" Height="60"/>
                </SuccessPage_AccountDisplay>

                <SuccessPage_AccountValueDisplay>
                    <Type>Display</Type>
                    <Content>${ValueObject5.totalAmountDue} ${ValueObject5.currencyCode}</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="155" Y="10" Width="200" Height="60"/>
                </SuccessPage_AccountValueDisplay>
                
                  <seperator>
        <Type>Image</Type>
        <ImgSrc>seperator.png</ImgSrc>
        <AltText></AltText>
        <Style></Style>
        <Frame X="0" Y="50" Width="300" Height="2" />
    </seperator> 


                <SuccessPage_ChequeDisplay>
                    <Type>Display</Type>
                    <Content>Due Date</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="35" Width="200" Height="60"/>
                </SuccessPage_ChequeDisplay>
                
                <SuccessPage_ChequeValueDisplay>
                    <Type>Display</Type>
                    <Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.dueDate}"/>
					</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="155" Y="35" Width="200" Height="60"/>
                </SuccessPage_ChequeValueDisplay>
                
                <seperator>
        <Type>Image</Type>
        <ImgSrc>seperator.png</ImgSrc>
        <AltText></AltText>
        <Style></Style>
        <Frame X="0" Y="75" Width="300" Height="2" />
    </seperator> 

                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Available Limit</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="60" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.availableCreditLimit}"/>
					</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="155" Y="60" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
               
                 <seperator>
        <Type>Image</Type>
        <ImgSrc>seperator.png</ImgSrc>
        <AltText></AltText>
        <Style></Style>
        <Frame X="0" Y="100" Width="300" Height="2" />
    </seperator> 

                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Available Cash Limit</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="85" Width="120" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.availableCashLimit}"/>
					</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="155" Y="85" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                   <seperator>
        <Type>Image</Type>
        <ImgSrc>seperator.png</ImgSrc>
        <AltText></AltText>
        <Style></Style>
        <Frame X="0" Y="130" Width="300" Height="2" />
    </seperator> 
                
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Reward Points</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="110" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReferenceDisplay>
                  <Type>Display</Type>
                  <Content>
						<mba:set var="cc" value="${ValueObject5}"/>
						<mba:out value="${cc.rewardPoints}"/>
				  </Content>
                  <Style>10.2.1_TransactionList_HeaderLabel</Style>
                  <Frame X="155" Y="125" Width="300" Height="30"/>
              </SuccessPage_ReferenceDisplay>
                
                               
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>.</Content>
                    <Style>10.2.1_TransactionList_HeaderLabelTwo</Style>
                    <Frame X="0" Y="155" Width="300" Height="30"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content>Credit Card Details</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="140" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
               
                
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Card Number</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="165" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                   <Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.cardNo}" entity="CREDITCARDNO"/>
					</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="155" Y="165" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                <seperator>
        <Type>Image</Type>
        <ImgSrc>seperator.png</ImgSrc>
        <AltText></AltText>
        <Style></Style>
        <Frame X="0" Y="205" Width="300" Height="2" />
    </seperator> 

                
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Account Name</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="190" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.accountName}"/>
					</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="155" Y="190" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                 <seperator>
        <Type>Image</Type>
        <ImgSrc>seperator.png</ImgSrc>
        <AltText></AltText>
        <Style></Style>
        <Frame X="0" Y="230" Width="300" Height="2" />
    </seperator> 
    
    
    			<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Status</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="215" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.status}"/>
					</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="155" Y="215" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
			    <seperator>
			        <Type>Image</Type>
			        <ImgSrc>seperator.png</ImgSrc>
			        <AltText></AltText>
			        <Style></Style>
			        <Frame X="0" Y="255" Width="300" Height="2" />
			    </seperator> 	

                
                  <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Card Type</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="240" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                
                                                     
                 <SuccessPage_ReferenceDisplay>
                  <Type>Display</Type>
                  <Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.cardType}"/>
					</Content>
                  <Style>10.2.1_TransactionList_HeaderLabel</Style>
                  <Frame X="155" Y="240" Width="150" Height="60"/>
              </SuccessPage_ReferenceDisplay>  
              
                <seperator>
        <Type>Image</Type>
        <ImgSrc>seperator.png</ImgSrc>
        <AltText></AltText>
        <Style></Style>
        <Frame X="0" Y="280" Width="300" Height="2" />
    </seperator> 

              
              
              <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Card Issuer</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="265" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.cardIssuer}"/>
					</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="155" Y="265" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>

                <seperator>
        <Type>Image</Type>
        <ImgSrc>seperator.png</ImgSrc>
        <AltText></AltText>
        <Style></Style>
        <Frame X="0" Y="305" Width="300" Height="2" />
    </seperator> 
    
    
    			<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Available Credit Limit</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="290" Width="120" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.availableCreditLimit}"/>
					</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="155" Y="290" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
			    <seperator>
			        <Type>Image</Type>
			        <ImgSrc>seperator.png</ImgSrc>
			        <AltText></AltText>
			        <Style></Style>
			        <Frame X="0" Y="335" Width="300" Height="2" />
			    </seperator>

    			<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Available Cash Limit</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="320" Width="120" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.availableCashLimit}"/>
					</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="155" Y="320" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
			    <seperator>
			        <Type>Image</Type>
			        <ImgSrc>seperator.png</ImgSrc>
			        <AltText></AltText>
			        <Style></Style>
			        <Frame X="0" Y="365" Width="300" Height="2" />
			    </seperator>
			    
    			<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Total Amount Due</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="342" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content>${ValueObject5.totalAmountDue} ${ValueObject5.currencyCode}</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="155" Y="342" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
			    <seperator>
			        <Type>Image</Type>
			        <ImgSrc>seperator.png</ImgSrc>
			        <AltText></AltText>
			        <Style></Style>
			        <Frame X="0" Y="380" Width="300" Height="2" />
			    </seperator>

				<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Last Billed Amount</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="365" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.lastBilledAmount}"/>
					</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="155" Y="365" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
			    <seperator>
			        <Type>Image</Type>
			        <ImgSrc>seperator.png</ImgSrc>
			        <AltText></AltText>
			        <Style></Style>
			        <Frame X="0" Y="405" Width="300" Height="2" />
			    </seperator>
			    
               <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Total Credit Limit</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="390" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.totalCreditLimit}"/>
					</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="155" Y="390" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                 <seperator>
        <Type>Image</Type>
        <ImgSrc>seperator.png</ImgSrc>
        <AltText></AltText>
        <Style></Style>
        <Frame X="0" Y="430" Width="300" Height="2" />
    </seperator> 

  <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Total Cash Limit</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="415" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.totalCashLimit}"/>
					</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="155" Y="415" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                      <seperator>
        <Type>Image</Type>
        <ImgSrc>seperator.png</ImgSrc>
        <AltText></AltText>
        <Style></Style>
        <Frame X="0" Y="455" Width="300" Height="2" />
    </seperator>
    
				<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Purchases</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="440" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.purchases}"/>
					</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="155" Y="440" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
			    <seperator>
			        <Type>Image</Type>
			        <ImgSrc>seperator.png</ImgSrc>
			        <AltText></AltText>
			        <Style></Style>
			        <Frame X="0" Y="480" Width="300" Height="2" />
			    </seperator>
			    
				<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Previous Balances</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="465" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.previousBalances}"/>
					</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="155" Y="465" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
			    <seperator>
			        <Type>Image</Type>
			        <ImgSrc>seperator.png</ImgSrc>
			        <AltText></AltText>
			        <Style></Style>
			        <Frame X="0" Y="505" Width="300" Height="2" />
			    </seperator>
			    
			    <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Cash Advance</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="490" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.cashAdvance}"/>
					</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="155" Y="490" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
			    <seperator>
			        <Type>Image</Type>
			        <ImgSrc>seperator.png</ImgSrc>
			        <AltText></AltText>
			        <Style></Style>
			        <Frame X="0" Y="530" Width="300" Height="2" />
			    </seperator>
			    
			    <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Payment Credit</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="515" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.paymentCredit}"/>
					</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="155" Y="515" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
			    <seperator>
			        <Type>Image</Type>
			        <ImgSrc>seperator.png</ImgSrc>
			        <AltText></AltText>
			        <Style></Style>
			        <Frame X="0" Y="555" Width="300" Height="2" />
			    </seperator>
			    
			    <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Late Payment Charges</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="540" Width="120" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.latePaymentCharges}"/>
					</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="155" Y="540" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
			    <seperator>
			        <Type>Image</Type>
			        <ImgSrc>seperator.png</ImgSrc>
			        <AltText></AltText>
			        <Style></Style>
			        <Frame X="0" Y="585" Width="300" Height="2" />
			    </seperator>
			    
			    <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Service Charges</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="565" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.serviceCharges}"/>
					</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="155" Y="565" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
			    <seperator>
			        <Type>Image</Type>
			        <ImgSrc>seperator.png</ImgSrc>
			        <AltText></AltText>
			        <Style></Style>
			        <Frame X="0" Y="605" Width="300" Height="2" />
			    </seperator>
			    
			    <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Billing Date</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="590" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.statementDate}"/>
					</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="155" Y="590" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
			    <seperator>
			        <Type>Image</Type>
			        <ImgSrc>seperator.png</ImgSrc>
			        <AltText></AltText>
			        <Style></Style>
			        <Frame X="0" Y="630" Width="300" Height="2" />
			    </seperator>
			    
			    <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Payment Due Date</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="615" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.dueDate}"/>
					</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="155" Y="615" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
			    <seperator>
			        <Type>Image</Type>
			        <ImgSrc>seperator.png</ImgSrc>
			        <AltText></AltText>
			        <Style></Style>
			        <Frame X="0" Y="655" Width="300" Height="2" />
			    </seperator>
			    
			    <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Reward Points Closing Balance</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="645" Width="120" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.rewardPoints}"/>
					</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="155" Y="645" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
			    <seperator>
			        <Type>Image</Type>
			        <ImgSrc>seperator.png</ImgSrc>
			        <AltText></AltText>
			        <Style></Style>
			        <Frame X="0" Y="700" Width="300" Height="2" />
			    </seperator>
                                                                                 
          </Column1>
            </Canvas>
        </SuccessPageForm_GenericView>
  
 <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey> 
 
</iPhone_CCViewDetails>