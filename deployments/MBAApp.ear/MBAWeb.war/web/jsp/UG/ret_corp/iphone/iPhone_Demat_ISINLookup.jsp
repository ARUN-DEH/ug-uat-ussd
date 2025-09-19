<%@ include file="CommonInclude.jsp" %>
<iPhone_Demat_ISINLookupRq>
    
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
    
    
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Holding Enquiry</Content>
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
                    <Content>ISIN</Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="10" Y="10" Width="100" Height="30" />
                </DateRangeDisplay>
                
                <ISININPUT>
                    <Type>Text</Type>
                    <Title></Title>
                    <Value><mba:out name="ISININPUTLK" object="cache"/></Value>
                    <Placeholder></Placeholder>
                    <Size></Size>                    
                    <Style></Style>
                    <Frame X="60" Y="10" Width="160" Height="30" />
                </ISININPUT>
                
                
                <submitISIN>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Go</Value>
                    <Style>10.2.1_ContactUsPhoneNumber</Style>
                    <ImgSrc>logout_plain.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="230" Y="10" Width="50" Height="30" />
                </submitISIN>
                
                
                <ISINLookUpButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>ISIN Lookup</Value>
                    <Style>10.2.1_ContactUsPhoneNumber</Style>
                    <ImgSrc>logout_plain.png</ImgSrc>
                    <Target Action="New">iPhone_Demat_GetCompanyInput</Target>
                    <Frame X="100" Y="50" Width="100" Height="30" />
                </ISINLookUpButton>
                            
                
                
                
                
            </Column1>
        </Canvas>
    </TwinLabelRedBGGenericView>
    
<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam />

</iPhone_Demat_ISINLookupRq>

