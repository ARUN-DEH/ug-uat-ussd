<%@ include file="CommonInclude.jsp" %>
<c:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
<c:set var="securityQueFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['SEC_QUE_FLAG']}" />
<SetSecurityQuestionSuccess>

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
    
    
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Set Security Questions</Content>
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
   
    
    <SuccessPage_SuccessMessagebackgroundDisplay>
        <Type>Image</Type>
        <ImgSrc>topstrip.png</ImgSrc>
        <AltText></AltText>
        <Style>10.2.1_SuccessPage_Message_ButtonStyle_MPIN</Style>
    </SuccessPage_SuccessMessagebackgroundDisplay>
       
    <SuccessDisplay>
        <Type>Display</Type>
        <Content>Answers of security questions set successfully</Content>
        <Style>10.2.1_SuccessPage_HeaderLabel1</Style>
        
    </SuccessDisplay>
 
     <mba:choose>
		<mba:when test="${securityQueFlag eq 'Q'}">
		<mba:choose>
		<mba:when test="${buildtype eq 'Pwd'}">
		 <LoginButtonIphonePwd>
        	<Type>Button</Type>
        	<DisplayType>Image</DisplayType>
       	 	<Value>Ok</Value>
        	<Style>10.2.1_SuccessPage_OkButton</Style>
       		<ImgSrc>cancel_normal.png</ImgSrc>
			<Target Action="Submit"></Target> 
    	</LoginButtonIphonePwd>
    	
    	</mba:when>
    	<mba:otherwise>
    		<LoginButtonIphone>
        	<Type>Button</Type>
        	<DisplayType>Image</DisplayType>
       	 	<Value>Ok</Value>
        	<Style>10.2.1_SuccessPage_OkButton</Style>
       		<ImgSrc>cancel_normal.png</ImgSrc>
			<Target Action="Submit"></Target> 
    		</LoginButtonIphone>
    	</mba:otherwise>  
    	</mba:choose>  	
</mba:when>	
	<mba:otherwise>
    <Ok_button>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Ok</Value>
        <Style>10.2.1_SuccessPage_OkButton</Style>
        <ImgSrc>cancel_normal.png</ImgSrc>
        <mba:choose>
		<mba:when test="${buildtype eq 'Pwd'}">
		<Target Action="Submit">iPhone_MorePageUserPwd</Target>
		</mba:when>
		<mba:otherwise>
		<Target Action="Submit">iPhone_MorePage</Target>
		</mba:otherwise>
		</mba:choose>
       
    </Ok_button>
    
	</mba:otherwise>
	</mba:choose>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>
	
	
</SetSecurityQuestionSuccess>

