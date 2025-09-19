<%@ include file="CommonInclude.jsp" %>
<iPhone_Demat_TransactionStatusInputRq>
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
    
    <mba:mbparam />
    
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Transaction status</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <mba:Help/>
    
    <!--<DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
    </DashBoard_HelpButton >-->
    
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
        <Mode View="GenericView" X="9" Y="50" Width="300" Height="275"/>
        <Rec1>
            <Frame X="9" Y="50" Width="300" Height="275" Style=""/>
            <Column1>
                
                
                <FirstHeaderImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText></AltText>
                    <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
                    <Frame X="0" Y="0" Width="300" Height="130" />
                </FirstHeaderImage>
                
                
                
                
                
                <CurrecnyDisplay>
                    <Type>Display</Type>
                    <Content>Instruction Type:</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="10" Y="10" Width="100" Height="30" />
                </CurrecnyDisplay>
                
                
                <InstType>
                    <Type>Options</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Options>
                       
                        <mba:forEach items="${ValueObject1}" var="instType" >
						<Option>
							<Content><mba:out value="${instType.description}"/></Content>
							<Value><mba:out value="${instType.code}"/></Value>
							<Selected>0</Selected>
						</Option>
						</mba:forEach>
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="102" Y="-28" Width="190" Height="35" />
                </InstType>
                
                <DateDisplay>
                    <Type>Display</Type>
                    <Content>Date range:</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="10" Y="45" Width="100" Height="30" />
                    
                </DateDisplay>
                
                <FROMDATE>
                    <Type>Date</Type>
                    <Title></Title>
                    <DefDay></DefDay>
                    <DefMonth></DefMonth>
                    <DefYear></DefYear>
                    <Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
                    <Placeholder></Placeholder>
                    <Frame X="102" Y="47" Width="90" Height="27" />
                </FROMDATE>
                
                <TODATE>
                    <Type>Date</Type>
                    <Title></Title>
                    <DefDay> </DefDay>
                    <DefMonth> </DefMonth>
                    <DefYear></DefYear>
                    <Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
                    <Placeholder></Placeholder>
                    <Frame X="200" Y="47" Width="90" Height="27" />
                </TODATE>
                
                
                
                
                <getStatus>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Get status</Value>
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="150" Y="85" Width="70" Height="30" />
                    
                </getStatus>
                    
                <Cancel>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="Submit">iPhone_AccountHome</Target>
                    <Frame X="75" Y="85" Width="70" Height="30" />
                </Cancel>
              
            </Column1>
  
        </Rec1>
    </SearchTransactionsFormGenericView>
 <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

    
</iPhone_Demat_TransactionStatusInputRq>