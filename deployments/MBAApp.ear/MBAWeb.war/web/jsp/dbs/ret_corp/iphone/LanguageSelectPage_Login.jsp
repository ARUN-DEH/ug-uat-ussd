<%@ include file="CommonInclude.jsp"%>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<LanguageSelectPage_Login>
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
        <Content>Language Select</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
          
    <mba:Help/>
		
		
		<mba:set var="bankDetails" value="${cm.cache['BANKID_LANGUAGES']}"/>
	<mba:set var="bankID" value="${cm.cache['BANK_IDX']}"/>
	<mba:set var="loginType" value="${cm.cache['LOGIN_TYPE']}"/>
	
	<Lanaguage_BankSelect>
		<Type>Custom</Type>
		<Data>
			<mba:forEach items="${bankDetails}" var="bankDetails" varStatus="rowCounter">
			   <Content><mba:out value="${bankDetails.value.bankName}"/>$(
			   		<mba:forEach items="${bankDetails.value.langArray}" var="langDetails" varStatus="position">
			   			<mba:out value="${langDetails.languageName}"/>(<mba:out value="${langDetails.languageCode}"/>)
			   			<mba:if test="${loginType eq 'Pwd'}"> 
			   			$-iPhone_LoginTabRqUserPwd.xml&amp;BANK_ID=${bankDetails.key}&amp;LANGUAGE_ID=${langDetails.languageCode},
			   			</mba:if>
			   			<mba:if test="${loginType eq 'OTP_Retail'}"> 
			   			$-iPhone_LoginTabRq.xml&amp;BANK_ID=${bankDetails.key}&amp;LANGUAGE_ID=${langDetails.languageCode},
			   			</mba:if>
			   			<mba:if test="${loginType eq 'OTP_Corp'}"> 
			   			$-iPhone_CorpLoginTabRq.xml&amp;BANK_ID=${bankDetails.key}&amp;LANGUAGE_ID=${langDetails.languageCode},
			   			</mba:if>
			   			
			   		</mba:forEach>
			   		$)</Content>
			</mba:forEach>
		</Data>
	</Lanaguage_BankSelect>
	
		
	<mba:set var="loginType" value="${cm.cache['LOGIN_TYPE']}"/>
	<TARGET>
		<Type>HiddenDisplay</Type>
			<mba:if test="${loginType eq 'Pwd'}"> 
				<Content>iPhone_LoginTabRqUserPwd.xml</Content>
			</mba:if>
			<mba:if test="${loginType eq 'OTP_Retail'}"> 
				<Content>iPhone_LoginTabRq.xml</Content>
			</mba:if>
			<mba:if test="${loginType eq 'OTP_Corp'}"> 
				<Content>iPhone_CorpLoginTabRq.xml</Content>
			</mba:if>
     </TARGET>
               
      
</LanguageSelectPage_Login>