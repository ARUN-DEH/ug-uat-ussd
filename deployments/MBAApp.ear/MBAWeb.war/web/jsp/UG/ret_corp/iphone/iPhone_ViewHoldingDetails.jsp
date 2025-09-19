<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fmt"  uri="http://java.sun.com/jsp/jstl/fmt"  %>
<%@ taglib uri="/mbafns.tld" prefix="fn" %>
<fmt:setLocale value="${fn:getLangId(requestScope['UI_CACHE_MANAGER'])}"/>
<iPhone_ViewHoldingDetails>
    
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
        <Content>View Holding</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <mba:Help/>
    
    
    <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>
    
    
    
    
    
    
    <TransactionList_Description>
        <Type>Image</Type>
        <ImgSrc>recent_trans.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_Accounts_TransactionList_RecentImageFive</Style>
    </TransactionList_Description>
    
    <TransactionList_Date>
        <Type>Display</Type>
        <Content>Holding Description</Content>
        <Style>FMB_10.2.1_Accounts_TransactionList_RecentDisplay_BlackTwo</Style>
    </TransactionList_Date>
    
    <TransactionList_Description>
        <Type>Display</Type>
        <Content>Script Name</Content>
        <Style>FMB_10.2.1_Accounts_TransactionList_DescriptionDisplayFour</Style>
    </TransactionList_Description>
    
    <TransactionList_CrDr>
        <Type>Display</Type>
        <Content>Quantity</Content>
        <Style>FMB_10.2.1_Accounts_TransactionList_CrDrDisplayFour</Style>
    </TransactionList_CrDr>
    
    <TransactionList_CrDr>
        <Type>Display</Type>
        <Content>Market Price</Content>
        <Style>FMB_10.2.1_Accounts_TransactionList_CrDrDisplayFive</Style>
    </TransactionList_CrDr>
    
    <TransactionList_AmountDisplay>
        <Type>Display</Type>
        <Content>Market Value</Content>
        <Style>FMB_10.2.1_Demat_AmountDisplayTwo</Style>
    </TransactionList_AmountDisplay>
    
    <TransactionList_MainTable border="0.1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericViewInTable" X="4" Y="80" Width="312" Height="220"/>
        
        <mba:forEach items="${ValueObject6}" var="holdingDetails" >
        <Rec1>
            <Frame X="0" Y="0" Width="312" Height="24" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" TargetURL=""/>
            <Column1>
                
                <TransactionList_Date>
                    <Type>Display</Type>
                    <Content><mba:out value="${holdingDetails.description}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="10" Y="-1" Width="100" Height="27"/>
                </TransactionList_Date>
                
                <TransactionList_Description>
                    <Type>Display</Type>
                    <Content><mba:out value="${holdingDetails.scripName}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="65" Y="-1" Width="60" Height="27"/>
                </TransactionList_Description>
                
                <TransactionList_CrDr>
                    <Type>Display</Type>
                    <Content><fmt:formatNumber value="${holdingDetails.qty}"  maxFractionDigits="0"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="120" Y="-1" Width="100" Height="27"/>
                </TransactionList_CrDr>
                
                <TransactionList_CrDr>
                    <Type>Display</Type>
                    <Content><mba:out value="${holdingDetails.mktPrice}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="180" Y="-1" Width="100" Height="27"/>
                </TransactionList_CrDr>
                
                <TransactionList_Amount>
                    <Type>Display</Type>
                    <Content><mba:out value="${holdingDetails.mktValue}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="245" Y="-1" Width="100" Height="27"/>
                </TransactionList_Amount>
                
                
                
                
            </Column1>
        </Rec1>
        </mba:forEach>
        
        <Rec1>
            <Frame X="0" Y="0" Width="312" Height="50" Style="" TargetURL=""/>
            <Column1>
                
                
                <BackButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Ok</Value>
                    <Style>10.2.1_ContactUsPhoneNumber</Style>
                    <ImgSrc>logout_plain.png</ImgSrc>
                    <Target Action="Submit">iPhone_AccountHome</Target>
                    <Frame X="120" Y="7" Width="50" Height="30" />
                </BackButton>
                
                
                
            </Column1>
        </Rec1>
        
        
        
        
        
    </TransactionList_MainTable>
    
    
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
    
    
</iPhone_ViewHoldingDetails>

