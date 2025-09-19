<%@ include file="CommonInclude.jsp" %>
<iPhone_Demat_CompanyInputRq>
    
    <NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </NavigationHeader>
    
    
    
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
        <Content>ISIN Lookup</Content>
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
    
    
    <TwinLabelRedBGGenericView border="1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="10" Y="40" Width="300" Height="150"/>
        <Canvas>
            <Frame X="10" Y="50" Width="300" Height="150" Style=""/>
            <Column1>
                
                
                <FirstHeaderImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText></AltText>
                    <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
                    <Frame X="0" Y="0" Width="300" Height="100" />
                </FirstHeaderImage>
                
                
                <DateRangeDisplay>
                    <Type>Display</Type>
                    <Content>Company Name</Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="10" Y="10" Width="100" Height="30" />
                </DateRangeDisplay>
                
                <Company>
                    <Type>Text</Type>
                    <Title></Title>
                    <Value></Value>
                    <Placeholder></Placeholder>
                    <Size></Size>
                    <Rqd>True</Rqd>
                    <Style></Style>
                    <Frame X="90" Y="10" Width="160" Height="30" />
                </Company>
                
                <ISINCancel>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>
                    <Style>FMB_10.2.1_ForgotPassword_CancelButtonThree</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="Submit">iPhone_AccountHome</Target>
                    <Frame X="90" Y="50" Width="75" Height="30" />
                </ISINCancel>
                
                <getISIN>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Get ISIN</Value>
                    <Style>FMB_10.2.1_ForgotPassword_CancelButton</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="180" Y="50" Width="75" Height="30" />
                </getISIN>
                  
            </Column1>
        </Canvas>
    </TwinLabelRedBGGenericView>
        
<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>

    
    
    
    
</iPhone_Demat_CompanyInputRq>

