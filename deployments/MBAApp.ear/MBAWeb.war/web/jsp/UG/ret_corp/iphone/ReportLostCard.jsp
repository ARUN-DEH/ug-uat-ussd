<%@ include file="CommonInclude.jsp" %>
<ReportLostCard>
    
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
        <Content>Report Lost Card</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
      <mba:favorite/>
   	<mba:Help/>
    
    
    <Link_Credit_Card_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="0" Width="300" height="700"/>
        <Canvas>
            <Frame X="10" Y="18" Width="300" Height="750"
            Style=""/>
            <Column1>
                                                
               <CARDNO>
					<Type>Custom</Type>
					<DataTypeName>Select Credit Card</DataTypeName>
						<Data>
							<mba:forEach items="${CREDIT_CARD_VO}" var="accounts" varStatus="position">
								<Content><mba:out value="${accounts.accId}" entity="CREDITCARDNO"/></Content>
								<Value><mba:out value="${position.index}"/></Value>
							</mba:forEach>
						</Data>
				</CARDNO>      
           
                                
                <Remarks_Display>
                    <Type>Display</Type>
                    <Content>Remarks</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="5" Y="70" Width="150" Height="60"/>
                </Remarks_Display>
                
                <REMARKS>
                    <Type>Text</Type>
                    <Title></Title>
                    <Style>10.2.1_TransactionList_HeaderLabel_CCLink</Style>
                    <Size><mba:out name="REMARKS_SIZE" object="cache" /></Size>           
                    <Frame X="130" Y="85" Width="160" Height="30"/>
                </REMARKS>
                                    
                                
                <ContinueRq>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Continue</Value>
                    <Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="130" Y="150" Width="60" Height="30"/>
                </ContinueRq>
                
            </Column1>
        </Canvas>
    </Link_Credit_Card_GenericView>
    
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
    
</ReportLostCard>