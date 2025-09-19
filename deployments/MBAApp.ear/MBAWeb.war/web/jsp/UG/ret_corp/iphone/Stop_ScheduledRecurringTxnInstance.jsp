<%@ include file="CommonInclude.jsp"%>
<mba:set var="REFERENCE_PAGE" value="${requestScope['UI_CACHE_MANAGER'].cache['REFERENCE_PAGE']}"></mba:set>
<Stop_ScheduledRecurringTxnInstance>
   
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
        <Target Action="Back"></Target>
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
        <mba:choose>
			<mba:when test="${REFERENCE_PAGE eq 'BILLSINGREC'}">
			<Content>Stop Payment</Content>
			</mba:when>
			<mba:otherwise>
			<Content>Stop Transaction</Content>
			</mba:otherwise>
			</mba:choose>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    
    
    <!-- <DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
    </DashBoard_HelpButton > -->
    <mba:Help/>
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>
   
    
    
    <TransactionList_MainTable border="0.1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericViewInTable" X="5" Y="35" Width="312" Height="150"/>
        
        <Rec1>
            <Frame X="0" Y="0" Width="312" Height="38" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" TargetURL="Stop_ScheduledTxn_Submit&amp;StopSelect=C&amp;TXN_TYPE=<mba:out name="TXN_TYPE" object="cache" />&amp;FrequencyType=R&amp;UserType=<mba:out name="USER_TYPE" object="cache" scope="session"/>&amp;MB_TXN_TYPE=STOPTRANSACTION&amp;ROLE_DETAILS=" />
            <Column1>
                
                <TransactionList_Date>
                    <Type>Display</Type>
                  <mba:choose>
					<mba:when test="${REFERENCE_PAGE eq 'BILLSINGREC'}">
					<Content>Stop Complete Payment</Content>
					</mba:when>
					<mba:otherwise>
					<Content>Stop Complete Transaction</Content>
					</mba:otherwise>
				</mba:choose>
                    <Style>FMB_10.2.1_StopPaymentRow</Style>
                    <Frame X="15" Y="5" Width="300" Height="23"/>
                </TransactionList_Date>               
               
                
                
                <ArrowImage>
                    <Type>Image</Type>
                    <ImgSrc>arrow.png</ImgSrc>
                    <AltText></AltText>
                    <Style>10.2.1_Dashboard_WelcomeImageStyle</Style>
                    <Frame X="290" Y="12" Width="7" Height="10"/>
                </ArrowImage>
                
                
                
                
                
            </Column1>
        </Rec1>
        <Rec1>
            <Frame X="0" Y="0" Width="312" Height="38" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" TargetURL="Stop_ScheduledTxn_Submit&amp;StopSelect=I&amp;TXN_TYPE=<mba:out name="TXN_TYPE" object="cache" />&amp;FrequencyType=R&amp;UserType=<mba:out name="USER_TYPE" object="cache" scope="session"/>&amp;MB_TXN_TYPE=STOPTRANSACTION&amp;ROLE_DETAILS="/>
            <Column1>
                
                <TransactionList_Date>
                    <Type>Display</Type>
                    <mba:choose>
					<mba:when test="${REFERENCE_PAGE eq 'BILLSINGREC'}">
					<Content>Stop Immediate Payment</Content>
					</mba:when>
					<mba:otherwise>
					<Content>Stop Immediate Transaction</Content>
					</mba:otherwise>
				</mba:choose>
                    <Style>FMB_10.2.1_StopPaymentRow</Style>
                    <Frame X="15" Y="5" Width="300" Height="23"/>
                </TransactionList_Date>
                
                
                
                <ArrowImage>
                    <Type>Image</Type>
                    <ImgSrc>arrow.png</ImgSrc>
                    <AltText></AltText>
                    <Style>10.2.1_Dashboard_WelcomeImageStyle</Style>
                    <Frame X="290" Y="12" Width="7" Height="10"/>
                </ArrowImage>
                
                
                
                
                
            </Column1>
        </Rec1>
              
    </TransactionList_MainTable>
    
    
</Stop_ScheduledRecurringTxnInstance>





