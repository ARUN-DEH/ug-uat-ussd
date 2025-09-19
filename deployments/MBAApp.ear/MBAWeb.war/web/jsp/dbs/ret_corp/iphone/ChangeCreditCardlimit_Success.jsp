<%@ include file="CommonInclude.jsp" %>
<ChangeCreditCardlimit_Success>
    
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
    
    
    <!-- Derrick
    <BackButton>
        <Type>Button</Type>
        <DisplayType>NavigationButton</DisplayType>
        <Alignment>Left</Alignment>
        <Title>Back</Title>
        <ImgSrc>back.png</ImgSrc>
        <Target Action="Cancel"></Target>
        <Style>10.2.1_LogoutButtonStyle_Back</Style>
    </BackButton>
     Derrick--> 
     
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
   
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Change Credit Card Limit</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    
   
    <OpenFixedDeposit_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="05" Width="300" height="300"/>
        <Canvas>
            <Frame X="10" Y="5" Width="300" Height="350"
            Style=""/>
            <Column1>

                <Success>
                    <Type>Display</Type>
                    <Content><mba:out name="SUCCESS_MESSAGE" object="cache"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="25" Width="290" Height="60"/>
                </Success>
                
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>Horizantal_line.png</ImgSrc>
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
    </OpenFixedDeposit_GenericView>


 <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
  <mba:mbparam/>
</ChangeCreditCardlimit_Success>