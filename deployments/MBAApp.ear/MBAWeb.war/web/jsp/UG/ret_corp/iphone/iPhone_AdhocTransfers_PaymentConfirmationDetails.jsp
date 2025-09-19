<%@ include file="CommonInclude.jsp" %>

<iPhone_AdhocTransfers_PaymentConfirmationDetails>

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
        <Content>Adhoc Transfer</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <!--<DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
    </DashBoard_HelpButton >-->
    
    <mba:Help/>
    
    <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>
    
<!-- 
    <Stepimage>
        <Type>Image</Type>
        <ImgSrc>Step3.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_TransferStepOneImage</Style>
    </Stepimage>
-->
    <BeneficiaryDetailsdisplay>
        <Type>Display</Type>
        <Content>Payment Confirmation Details</Content>
        <Style>FMB_10.2.1_TransferDisplayLarge</Style>
    </BeneficiaryDetailsdisplay>
    
    
    <SearchTransactionsFormGenericView border="1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="9" Y="80" Width="300" Height="400"/>
        <Rec1>
            <Frame X="9" Y="80" Width="300" Height="400" Style=""/>
            <Column1>
                
                
                <FirstHeaderImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText></AltText>
                    <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
                    <Frame X="0" Y="0" Width="300" Height="310" />
                </FirstHeaderImage>
                
                <BankDisplay>
                    <Type>Display</Type>
                    <Content>Channel</Content>
                    <Style>FMB_10.2.1_TransferDisplayLarge</Style>
                    <Frame X="30" Y="3" Width="100" Height="30" />
                </BankDisplay>
                
                
                <ChannelDisplay>
                    <Type>Display</Type>
                    <Content>Address</Content>
                    <Style>FMB_10.2.1_TransferDisplayLarge</Style>
                    <Frame X="130" Y="3" Width="100" Height="30" />
                </ChannelDisplay>
                
                
                <NOTIFICATION_CHANNEL1>
                    <Type>Options</Type>
                    <Title></Title>
                    <Options>
                    		<Option>
								<Content>Select</Content>
								<Value>Select</Value>
								<Selected>1</Selected>
							</Option>
                        	<Option>
								<Content>SMS</Content>
								<Value>SMS</Value>
								<Selected></Selected>
							</Option>
							<Option>
								<Content>EMAIL</Content>
								<Value>Email</Value>
								<Selected></Selected>
							</Option>
							<Option>
								<Content>FAX</Content>
								<Value>Fax</Value>
								<Selected></Selected>
							</Option>
							
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder></Placeholder>
                    <Frame X="20" Y="-6" Width="80" Height="33" />                    
                </NOTIFICATION_CHANNEL1> 
                
                
                <NOTIFICATION_ADDRESS1>
                    <Type>Text</Type>
                    <Title></Title>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="120" Y="31" Width="160" Height="27" />
                </NOTIFICATION_ADDRESS1>
                
                <NOTIFICATION_CHANNEL2>
                    <Type>Options</Type>
                    <Title></Title>
                   <Options>
                    		<Option>
								<Content>Select</Content>
								<Value>Select</Value>
								<Selected>1</Selected>
							</Option>
                        	<Option>
								<Content>SMS</Content>
								<Value>SMS</Value>
								<Selected></Selected>
							</Option>
							<Option>
								<Content>EMAIL</Content>
								<Value>Email</Value>
								<Selected></Selected>
							</Option>
							<Option>
								<Content>FAX</Content>
								<Value>Fax</Value>
								<Selected></Selected>
							</Option>
							
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder></Placeholder>
                    <Frame X="20" Y="34" Width="80" Height="33" />                    
                </NOTIFICATION_CHANNEL2> 
                
                
                <NOTIFICATION_ADDRESS2>
                    <Type>Text</Type>
                    <Title></Title>
                   <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="120" Y="71" Width="160" Height="27" />
                </NOTIFICATION_ADDRESS2>  
                
                <NOTIFICATION_CHANNEL3>
                    <Type>Options</Type>
                    <Title></Title>
                    <Options>
                    	<Option>
								<Content>Select</Content>
								<Value>Select</Value>
								<Selected>1</Selected>
							</Option>
                        <Option>
								<Content>SMS</Content>
								<Value>SMS</Value>
								<Selected></Selected>
							</Option>
							<Option>
								<Content>EMAIL</Content>
								<Value>Email</Value>
								<Selected></Selected>
							</Option>
							<Option>
								<Content>FAX</Content>
								<Value>Fax</Value>
								<Selected></Selected>
							</Option>
							
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder></Placeholder>
                    <Frame X="20" Y="74" Width="80" Height="33" />                    
                </NOTIFICATION_CHANNEL3> 
                
                
                <NOTIFICATION_ADDRESS3>
                    <Type>Text</Type>
                    <Title></Title>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="120" Y="111" Width="160" Height="27" />
                </NOTIFICATION_ADDRESS3>  
                
                
                
                <NOTIFICATION_CHANNEL4>
                    <Type>Options</Type>
                    <Title></Title>
                    <Options>
                    		<Option>
								<Content>Select</Content>
								<Value>Select</Value>
								<Selected>1</Selected>
							</Option>
                       		 <Option>
								<Content>SMS</Content>
								<Value>SMS</Value>
								<Selected></Selected>
							</Option>
							<Option>
								<Content>EMAIL</Content>
								<Value>Email</Value>
								<Selected></Selected>
							</Option>
							<Option>
								<Content>FAX</Content>
								<Value>Fax</Value>
								<Selected></Selected>
							</Option>
							
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder>Select</Placeholder>
                    <Frame X="20" Y="114" Width="80" Height="33" />                    
                </NOTIFICATION_CHANNEL4> 
                
                
                <NOTIFICATION_ADDRESS4>
                    <Type>Text</Type>
                    <Title></Title>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="120" Y="151" Width="160" Height="27" />
                </NOTIFICATION_ADDRESS4>  
                
                
                <NOTIFICATION_CHANNEL5>
                    <Type>Options</Type>
                    <Title></Title>
                    <Options>
                    		<Option>
								<Content>Select</Content>
								<Value>Select</Value>
								<Selected>1</Selected>
							</Option>
                        	<Option>
								<Content>SMS</Content>
								<Value>SMS</Value>
								<Selected></Selected>
							</Option>
							<Option>
								<Content>EMAIL</Content>
								<Value>Email</Value>
								<Selected></Selected>
							</Option>
							<Option>
								<Content>FAX</Content>
								<Value>Fax</Value>
								<Selected></Selected>
							</Option>
							
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder>Select</Placeholder>
                    <Frame X="20" Y="154" Width="80" Height="33" />                    
                </NOTIFICATION_CHANNEL5> 
                
                
                <NOTIFICATION_ADDRESS5>
                    <Type>Text</Type>
                    <Title></Title>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="120" Y="191" Width="160" Height="27" />
                </NOTIFICATION_ADDRESS5>  
                
                <NOTIFICATION_CHANNEL6>
                    <Type>Options</Type>
                    <Title></Title>
                    <Options>
                    		<Option>
								<Content>Select</Content>
								<Value>Select</Value>
								<Selected>1</Selected>
							</Option>
                        	<Option>
								<Content>SMS</Content>
								<Value>SMS</Value>
								<Selected></Selected>
							</Option>
							<Option>
								<Content>EMAIL</Content>
								<Value>Email</Value>
								<Selected></Selected>
							</Option>
							<Option>
								<Content>FAX</Content>
								<Value>Fax</Value>
								<Selected></Selected>
							</Option>
							
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder>Select</Placeholder>
                    <Frame X="20" Y="194" Width="80" Height="33" />                    
                </NOTIFICATION_CHANNEL6> 
                
                
                <NOTIFICATION_ADDRESS6>
                    <Type>Text</Type>
                    <Title></Title>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="120" Y="231" Width="160" Height="27" />
                </NOTIFICATION_ADDRESS6>  
                
               <ContinueTransactionRq>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Continue</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Submit"></Target>
                   <Frame X="150" Y="270" Width="70" Height="27" />
                </ContinueTransactionRq>
               
                <CancelRq>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="Back">iPhone_TransactionMenu</Target>
                    <Frame X="75" Y="270" Width="70" Height="27" />
                </CancelRq>
           </Column1>
         </Rec1>
    </SearchTransactionsFormGenericView>
    
    <UserType>
    		<Type>HiddenDisplay</Type>
    		<Content><mba:out name="USER_TYPE" object="cache" scope="session"/></Content>
		</UserType>
   
    	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	
</iPhone_AdhocTransfers_PaymentConfirmationDetails>
