<%@ include file="CommonInclude.jsp" %>
<LinkCreditCard>    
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
        <Content>Link Credit Card</Content>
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
        <Mode View="GenericView" X="5" Y="0" Width="300" Height="70"/>
        <Canvas>
            <Frame X="10" Y="20" Width="300" Height="70"
            Style=""/>
            <Column1>

                <Card_No_Display>
                    <Type>Display</Type>
                    <Content>Card No.</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="20" Width="150" Height="60"/>
                </Card_No_Display>
                
                <CARDNO>
                    <Type>Number</Type>
                    <Title></Title>
                    <Rqd>True</Rqd>
                    <Size><mba:out name="CARDNO_SIZE" object="cache" /></Size>
					<Value><mba:out name="CARDNO" object="cache" /></Value>
                    <Style>10.2.1_TransactionList_HeaderLabel_CCLink</Style>
                    <Frame X="150" Y="35" Width="150" Height="30"/>
                </CARDNO>
             
                </Column1>
			        </Canvas>
			    </Link_Credit_Card_GenericView>
               <Mail_Address_Display>
                    <Type>Display</Type>
                    <Content>Mailing Address</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="70" Width="150" Height="60"/>
                </Mail_Address_Display>
                
           	<MADDR>
                    <Type>TextArea</Type>
                    <Title></Title>
                    <Size>120</Size>
                    <Style>TextArea_RMMails_Operative</Style>
                    <Frame X="150" Y="130" Width="10" Height="5"/> 
                    <TRows>5</TRows>
					<TCols>30</TCols>	
		</MADDR>	
				        
                <Confirm>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Continue</Value>
                    <Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="130" Y="150" Width="60" Height="30"/>
                </Confirm>  
<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	

</LinkCreditCard>