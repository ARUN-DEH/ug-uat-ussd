<%@ include file="CommonInclude.jsp" %>
<DeLinkCreditCard>
    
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
        <Target Action="Logout">iPhone_LoginTabRq.xml</Target>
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
        <Content>De-Link Credit Card</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    <mba:favorite/>
    
    <mba:Help/>
     <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>     
    <Link_Credit_Card_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="0" Width="300" height="300"/>
        <Canvas>
            <Frame X="10" Y="18" Width="300" Height="350"
            Style=""/>
            <Column1>
                
                <CARDNO>
                    <Type>Custom</Type>
                     <DataTypeName>Select Credit Card</DataTypeName>
                    <Data>
                        
            		<mba:forEach items="${ValueObject4}" var="accounts">
						<Content><mba:out value="${accounts.accId}" entity="CREDITCARDNO" /></Content>
						<Value><mba:out value="${accounts.accId}" />|<mba:out value="${accounts.accountIndex}" /></Value>
					</mba:forEach>
            		
                    </Data>
                    <Frame X="130" Y="45" Width="170" Height="30"/>
                </CARDNO>
                 
                <Mail_Address_Display>
                    <Type>Display</Type>
                    <Content>Remarks</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="5" Y="75" Width="200" Height="60"/>
                </Mail_Address_Display>
                
                <REMARKS>
                    <Type>Text</Type>
                    <Title></Title>
                    <Size><mba:out name="REMARKS_SIZE" object="cache" /></Size>
			<Value><mba:out name="REMARKS" object="cache" /></Value>
                    <Style>10.2.1_TransactionList_HeaderLabel_CCLink</Style>
                    <Frame X="130" Y="90" Width="170" Height="30"/>
                </REMARKS>
                
                
                     
                <Confirm>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Continue</Value>
                    <Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="130" Y="150" Width="60" Height="30"/>
                </Confirm>
                
            </Column1>
        </Canvas>
    </Link_Credit_Card_GenericView>
<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	


</DeLinkCreditCard>