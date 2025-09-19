<%@ include file="CommonInclude.jsp" %>

<LoanAccountOpening_Confirm>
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
        <Target Action="Logout">iPhone_LoginTabRq.xml</Target>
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
        <Content>Open Loan Account</Content>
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
       
    <Link_Credit_Card_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
         <Mode View="GenericView" X="" Y="35" Width="300" Height="330"/>
        <Canvas>
            <Frame X="10" Y="35" Width="300" Height="330" Style=""/>
            <Column1>

                <Card_No_Display>
                    <Type>Display</Type>
                    <Content>Loan Amount</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="15" Width="150" Height="60"/>
                </Card_No_Display>
                
                <USERENTEREDAMOUNT_P>
                    <Type>Display</Type>
                    <Content><mba:out name="USERENTEREDAMOUNT" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="15" Width="150" Height="60"/>
                </USERENTEREDAMOUNT_P>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="60" Width="320" Height="2" />
                </seperator>
                
                <Mail_Address_Display>
                    <Type>Display</Type>
                    <Content>Loan Start Date</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="50" Width="150" Height="60"/>
                </Mail_Address_Display>
                
                <LOAN_START_DATE_P>
                    <Type>Display</Type>
                    <Content><mba:out name="LOAN_START_DATE" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="50" Width="150" Height="60"/>
                </LOAN_START_DATE_P>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="95" Width="320" Height="2" />
                </seperator>
                
                
                
                  <c:set var="DisbMode"  value="${requestScope['UI_CACHE_MANAGER'].cache['DISBURSEMENT_MODE']}" />
                <c:if test="${DisbMode=='By Cheque'}">
                <AccountOpeningDate_Display>
                    <Type>Display</Type>
                    <Content>Disbursement Mode</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="95" Width="150" Height="60"/>
                </AccountOpeningDate_Display>
                
                <DISBURSEMENT_MODE_P>
                    <Type>Display</Type>
                    <Content><mba:out name="DISBURSEMENT_MODE_DESC" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="95" Width="150" Height="60"/>
                </DISBURSEMENT_MODE_P>
                </c:if>
                               
              
				<c:if test="${DisbMode=='Credit to Account'}">	
				<AccountOpeningDate_Display>
                    <Type>Display</Type>
                    <Content>Disbursement Mode</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="85" Width="150" Height="60"/>
                </AccountOpeningDate_Display>			
				<DISBURSEMENT_MODE_P>
                    <Type>Display</Type>
                    <Content><mba:out name="DISBURSEMENT_MODE_DESC" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="85" Width="150" Height="60"/>
                </DISBURSEMENT_MODE_P>
                
                <AccountNo_Displ>
                    <Type>Display</Type>
                    <Content>Account No.</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="105" Width="150" Height="60"/>
                </AccountNo_Displ>
                
                <DisbuMode_P>
                    <Type>Display</Type>
                    <Content><mba:out name="USERCHOSENACCID_LOAN" object="cache" entity="ACCOUNTID" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="105" Width="150" Height="60"/>
                </DisbuMode_P>               
                
                 </c:if>              
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="150" Width="320" Height="2" />
                </seperator>
                <Branch_Display>
                    <Type>Display</Type>
                    <Content>Purpose</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="140" Width="150" Height="60"/>
                </Branch_Display>
                
                <PURPOSE_P>
                    <Type>Display</Type>
                    <Content><mba:out name="PURPOSE" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="140" Width="150" Height="60"/>
                </PURPOSE_P>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="185" Width="320" Height="2" />
                </seperator>
                
                
                
                <Renew_Display>
                    <Type>Display</Type>
                    <Content>Repayment Options</Content>
                    <Style>FB_LocSrchGenViewTabBoldDisplay</Style>
                    <Frame X="15" Y="175" Width="200" Height="60"/>
                </Renew_Display>
                
                
                
                
                <c:set var="PrinPayMode"  value="${requestScope['UI_CACHE_MANAGER'].cache['PRINCIPAL_PAY_MODE']}" />
				
				<c:if test="${PrinPayMode=='By Cheque'}">
				<TransferProceed_Display>
                    <Type>Display</Type>
                    <Content>Principle Payment Mode</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="210" Width="150" Height="60"/>
                </TransferProceed_Display>
                
                <PRINCIPAL_PAY_MODE_P>
                    <Type>Display</Type>
                    <Content><mba:out name="PRINCIPAL_PAY_MODE_DESC" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="210" Width="150" Height="60"/>
                </PRINCIPAL_PAY_MODE_P>
				</c:if>
				
				
				<c:if test="${PrinPayMode=='Debit to Account'}">
				<TransferProceed_Display>
                    <Type>Display</Type>
                    <Content>Principle Payment Mode</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="200" Width="150" Height="60"/>
                </TransferProceed_Display>
                
                <PRINCIPAL_PAY_MODE_P>
                    <Type>Display</Type>
                    <Content><mba:out name="PRINCIPAL_PAY_MODE_DESC" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="200" Width="150" Height="60"/>
                </PRINCIPAL_PAY_MODE_P>
                <AccountNo_Display1>
                    <Type>Display</Type>
                    <Content>Account No.</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="220" Width="150" Height="60"/>
                </AccountNo_Display1>
                
                <PRIN_PAY_ACC_P>
                    <Type>Display</Type>
                    <Content><mba:out name="PRIN_PAY_ACC" object="cache" entity="ACCOUNTID" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="220" Width="150" Height="60"/>
                </PRIN_PAY_ACC_P>
                
                </c:if>
                
                
                
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="265" Width="320" Height="2" />
                </seperator>
                
                
                
                
                
                
                <c:set var="IntPayMode"  value="${requestScope['UI_CACHE_MANAGER'].cache['INTEREST_PAY_MODE']}" />
				
				<c:if test="${IntPayMode=='By Cheque'}">
				<Interest_Display>
                    <Type>Display</Type>
                    <Content>Interest Payment mode</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="265" Width="150" Height="60"/>
                </Interest_Display>
                
                <INTEREST_PAY_MODE_P>
                    <Type>Display</Type>
                    <Content><mba:out name="INTEREST_PAY_MODE_DESC" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="265" Width="150" Height="60"/>
                </INTEREST_PAY_MODE_P>
                </c:if>
				
				<c:if test="${IntPayMode=='Debit to Account'}">
				<Interest_Display>
                    <Type>Display</Type>
                    <Content>Interest Payment mode</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="255" Width="150" Height="60"/>
                </Interest_Display>
                
                <INTEREST_PAY_MODE_P>
                    <Type>Display</Type>
                    <Content><mba:out name="INTEREST_PAY_MODE_DESC" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="255" Width="150" Height="60"/>
                </INTEREST_PAY_MODE_P>
                
                <AccountNo_Display>
                    <Type>Display</Type>
                    <Content>Account No.</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="275" Width="150" Height="60"/>
                </AccountNo_Display>
                
                <INT_PAY_ACC_P>
                    <Type>Display</Type>
                    <Content><mba:out name="INT_PAY_ACC" object="cache" entity="ACCOUNTID" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="275" Width="150" Height="60"/>
                </INT_PAY_ACC_P>
                
                
				
				</c:if>
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="320" Width="320" Height="2" />
                </seperator>
                      
            </Column1>
        </Canvas>
    </Link_Credit_Card_GenericView>
	
	 </Segment>
        </Segments>
        </TransactionConfirmationSegment>
                
                 <mba:authorization/>
                
                
               
                <c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['LAO_ONLINE']}" />
				<c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['LAO_OFFLINE']}" />
                
                              
                <CancelButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>
                   <Frame X="20" Y="0" Width="60" Height="30" Style=""/>
					<Style>Transaction_Confirmation_Button_Cancel</Style>
                    <ImgSrc>logout_plain.png</ImgSrc>
                    <Target Action="New">iPhone_ServiceRqs</Target>
                    <Frame X="65" Y="430" Width="60" Height="30"/>
                </CancelButton>
                
                 <c:if test="${offline=='Y'}">
                <SubmitOFFline>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Submit to RM</Value>
                   <Frame X="90" Y="0" Width="60" Height="30" Style=""/>
					<Style>Transaction_Confirmation_Button_Submit</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="145" Y="430" Width="90" Height="30"/>
                </SubmitOFFline>
                </c:if>
            	
            	 <c:if test="${online=='Y'}">		
                <SubmitOnline>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Submit online</Value>
                    <Frame X="90" Y="0" Width="60" Height="30" Style=""/>
					<Style>Transaction_Confirmation_Button_Submit</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="145" Y="430" Width="90" Height="30"/>
                </SubmitOnline>
               </c:if>
                 

			
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>	

</LoanAccountOpening_Confirm>