<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="cache"></mba:set>
<iPhone_IMPS_DeReg_Success>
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
        <Content>Deregister MMID</Content>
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
     <SuccessDisplay>
        <Type>Display</Type>
        <Content>MMID is successfully Deregistered </Content>
        <Style>10.2.1_SuccessPage_HeaderLabel1</Style>
       
    </SuccessDisplay>
   
    
    <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="90" Width="300" height="105"/>
        <Canvas>
            <Frame X="10" Y="90" Width="300" Height="105" 
                  Style=""/>
            <Column1>
                
                <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>box_314x81.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
                    <Frame X="0" Y="0" Width="300" Height="105" />
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>  
              
                <SuccessPage_AccountDisplay>
                    <Type>Display</Type>
                    <Content>Account No.</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="-15" Width="200" Height="60"/>
                </SuccessPage_AccountDisplay>
<mba:set var="acct" value="${cm.cache['AcctID']}"/>
                <AccountNoDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${cm.cache['AcctID']}" entity="ACCOUNTID"/></Content>
                     <!--Content>${fn:maskAccount(acct)}</Content-->
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                   <Frame X="150" Y="-15" Width="200" Height="60"/>
                </AccountNoDisplay>
 				<OkRq>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Ok</Value>
                    <Style>10.2.1_SuccessPage_OK_ButtonStyle</Style>
                    <ImgSrc>logout_plain.png</ImgSrc>
                    <Target Action="Back">iPhone_TransactionMenu</Target>
                    <Frame X="120" Y="65" Width="60" Height="30" />
                </OkRq>

          </Column1>
            </Canvas>
        </SuccessPageForm_GenericView>
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

</iPhone_IMPS_DeReg_Success>