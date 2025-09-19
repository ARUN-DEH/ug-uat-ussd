<%@ include file="CommonInclude.jsp"%>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<LanguageSelectPage>
	<Request1_NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </Request1_NavigationHeader>   
    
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
    
	<mba:set var="bankDetails" value="${cm.cache['BANKID_LANGUAGES']}"/>
	<mba:set var="bankID" value="${cm.cache['BANK_IDX']}"/>
	
	
	<Lanaguage_BankSelect>
		<Type>Custom</Type>
		<Data>
			<mba:forEach items="${bankDetails}" var="bankDetails" varStatus="rowCounter">
			   <Content><mba:out value="${bankDetails.value.bankName}"/>$(
			   		<mba:forEach items="${bankDetails.value.langArray}" var="langDetails" varStatus="position">
			   			<mba:out value="${langDetails.languageName}"/>(<mba:out value="${langDetails.languageCode}"/>)$-iPhone_LoginSelect.xml&amp;BANK_ID=${bankDetails.key}&amp;LANGUAGE_ID=${langDetails.languageCode},
			   		</mba:forEach>
			   		$)</Content>
			</mba:forEach>
		</Data>
	</Lanaguage_BankSelect>
	
	
	
	
</LanguageSelectPage>