<%@ include file="CommonInclude.jsp" %>
<CreditCardPaymentSuccess>
	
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
        <Content>Credit Card Payment</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    
    <SuccessPage_SuccessMessagebackgroundDisplay>
        <Type>Image</Type>
        <ImgSrc>topstrip.png</ImgSrc>
        <AltText></AltText>
        <Style>10.2.1_SuccessPage_Message_ButtonStyle</Style>
     </SuccessPage_SuccessMessagebackgroundDisplay>

    <SuccessDisplay>
        <Type>Display</Type>
        <Content><mba:out name="EB_RESPONSE_MSG" object="cache"/></Content>
        <Style>10.2.1_SuccessPage_HeaderLabel1</Style>
    </SuccessDisplay>
    
                <NewTransferButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Make Another Payment</Value>
                    <Style>10.2.1_SuccessPage_MakeAnotherTransfer_ButtonStyle</Style>
                    <ImgSrc>make.png</ImgSrc>
                    <Target Action="New">CreditCardPaymentInitiation&amp;menuId=CCPY</Target>
                </NewTransferButton>

                <OkButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>OK</Value>
                    <Style>10.2.1_SuccessPage_OK_ButtonStyle2</Style>
                    <ImgSrc>logout_plain.png</ImgSrc>
                   <%-- <mba:choose>
						<mba:when test="${BUILD_TYPE eq 'OTP'}">
            		 	<Target Action="New">iPhone_UserHomeTabPage</Target>
           	 			</mba:when>
            			<mba:otherwise>
            		 	<Target Action="New">iPhone_UserHomeTabPagePWD</Target>
            			</mba:otherwise>
           	 		</mba:choose> --%>
           	 		 <Target Action="Back">iPhone_TransactionMenu</Target>
                </OkButton>

<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>


</CreditCardPaymentSuccess>