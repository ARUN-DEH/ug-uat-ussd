<%@ include file="CommonInclude.jsp" %>
<iPhone_Dep_Balance_Ministatement>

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
        <Content>Account Details</Content>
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
   
    
    <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>
    
    

	<mba:set var="index" value="${ACCOUNT_IDX}"/>	
	<SuccessPageForm_GenericView border="0">
		<Type>Table</Type>
		<Style></Style>
		<Mode View="GenericView" X="0" Y="50" Width="330" height="350" />
		<Canvas>
			<Frame X="0" Y="50" Width="330" Height="350" Style="" />
			<Column1>
			
		<mba:set var="index" value="${ACCOUNT_IDX}"/>
				<mba:if test= "${ACCOUNT_IDX ne '0'}">
				<ImageLink1LeftMini>
					<Type>ImageLink</Type>
					<ImgSrc>Black_left.png</ImgSrc>
					<URL>iPhone_Dep_Balance_Ministatement&amp;MAIN_ACCOUNT_TYPE=<mba:out name="MAIN_ACCOUNT_TYPE" object="cache"/>&amp;ACCOUNT_TYPE=<mba:out name="ACCOUNT_TYPE" object="cache"/>&amp;CURRENCY=<mba:out name="CURRENCY" object="cache"/>&amp;ACCOUNT_IDX=${index-1}</URL>
					<Style>FMB_10.2.1_CheckInquiryStopCheckButton</Style>
					<Frame X="5" Y="130" Width="15" Height="15" />
				</ImageLink1LeftMini>
				</mba:if>
				
				<mba:if test= "${ACCOUNT_IDX ne ACCOUNTS_LENGTH}">
				<ImageLink1RightMini>
					<Type>ImageLink</Type>
					<ImgSrc>Black_right.png</ImgSrc>
					<URL>iPhone_Dep_Balance_Ministatement&amp;MAIN_ACCOUNT_TYPE=<mba:out name="MAIN_ACCOUNT_TYPE" object="cache"/>&amp;ACCOUNT_TYPE=<mba:out name="ACCOUNT_TYPE" object="cache"/>&amp;CURRENCY=<mba:out name="CURRENCY" object="cache"/>&amp;ACCOUNT_IDX=${index+1}</URL>
					<Style>FMB_10.2.1_CheckInquiryStopCheckButtonright</Style>
					<Frame X="305" Y="130" Width="15" Height="15" />
				</ImageLink1RightMini>
				</mba:if>
    
    <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="50" Width="280" height="550"/>
        <Canvas>
            <Frame X="10" Y="50" Width="280" Height="550" 
            Style=""/>
            <Column1>
                
                <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
                    <Frame X="0" Y="0" Width="280" Height="550" />
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>
                
                <SuccessPage_ReferenceDisplay>
                    <Type>Display</Type>
                    <Content>Account No.</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="-15" Width="200" Height="60"/>
                </SuccessPage_ReferenceDisplay>
                
                <SuccessPage_ReferenceValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="ACCOUNT_ID" object="cache" entity="ACCOUNTID"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="155" Y="-15" Width="200" Height="60"/>
                </SuccessPage_ReferenceValueDisplay>
                
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="30" Width="320" Height="2" />
    			</seperator>  
                
                <SuccessPage_AccountDisplay>
                    <Type>Display</Type>
                   <Content>Nick Name</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="15" Width="200" Height="60"/>
                </SuccessPage_AccountDisplay>
                
                <SuccessPage_AccountValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="ACCOUNT_NICKNAME" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="155" Y="15" Width="200" Height="60"/>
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
                    <Content>Status</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="45" Width="200" Height="60"/>
                </SuccessPage_ChequeDisplay>
                
                <SuccessPage_ChequeValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="ACCOUNT_STATUS" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="155" Y="45" Width="200" Height="60"/>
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
                    <Content>Type</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="75" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="ACCOUNT_TYPE_DESCRIPTION" object="cache"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="155" Y="75" Width="200" Height="60"/>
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
                    <Content>Ledger Balance</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="105" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="LEDGER_BAL" object="cache"/></Content>
                    <Style>${LEDGER_BAL_TYPE == 'Positive' ? 'FMB_10.2.1_Accounts_TransactionList_GreenDisplay' : 'FMB_10.2.1_Accounts_TransactionList_RedDisplay'}</Style>
                    <Frame X="155" Y="105" Width="200" Height="60"/>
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
                    <Content>Amount Type</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="135" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="AMOUNT_TYPE" object="cache"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="155" Y="135" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
               
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="180" Width="320" Height="2" />
    			</seperator>  
    			<SuccessPage_NicknameDisplay>
                    <Type>Display</Type>
                    <Content>Deposit Amount</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="165" Width="200" Height="60"/>
                </SuccessPage_NicknameDisplay>
                
                <SuccessPage_NicknameValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="DEPOSIT_AMOUNT" object="cache"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="155" Y="165" Width="200" Height="60"/>
                </SuccessPage_NicknameValueDisplay>       
    			
    			<seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="210" Width="320" Height="2" />
    			</seperator>
    			
    			<SuccessPage_NicknameDisplay>
                    <Type>Display</Type>
                    <Content>Tenure</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="195" Width="200" Height="60"/>
                </SuccessPage_NicknameDisplay>
                
                <SuccessPage_NicknameValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="DEP_PERIOD_MONTHS" object="cache"/> Months <mba:out name="DEP_PERIOD_DAYS" object="cache"/> Days</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="155" Y="195" Width="200" Height="60"/>
                </SuccessPage_NicknameValueDisplay> 
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="240" Width="320" Height="2" />
    			</seperator>
    			
    			<SuccessPage_NicknameDisplay>
                    <Type>Display</Type>
                    <Content>Maturity Amount</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="225" Width="200" Height="60"/>
                </SuccessPage_NicknameDisplay>
                
                <SuccessPage_NicknameValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="MATURITY_AMOUNT" object="cache"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="155" Y="225" Width="200" Height="60"/>
                </SuccessPage_NicknameValueDisplay>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="270" Width="320" Height="2" />
    			</seperator>
    			
    			<SuccessPage_NicknameDisplay>
                    <Type>Display</Type>
                    <Content>Maturity Date</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="255" Width="200" Height="60"/>
                </SuccessPage_NicknameDisplay>
                
                <SuccessPage_NicknameValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="MATURITY_DATE" object="cache"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="155" Y="255" Width="200" Height="60"/>
                </SuccessPage_NicknameValueDisplay> 
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="300" Width="320" Height="2" />
    			</seperator>
    			
    			<SuccessPage_NicknameDisplay>
                    <Type>Display</Type>
                    <Content>Interest Rate</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="285" Width="200" Height="60"/>
                </SuccessPage_NicknameDisplay>
                
                <SuccessPage_NicknameValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="INTEREST_RATE" object="cache"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="155" Y="285" Width="200" Height="60"/>
                </SuccessPage_NicknameValueDisplay> 
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="330" Width="320" Height="2" />
    			</seperator>
    			
    			<SuccessPage_NicknameDisplay>
                    <Type>Display</Type>
                    <Content>Auto Renewal</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="315" Width="200" Height="60"/>
                </SuccessPage_NicknameDisplay>
                
                <SuccessPage_NicknameValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="AUTO_RENEW" object="cache"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="155" Y="315" Width="200" Height="60"/>
                </SuccessPage_NicknameValueDisplay>    
                
                 <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="355" Width="320" Height="2" />
    			</seperator>
    			
                <!-- drop3b buttons, -->
                <Display_MiniStatement>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Mini Statement</Value>
                    <Style>FMB_10.2.1_ReportLostCard_CancelButton</Style>
                    <ImgSrc>make.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="15" Y="380" Width="130" Height="30"/>
                </Display_MiniStatement>
                
                <Search_Transactions>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Transaction History</Value>
                    <Style>FMB_10.2.1_ReportLostCard_CancelButton</Style>
                    <ImgSrc>make.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="155" Y="380" Width="130" Height="30"/>
                </Search_Transactions>
                <!-- drop3b buttons. -->
                
                                       
            </Column1>
        </Canvas>
    </SuccessPageForm_GenericView>
    
    </Column1>
		</Canvas>
	</SuccessPageForm_GenericView>
    
	<!-- 
		FIXME: FrameWork. If you put \n\t etc within the below tag, malformed url will result
		Fix this in framework, since white spaces in xml tag content should be ignored  
	-->    
    <menuId>
		<Type>HiddenDisplay</Type>
		<Content>TRNHIS</Content>
	</menuId>
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>  
<mba:mbparam/>
</iPhone_Dep_Balance_Ministatement>