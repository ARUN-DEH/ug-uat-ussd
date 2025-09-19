<%@ include file="CommonInclude.jsp"%>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<iPhone_StopChequesPreviewConfirmation>
    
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
        <Content>Stop Cheque</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <mba:Help/>
    
    <!--<DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
    </DashBoard_HelpButton >-->
    
    <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>
<mba:set var="account" value="${cm.cache['SELECTED_ACCT']}"></mba:set>
       <mba:choose>
		<mba:when test="${cm.cache['ChequeNoFrom'] eq '' or cm.cache['ChequeNoFrom'] eq null}">
		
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
        <Mode View="GenericView" X="" Y="35" Width="300" Height="330"/>
        <Canvas>
            <Frame X="10" Y="35" Width="300" Height="330" Style=""/>
            <Column1>
                
                <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
                    <Frame X="0" Y="0" Width="300" Height="195" />
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>

              <SuccessPage_ReferenceDisplay>
                  <Type>Display</Type>
                  <Content>Account No.</Content>
                  <Style>10.2.1_TransactionList_HeaderLabel</Style>
                  <Frame X="15" Y="-15" Width="200" Height="60"/>
              </SuccessPage_ReferenceDisplay>
                
                
                <AcctNo>
                    <Type>Display</Type>
                    <Content><mba:out value="${account.accountNumber}" entity="ACCOUNTID"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="130" Y="-15" Width="200" Height="60"/>
                </AcctNo>  
                
                    <seperator>
        <Type>Image</Type>
        <ImgSrc>seperator.png</ImgSrc>
        <AltText></AltText>
        <Style></Style>
        <Frame X="0" Y="30" Width="320" Height="2" />
    </seperator> 

	
			<SuccessPage_AccountDisplay>
                    <Type>Display</Type>
                    <Content>Stop Single Cheque</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="15" Width="200" Height="60"/>
                </SuccessPage_AccountDisplay>
                
                 <seperator>
        			<Type>Image</Type>
       				<ImgSrc>seperator.png</ImgSrc>
        			<AltText></AltText>
       	 			<Style></Style>
        			<Frame X="0" Y="60" Width="320" Height="2" />
   			 	</seperator> 
    
                <SuccessPage_AccountDisplay>
                    <Type>Display</Type>
                    <Content>Cheque No</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="45" Width="200" Height="60"/>
                </SuccessPage_AccountDisplay>

                <TextChq>
                    <Type>Display</Type>
                    <Content><mba:out name="CHEQUE_NUMBER" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="130" Y="45" Width="200" Height="60"/>
                </TextChq>
                
               
                <SuccessPage_ChequeDisplay>
                    <Type>Display</Type>
                    <Content>Reason</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="60" Width="200" Height="90"/>
                </SuccessPage_ChequeDisplay>
                
                <ReasonDisp>
                    <Type>Display</Type>
                    <Content><mba:out name="REASON_CODE_DISPLAY" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="130" Y="60" Width="200" Height="90"/>
                </ReasonDisp>
                	<ChequeTypeSelection>
		<Type>HiddenDisplay</Type>
		<Content>Single</Content>
	</ChequeTypeSelection>
                <seperator>
        <Type>Image</Type>
        <ImgSrc>seperator.png</ImgSrc>
        <AltText></AltText>
        <Style></Style>
        <Frame X="0" Y="90" Width="320" Height="2" />
    </seperator> 
     
     <seperator>
        <Type>Image</Type>
        <ImgSrc>seperator.png</ImgSrc>
        <AltText></AltText>
        <Style></Style>
        <Frame X="0" Y="120" Width="320" Height="2" />
    </seperator>            
                  
    
      </Column1>
            </Canvas>
        </SuccessPageForm_GenericView>
        </mba:when>
	<mba:otherwise>
	<SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="90" Width="300" height="230"/>
        <Canvas>
            <Frame X="10" Y="40" Width="300" Height="230" 
                  Style=""/>
            <Column1>
                
                <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
                    <Frame X="0" Y="0" Width="300" Height="230" />
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>

              <SuccessPage_ReferenceDisplay>
                  <Type>Display</Type>
                  <Content>Account No.</Content>
                  <Style>10.2.1_TransactionList_HeaderLabel</Style>
                  <Frame X="15" Y="-15" Width="200" Height="60"/>
              </SuccessPage_ReferenceDisplay>
                
                
                <AcctNo>
                    <Type>Display</Type>
                    <Content><mba:out value="${account.accountNumber}" entity="ACCOUNTID" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="130" Y="-15" Width="200" Height="60"/>
                </AcctNo>  
                
                    <seperator>
        <Type>Image</Type>
        <ImgSrc>seperator.png</ImgSrc>
        <AltText></AltText>
        <Style></Style>
        <Frame X="0" Y="30" Width="320" Height="2" />
    </seperator> 

	
			<SuccessPage_AccountDisplay>
                    <Type>Display</Type>
                    <Content>Stop Cheque Series</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="15" Width="200" Height="60"/>
                </SuccessPage_AccountDisplay>
                
                 <seperator>
        			<Type>Image</Type>
       				<ImgSrc>seperator.png</ImgSrc>
        			<AltText></AltText>
       	 			<Style></Style>
        			<Frame X="0" Y="60" Width="320" Height="2" />
   			 	</seperator> 
    
                <SuccessPage_AccountDisplay>
                    <Type>Display</Type>
                    <Content>From</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="45" Width="200" Height="60"/>
                </SuccessPage_AccountDisplay>

                <TextFrom>
                    <Type>Display</Type>
                    <Content><mba:out name="ChequeNoFrom" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="130" Y="45" Width="200" Height="60"/>
                </TextFrom>
                
                 <seperator>
        <Type>Image</Type>
        <ImgSrc>seperator.png</ImgSrc>
        <AltText></AltText>
        <Style></Style>
        <Frame X="0" Y="90" Width="320" Height="2" />
    </seperator> 
    
    <SuccessPage_ChequeDisplay>
                    <Type>Display</Type>
                    <Content>To</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="75" Width="200" Height="60"/>
                </SuccessPage_ChequeDisplay>
                
                <TextTo>
                    <Type>Display</Type>
                    <Content><mba:out name="ChequeNoTo" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="130" Y="75" Width="200" Height="60"/>
                </TextTo>
                
            <SuccessPage_AccountDisplay>
                    <Type>Display</Type>
                    <Content>Reason</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="90" Width="200" Height="100"/>
                </SuccessPage_AccountDisplay>

                <ReasonDisp>
                    <Type>Display</Type>
                    <Content><mba:out name="REASON_CODE_DISPLAY" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="130" Y="90" Width="200" Height="100"/>
                </ReasonDisp>
	<ChequeTypeSelection>
		<Type>HiddenDisplay</Type>
		<Content>Series</Content>
	</ChequeTypeSelection>
                
                <seperator>
        <Type>Image</Type>
        <ImgSrc>seperator.png</ImgSrc>
        <AltText></AltText>
        <Style></Style>
        <Frame X="0" Y="120" Width="320" Height="2" />
    </seperator> 
                
                <seperator>
        <Type>Image</Type>
        <ImgSrc>seperator.png</ImgSrc>
        <AltText></AltText>
        <Style></Style>
        <Frame X="0" Y="150" Width="320" Height="2" />
    </seperator> 
       
     
    
      </Column1>
            </Canvas>
        </SuccessPageForm_GenericView>
	</mba:otherwise>
	</mba:choose>
	
    </Segment>
         </Segments>
        </TransactionConfirmationSegment>
    
	<mba:authorization/>

    <NewATMPinRequestCancelButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Cancel</Value>           
		<Frame X="20" Y="0" Width="60" Height="30" Style=""/>
		<Style>Transaction_Confirmation_Button_Cancel</Style>
        <ImgSrc>greyButtonRechargeMobile.png</ImgSrc>
        <Target Action="Back">iPhone_Cheque_SearchCriteria</Target>
    </NewATMPinRequestCancelButton> 
    
    <SumitStopCheque>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Submit</Value>                      
        <Frame X="90" Y="0" Width="60" Height="30" Style=""/>
	    <Style>Transaction_Confirmation_Button_Submit</Style>
        <ImgSrc>go_normal.png</ImgSrc>
        <Target Action="Submit"></Target>
    </SumitStopCheque>

  <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
  
 
</iPhone_StopChequesPreviewConfirmation>