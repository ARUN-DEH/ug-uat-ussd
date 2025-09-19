<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fmt"  uri="http://java.sun.com/jsp/jstl/fmt"  %>
<%@ taglib uri="/mbafns.tld" prefix="fn" %>
<fmt:setLocale value="${fn:getLangId(requestScope['UI_CACHE_MANAGER'])}"/>
<iPhone_ViewHoldingSummary>
    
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
        <Content>View Holding</Content>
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
    
    
    
    <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="50" Width="300" height="260"/>
        <Canvas>
            <Frame X="10" Y="50" Width="300" Height="260"
            Style=""/>
            <Column1>
                
                <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
                    <Frame X="0" Y="0" Width="300" Height="100" />
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>
                
                <SuccessPage_ReferenceDisplay>
                    <Type>Display</Type>
                    <Content>Total Holding as on date</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="0" Width="170" Height="20"/>
                </SuccessPage_ReferenceDisplay>
                
                
                <SuccessPage_ReferenceDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="HOLDING_AS_ON_DATE" object="cache"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="0" Width="170" Height="60"/>
                </SuccessPage_ReferenceDisplay>
                
                <SuccessPage_ReferenceValueDisplay>
                    <Type>Display</Type>
                    <Content><fmt:formatNumber value="${ValueObject10}"  maxFractionDigits="0"/>&#160;<mba:out name="CURRENCY" object="cache"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="180" Y="-10" Width="100" Height="60"/>
                </SuccessPage_ReferenceValueDisplay>
                
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="50" Width="320" Height="2" />
    			</seperator>
                
                
                
                               
                
                <HoldingDetails>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>View Holding Detail</Value>
                    <Style>10.2.1_SuccessPage_OK_ButtonStyle</Style>
                    <ImgSrc>logout_plain.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="90" Y="60" Width="120" Height="30" />
                </HoldingDetails>
                
            </Column1>
        </Canvas>
    </SuccessPageForm_GenericView>
    
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
</iPhone_ViewHoldingSummary>