<%@ include file="CommonInclude.jsp" %>
<CreditCardSinglePaymentPreview>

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
     
     <mba:mbparam/>
    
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
        <Content>Credit Card Payment</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>    
       
     <mba:mbparam/>
	 
	 	<TransactionConfirmationSegment>
        <Type>SegmentControl</Type>                                                                                       
        <SegmentFrame X="10" Y="35" Width="300" Height="0" />    
        <TargetFrame X="0" Y="35" Width="320" Height="300" />       
        <Style>Hidden_Segment</Style>
        <Segments>
          <Segment>
            <Title></Title>                                                                               
               <Selected>1</Selected>
    
    <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="35" Width="300" height="300"/>
        <Canvas>
            <Frame X="10" Y="35" Width="300" Height="300" 
                  Style=""/>
            <Column1>
                <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
                    <Frame X="0" Y="0" Width="300" Height="230" />
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>
                         

                <TextDisplayFrom>
                    <Type>Display</Type>
                    <Content>From</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="0" Width="200" Height="60"/>
                </TextDisplayFrom>

                  <SuccessPage_AccountValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${ValueObject1[DEBIT_ACCOUNT].accountNumber}" entity="ACCOUNTID" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="0" Width="200" Height="60"/>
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
                    <Content>To</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="30" Width="200" Height="60"/>
                </SuccessPage_ChequeDisplay>
                
                <TextDisplayTo>
                    <Type>Display</Type>
                   <mba:choose>
					<mba:when test="${empty(CREDIT_ACCOUNT)}">
					<Content><mba:out value="${ValueObject5.cardNo}" entity="CREDITCARDNO" /></Content>
					</mba:when>
					<mba:otherwise>
					<Content><mba:out value="${ValueObject4[CREDIT_ACCOUNT].cardNo}" entity="CREDITCARDNO" /></Content>
					</mba:otherwise>
					</mba:choose>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="30" Width="200" Height="60"/>
                </TextDisplayTo>
                
                <seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="75" Width="320" Height="2" />
    			</seperator>  

                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Amount</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="60" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <TextDisplayAmount>
                    <Type>Display</Type>
                    <Content>${ENTRY_AMT}</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="60" Width="200" Height="60"/>
                </TextDisplayAmount>
                
                <seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="105" Width="320" Height="2" />
    			</seperator>
    			
    			<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Currency</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="90" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <TextDisplayCurrency>
                    <Type>Display</Type>
                    <Content>${TXN_CRN}</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="90" Width="200" Height="60"/>
                </TextDisplayCurrency>
                
                <seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="135" Width="320" Height="2" />
    			</seperator>
                
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Exchange Rate</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="120" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <TextDisplayExchangeRate>
                    <Type>Display</Type>
                    <Content>${EXCHANGE_RATE}</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="120" Width="200" Height="60"/>
                </TextDisplayExchangeRate>
                
                <seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="165" Width="320" Height="2" />
    			</seperator>  
                
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Date</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="150" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <TextDisplayDate>
                    <Type>Display</Type>
                    <Content>${TXN_DATE}</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="150" Width="200" Height="60"/>
                </TextDisplayDate>
                
                <seperator>
       				 <Type>Image</Type>
       				 <ImgSrc>seperator.png</ImgSrc>
       				 <AltText></AltText>
       				 <Style></Style>
        			<Frame X="0" Y="195" Width="320" Height="2" />
    			</seperator>  
                
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Remarks</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="180" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                   <TextDisplayRemarks>
                    <Type>Display</Type>
                    <Content>${REMARKS}</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="180" Width="200" Height="60"/>
                </TextDisplayRemarks>
                
	<LineBreak1>
        <Type>LineBreak</Type> 
	</LineBreak1>
                
          </Column1>
            </Canvas>
        </SuccessPageForm_GenericView>

			</Segment>
         </Segments>
        </TransactionConfirmationSegment>

     <mba:authorization/>

    
    <BtnCancel>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Cancel</Value>                      
        <Frame X="20" Y="0" Width="60" Height="30" Style=""/>
            <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
        <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
        <Target Action="Back">iPhone_UserHomeTabPage</Target>
    </BtnCancel>   
    
    <BtnSubmit>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Submit</Value>                      
       <Frame X="100" Y="0" Width="60" Height="30" Style=""/>
	    <Style>FMB_10.2.1_SearchTransactions_GoButton</Style>
        <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
        <Target Action="Submit"></Target>
    </BtnSubmit>   

<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

</CreditCardSinglePaymentPreview>