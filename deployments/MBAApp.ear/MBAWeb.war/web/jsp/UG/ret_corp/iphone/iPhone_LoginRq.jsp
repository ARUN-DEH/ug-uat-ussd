<%@ include file="CommonInclude.jsp" %>

<iPhone_LoginRq>
    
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
        <Target Action="Cancel">iPhone_LoginSelect</Target>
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
        <Content>Welcome to Finacle Mobile Banking</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <mba:Help />
    
    <TwinLabelRedBGGenericView border="1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="0" Y="50" Width="300" Height="200"/>
        <Canvas>
            <Frame X="10" Y="35" Width="300" Height="230" Style=""/>
            <Column1>
                
                
                <BackgroundButton>
                    <Type>Image</Type>
                    <ImgSrc>bg_login.png</ImgSrc>
                    <AltText></AltText>
                    <Style>FMB_10.2.1_LoginPage_BackgroundImage</Style>
                    <Frame X="0" Y="0" Width="300" Height="202" />
                </BackgroundButton>
                
                <DateRangeDisplay>
                    <Type>Display</Type>
                    <Content>Username</Content>
                    <Style>FMB_10.2.1_LoginPage_GenericViewDisplay</Style>
                    <Frame X="33" Y="0" Width="100" Height="30" />
                </DateRangeDisplay>
                
                <CorpId>
                    <Type>Text</Type>
                    <Title></Title>
                    <Value></Value>
                    <Placeholder></Placeholder>
                    <Size></Size>
                    <Rqd>True</Rqd>
                    <Style></Style>
                    <Frame X="27" Y="27" Width="185" Height="33" />
                </CorpId>
                
                <login_MPIN>
                    <Type>Display</Type>
                    <Content>MPin</Content>
                    <Style>FMB_10.2.1_LoginPage_GenericViewDisplay</Style>
                    <Frame X="33" Y="63" Width="90" Height="30" />
                </login_MPIN>
                                
                <__AUTHENTICATE__>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Go</Value>                      
                    <Style>FMB_10.2.1_LoginPage_GoButton</Style>
                    <ImgSrc>goNormal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="230" Y="90" Width="50" Height="32" />
                </__AUTHENTICATE__>
                
                <Rem_UserId>
					<Type>CheckBox</Type>
					<Options>
						<Option>
						     <Content></Content>
						     <Value>Y</Value>
						 </Option>
					</Options>
					<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					<Frame X="27" Y="120" Width="35" Height="30" />
				</Rem_UserId>
				<RemUserIDLabel>
					<Type>Display</Type>
					<Content>Remember Username</Content>
					<Style>FMB_10.2.1_LoginPage_GenericViewDisplay</Style>
					<Frame X="50" Y="123" Width="125" Height="30" />
		</RemUserIDLabel>
		
                <ForgotMPIN>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Forgot MPIN</Value>                      
                    <Style>FMB_10.2.1_LoginPage_ResetMPINButton</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    
                    <Frame X="20" Y="152" Width="80" Height="30" />
                    <Target Action="New">iPhone_ForgotMPIN.xml</Target>
                </ForgotMPIN>
                
                <ActivateButtonClicked>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Forgot Password</Value>                      
                    <Style>FMB_10.2.1_LoginPage_ResetMPINButton</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    <Frame X="110" Y="152" Width="80" Height="30" />
                    <Target Action="New">iPhone_ForgotPassword.xml</Target>
                </ActivateButtonClicked>
                
                 <ActivateButtonClicked>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Activate</Value>                      
                    <Style>FMB_10.2.1_LoginPage_ResetMPINButton</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    <Frame X="200" Y="152" Width="100" Height="30" />
                    <Target Action="New">iPhone_ActivationTabRq.xml</Target>
                </ActivateButtonClicked>
                
            </Column1>
        </Canvas>
    </TwinLabelRedBGGenericView>
    
    
    <OTP>
        <Type>Password</Type>
        <Title></Title>
        <Value></Value>
        <Placeholder></Placeholder>
        <Size></Size>
       <Rqd>True</Rqd>
        <Style>FMB_10.2.1_LoginPage_GenericViewPassword</Style>
    </OTP>
    
    
    
      <!--<PendingApprovalTable border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericViewInTable" X="0" Y="230" Width="320" Height="155"/>
        <Rec1>
            <Frame X="0" Y="0" Width="320" Height="38" Style="" TargetURL=""/>
            <Column1>
                <FirstHeaderImage>
                    <Type>Image</Type>
                    <ImgSrc>banking.png</ImgSrc>
                    <AltText></AltText>
                    <Style>FMB_10.2.1_LoginPage_FirstHeader</Style>
                    <Frame X="0" Y="0" Width="320" Height="38"/>
                </FirstHeaderImage>
                
                
                <BeneficiaryId>
                    <Type>Display</Type>
                    <Content>About Banking</Content>
                    <Style>FMB_10.2.1_LoginPage_GenericViewInTableFontDisplay</Style>
                    <Frame X="70" Y="4" Width="100" Height="30"/>
                </BeneficiaryId>
                
                <FirstHeaderImage>
                    <Type>Image</Type>
                    <ImgSrc>arrow.png</ImgSrc>
                    <AltText></AltText>
                    <Style>FMB_10.2.1_LoginPage_FirstHeader</Style>
                    <Frame X="280" Y="13" Width="7" Height="10"/>
                </FirstHeaderImage>
                
                
            </Column1>
        </Rec1>
        
        <Rec1>
            <Frame X="0" Y="0" Width="320" Height="38" Style="FB_PendingApprovalHeaderFrameStyle" TargetURL=""/>
            <Column1>
                <FirstHeaderImage>
                    <Type>Image</Type>
                    <ImgSrc>security.png</ImgSrc>
                    <AltText></AltText>
                    <Style>FMB_10.2.1_LoginPage_FirstHeader</Style>
                    <Frame X="0" Y="0" Width="320" Height="38"/>
                </FirstHeaderImage>
                
                
                <BeneficiaryId>
                    <Type>Display</Type>
                    <Content>Activate Mobitoken</Content>
                    <Style>FMB_10.2.1_LoginPage_GenericViewInTableFontDisplay</Style>
                    <Frame X="70" Y="4" Width="150" Height="30"/>
                </BeneficiaryId>
                
                <FirstHeaderImage>
                    <Type>Image</Type>
                    <ImgSrc>arrow.png</ImgSrc>
                    <AltText></AltText>
                    <Style>FMB_10.2.1_LoginPage_FirstHeader</Style>
                    <Frame X="280" Y="13" Width="7" Height="10"/>
                </FirstHeaderImage>
            </Column1>
        </Rec1>
        
        
        
        <Rec1>
            <Frame X="0" Y="0" Width="320" Height="38" Style="FB_PendingApprovalHeaderFrameStyle" TargetURL=""/>
            <Column1>
                <FirstHeaderImage>
                    <Type>Image</Type>
                    <ImgSrc>tools.png</ImgSrc>
                    <AltText></AltText>
                    <Style>FMB_10.2.1_LoginPage_FirstHeader</Style>
                    <Frame X="0" Y="0" Width="320" Height="38"/>
                </FirstHeaderImage>
                
                
                <BeneficiaryId>
                    <Type>Display</Type>
                    <Content>Tools</Content>
                    <Style>FMB_10.2.1_LoginPage_GenericViewInTableFontDisplay</Style>
                    <Frame X="70" Y="4" Width="100" Height="30"/>
                </BeneficiaryId>
                
                <FirstHeaderImage>
                    <Type>Image</Type>
                    <ImgSrc>arrow.png</ImgSrc>
                    <AltText></AltText>
                    <Style>FMB_10.2.1_LoginPage_FirstHeader</Style>
                    <Frame X="280" Y="13" Width="7" Height="10"/>
                </FirstHeaderImage>
            </Column1>
        </Rec1>
        
        
        <Rec1>
            <Frame X="0" Y="0" Width="320" Height="38" Style="FB_PendingApprovalHeaderFrameStyle" TargetURL=""/>
            <Column1>
                <FirstHeaderImage>
                    <Type>Image</Type>
                    <ImgSrc>feedback.png</ImgSrc>
                    <AltText></AltText>
                    <Style>FMB_10.2.1_LoginPage_FirstHeader</Style>
                    <Frame X="0" Y="0" Width="320" Height="38"/>
                </FirstHeaderImage>
                
                
                <BeneficiaryId>
                    <Type>Display</Type>
                    <Content>Give Feedback</Content>
                    <Style>FMB_10.2.1_LoginPage_GenericViewInTableFontDisplay</Style>
                    <Frame X="70" Y="4" Width="200" Height="30"/>
                </BeneficiaryId>
                
                <FirstHeaderImage>
                    <Type>Image</Type>
                    <ImgSrc>arrow.png</ImgSrc>
                    <AltText></AltText>
                    <Style>FMB_10.2.1_LoginPage_FirstHeader</Style>
                    <Frame X="280" Y="13" Width="7" Height="10"/>
                </FirstHeaderImage>
            </Column1>
        </Rec1>
        
    </PendingApprovalTable>
    
    -->
    <TermandConditionAccepted>
        <Type>Custom</Type> 
		<DataTypeName>AccountOne</DataTypeName> 
		<Data> 
            <AvailableBalance></AvailableBalance>
        </Data> 
        
    </TermandConditionAccepted>

    <USER_TYPE>
		<Type>HiddenDisplay</Type>
		<Content>1</Content>
	</USER_TYPE>
	
	<Language>
		<Type>HiddenDisplay</Type>
		<Content>en</Content>
	</Language>
	
	<AUTHENTICATION_REQUEST>
		<Type>HiddenDisplay</Type>
		<Content>True</Content>
	</AUTHENTICATION_REQUEST>
    
</iPhone_LoginRq>