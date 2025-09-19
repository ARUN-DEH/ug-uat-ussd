<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="mba"  uri="/mba.tld"  %>
<%@ page buffer="128kb" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<IMPSBENFFundsTransferSuccess>
    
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
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Account Statement</Content>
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

    <SuccessPage_SuccessMessagebackgroundDisplay>
        <Type>Image</Type>
        <ImgSrc>topstrip.png</ImgSrc>
        <AltText></AltText>
        <Style>10.2.1_SuccessPage_Message_ButtonStyle</Style>
     </SuccessPage_SuccessMessagebackgroundDisplay>
<mba:choose>
<mba:when test="${cm.cache['TransactionDetails'].npciTxnResponseCode eq '91'}">
<SuccessDisplay>
        <Type>Display</Type>
        <Content>Your Transaction is under processing</Content>
        <Frame X="15" Y="30" Width="200" Height="60"/>
        <Style>10.2.1_SuccessPage_HeaderLabelThree</Style>
</SuccessDisplay>
<SuccessDisplay>
        <Type>Display</Type>
        <Content>Reference #:<mba:out value="${cm.cache['TransactionDetails'].impsTxnRefNo}"/></Content>
        <Frame X="15" Y="50" Width="200" Height="60"/>
        <Style>10.2.1_SuccessPage_HeaderLabelTwo</Style>
</SuccessDisplay>
</mba:when>
<mba:otherwise>
<mba:choose>
<mba:when test="${cm.cache['EB_MESSAGE'] eq 'null' or cm.cache['EB_MESSAGE'] eq null}">
<SuccessDisplay>
        <Type>Display</Type>
        <Content>Your Transaction is completed successfully</Content>
        <Frame X="15" Y="30" Width="200" Height="60"/>
        <Style>10.2.1_SuccessPage_HeaderLabelThree</Style>
</SuccessDisplay>
 				<SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Reference #: <mba:out value="${cm.cache['TransactionDetails'].impsTxnRefNo }"/></Content>
                    <Style>10.2.1_SuccessPage_HeaderLabelTwo</Style>
                    <Frame X="15" Y="50" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
</mba:when>

<mba:otherwise>
<SuccessDisplay>
        <Type>Display</Type>
        <Content><mba:out value="${cm.cache['EB_MESSAGE']}"/></Content>
        <Frame X="15" Y="50" Width="200" Height="60"/>
        <Style>10.2.1_SuccessPage_HeaderLabel_withouttick</Style>
</SuccessDisplay>
</mba:otherwise>

</mba:choose>
</mba:otherwise>
</mba:choose>
    
                <NewTransferButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Make Another Transfer</Value>
                    <Style>10.2.1_SuccessPage_MakeAnotherTransfer_ButtonStyle</Style>
                    <ImgSrc>make.png</ImgSrc>
                    <Target Action="New">iPhone_IMPSTransferInitiate&amp;menuId=IMPSFT</Target>
                </NewTransferButton>
                                                                                      
        
                <SuccessPage_StopButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>OK</Value>
                    <Style>10.2.1_SuccessPage_OK_ButtonStyle2</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="Back">iPhone_TransactionMenu</Target>
                </SuccessPage_StopButton>


  			<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
 
</IMPSBENFFundsTransferSuccess>