<%@ include file="CommonInclude.jsp" %>
<iPhone_CCSearchTxn>
    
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
    <mba:mbparam/>
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Search Transactions</Content>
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
    
    
     <SearchTransactionsFormGenericView border="1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="9" Y="100" Width="300" Height="150"/>
        <Rec1>
            <Frame X="9" Y="50" Width="300" Height="150" Style=""/>
            <Column1>
                
                <FirstHeaderImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText></AltText>
                    <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
                    <Frame X="0" Y="0" Width="300" Height="150" Style=""/>
                </FirstHeaderImage>
                <DateDisplay>
                    <Type>Display</Type>
                    <Content>Date:</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="10" Y="55" Width="100" Height="30" />
                    
                </DateDisplay>
                
                
                <TXN_FROM_DATE>
                    <Type>Date</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    
                    <Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
                    <Placeholder></Placeholder>
                    <Frame X="90" Y="60" Width="90" Height="30" />
                    <ValidationEnabled>False</ValidationEnabled>
                </TXN_FROM_DATE>
                
                <TXN_TO_DATE>
                    <Type>Date</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
                    <Placeholder></Placeholder>
                    <Frame X="190" Y="60" Width="90" Height="30" />
                    <ValidationEnabled>False</ValidationEnabled>
                </TXN_TO_DATE>
                
                <CancelButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="Back">iPhone_AccountHome</Target>
                    <Frame X="110" Y="100" Width="65" Height="27" />
                </CancelButton>
                
                <iPhone_SubmitCCRq>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Go</Value>
                    <Style>FMB_10.2.1_SearchTransactions_GoButton</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                     <Frame X="180" Y="100" Width="55" Height="27" />
                </iPhone_SubmitCCRq>
                
            </Column1>
            
            
        </Rec1>
    </SearchTransactionsFormGenericView>
   
	<CREDIT_ACCOUNT>
		<Type>Custom</Type>
			<DataTypeName>Select Account</DataTypeName>
			<Data>
			<mba:forEach items="${ValueObject4}" var="ccSummary" varStatus="position">
				<AccountNo><mba:out value="${ccSummary.cardNo}" entity="CREDITCARDNO"/></AccountNo>
				<URL>${position.index}</URL>
			</mba:forEach>
			</Data>
	</CREDIT_ACCOUNT>

	<USER_DATE_FORMAT>
        <Type>Custom</Type> 
            <DataTypeName><mba:out name="USER_DATE_FORMAT" object="cache" scope="session"/></DataTypeName> 
            <Data> 
            <ApplicableRootTag>TXN_FROM_DATE</ApplicableRootTag>
            <ApplicableRootTag>TXN_TO_DATE</ApplicableRootTag>           
        </Data>
    </USER_DATE_FORMAT>

<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>    

</iPhone_CCSearchTxn>