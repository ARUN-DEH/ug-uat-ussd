<%@ include file="CommonInclude.jsp" %>
<DisplayRuleListStopTxn>
    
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
        <Content><mba:out value="${HEADER}"/></Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    
    
    <DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
    </DashBoard_HelpButton >
    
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
        <Mode View="GenericView" X="5" Y="40" Width="300" height="40"/>
        <Canvas>
            <Frame X="5" Y="40" Width="300" Height="40"
            Style=""/>
            <Column1>
                <SuccessPage_ReferenceDisplay>
                    <Type>Display</Type>
                    <Content>Select an Approval Rule</Content>
                    <Style>FMB_10.2.1_StopPaymentRow</Style>
                    <Frame X="15" Y="-10" Width="200" Height="60"/>
                </SuccessPage_ReferenceDisplay>
            </Column1>
        </Canvas>
    </SuccessPageForm_GenericView>
    
    
    <TransactionList_MainTable border="0.1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericViewInTable" X="5" Y="80" Width="312" Height="200"/>
        <mba:forEach items="${WFRULE}" var="rule" varStatus="position">
        <Rec1>
            <Frame X="0" Y="0" Width="312" Height="38" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" TargetURL="DisplayRoleDetailsStopTxn&amp;WFRULEINDEX=<mba:out value="${position.index}"/>&amp;LOOK_UP_COUNT=<mba:out value="${rule.noOfApprovers}"/>"/>
            <Column1>
                
                <TransactionList_Date>
                    <Type>Display</Type>
                    <Content><mba:out value="${rule.ruleAuthority}"/></Content>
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
        </mba:forEach>
              
    </TransactionList_MainTable>
    
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
</DisplayRuleListStopTxn>