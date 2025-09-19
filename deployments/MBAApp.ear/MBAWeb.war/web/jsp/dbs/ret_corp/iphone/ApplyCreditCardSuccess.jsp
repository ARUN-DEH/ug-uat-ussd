<%@ include file="CommonInclude.jsp" %>
<ApplyCreditCardSuccess>
    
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
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
   
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Apply New Credit Card</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    
     
    <ApplyCreditCardSuccess_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="05" Width="300" height="300"/>
        <Canvas>
            <Frame X="10" Y="5" Width="300" Height="350"
            Style=""/>
            <Column1>

                <Response_Display>
                    <Type>Display</Type>
                    <Content><mba:out name="SUCCESS_MESSAGE" object="cache" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="25" Width="300" Height="60"/>
                </Response_Display>
                
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="90" Width="320" Height="1" />
                </seperator>
                              
                <Ok_Button>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>OK</Value>
                    <Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit">iPhone_ServiceRqs</Target>
                    <Frame X="130" Y="110" Width="60" Height="30"/>
                </Ok_Button>
                
            </Column1>
        </Canvas>
    </ApplyCreditCardSuccess_GenericView>
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>


</ApplyCreditCardSuccess>