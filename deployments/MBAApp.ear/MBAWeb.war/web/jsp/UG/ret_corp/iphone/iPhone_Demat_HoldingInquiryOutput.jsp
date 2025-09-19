<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fmt"  uri="http://java.sun.com/jsp/jstl/fmt"  %>
<%@ taglib uri="/mbafns.tld" prefix="fn" %>
<fmt:setLocale value="${fn:getLangId(requestScope['UI_CACHE_MANAGER'])}"/>
<iPhone_Demat_HoldingInquiryOutputRq>
    
    <NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </NavigationHeader> 
    
         
     
      <BackButton>
        <Type>Button</Type>
        <DisplayType>NavigationButton</DisplayType>
        <Alignment>Left</Alignment> 
        <Title>Back</Title>
        <ImgSrc>back.png</ImgSrc>
        <Target Action="Cancel"></Target>
        <Style>10.2.1_LogoutButtonStyle_Back</Style>
    </BackButton>
     
      <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
<mba:mbparam/> 
       
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Holding Enquiry</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
      
           
     <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>
    
    <Demat_ISINLookupUrl>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>search.png</ImgSrc>
        <Target Action="Submit"></Target>
    </Demat_ISINLookupUrl>
    
             
               
    <TransactionList_Description>
        <Type>Image</Type>
        <ImgSrc>recent_trans.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_Accounts_SeachTransaction_HeaderTwo</Style>
    </TransactionList_Description>
    
    <TransactionList_Date>
                <Type>Display</Type>
                <Content>ISIN</Content>
                <Style>FMB_10.2.1_Accounts_TransactionList_RecentDisplay_Black</Style>
    </TransactionList_Date>
    
    <TransactionList_Description>
                <Type>Display</Type>
                <Content>Company Name</Content>
                <Style>FMB_10.2.1_Accounts_TransactionList_DescriptionDisplayThree</Style>
    </TransactionList_Description>
    
       
    <TransactionList_Amount>
                <Type>Display</Type>
                <Content>Quantity</Content>
                <Style>FMB_10.2.1_Accounts_TransactionList_AmountDisplay</Style>
    </TransactionList_Amount>
       
                
    <TransactionList_MainTable border="0.1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericViewInTable" X="4" Y="56" Width="312" Height="300"/>
         <mba:forEach items="${HOLDING_DETAILS}" var="holdingDetails">
        <Rec1>
            <Frame X="0" Y="0" Width="312" Height="24" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" TargetURL="iPhone_Demat_CompanyOutputRq&amp;ISININPUTLK=${holdingDetails.isin}"/>
            <Column1>
                                            
                <ISIN>
                    <Type>Display</Type>
                    <Content><mba:out value="${holdingDetails.isin}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="10" Y="-1" Width="100" Height="27" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" TargetURL="iPhone_Demat_CompanyOutputRq&amp;ISININPUTLK=${holdingDetails.isin}"/>
                </ISIN>
                
                <CompanyName>
                    <Type>Display</Type>
                    <Content><mba:out value="${holdingDetails.description}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="110" Y="-1" Width="90" Height="27" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" TargetURL="iPhone_Demat_CompanyOutputRq&amp;ISININPUTLK=${holdingDetails.isin}"/>
                </CompanyName>
                
                             
                <Quantity>
                    <Type>Display</Type>
                    <Content><fmt:formatNumber value="${holdingDetails.qty}"  maxFractionDigits="0"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="225" Y="-1" Width="100" Height="27" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" TargetURL="iPhone_Demat_CompanyOutputRq&amp;ISININPUTLK=${holdingDetails.isin}"/>
                </Quantity>
                
               
                
                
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
         
</iPhone_Demat_HoldingInquiryOutputRq>

