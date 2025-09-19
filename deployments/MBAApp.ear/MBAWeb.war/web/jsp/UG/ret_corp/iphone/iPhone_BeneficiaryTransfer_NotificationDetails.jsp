<%@ include file="CommonInclude.jsp" %>
<iPhone_BeneficiaryTransfer_NotificationDetails>
    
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
        <Content>Account Transfer</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
   <!-- <mba:Help/>-->
    
    <DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
    </DashBoard_HelpButton >
    
    <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton> 
    
    
        <BeneficiaryDetailsdisplay>
        <Type>Display</Type>
        <Content>Payment Confirmation Details:</Content>
        <Style>FMB_10.2.1_TransferDisplayLarge</Style>
    </BeneficiaryDetailsdisplay>
    
    
    <SearchTransactionsFormGenericView border="1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="9" Y="100" Width="300" Height="315"/>
        <Rec1>
            <Frame X="9" Y="60" Width="300" Height="315" Style=""/>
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
                
                <mba:set var="sms" value="SMS"></mba:set>
	   			<mba:set var="email" value="Email"></mba:set>
	   			<mba:set var="fax" value="FAX"></mba:set>
	   			<mba:set var="select" value="SELECT"></mba:set>
	   			<mba:set var="ycord" value="${-6}"></mba:set>
	   			<mba:set var="yaddcord" value="${31}"></mba:set>
				<mba:forEach items="${ValueObject7}" var="notification" varStatus="rowCounter" begin="0">
              	<NOTIFICATION_CHANNEL${rowCounter.index+1}>
                    <Type>Options</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Options>
                        <Option>
										<Content>Select</Content>
										<Value>Select</Value>
										<mba:choose>
				    					<mba:when test="${notification.notificationChannel eq select}">
				    						<Selected>1</Selected>	
				    					</mba:when>
				    					</mba:choose>
									</Option>
									<Option>
										<Content>SMS</Content>
										<Value>SMS</Value>
										<mba:choose>
				    					<mba:when test="${notification.notificationChannel eq sms}">
				    						<Selected>1</Selected>	
				    					</mba:when>
				    					</mba:choose>
									</Option>
									<Option>
										<Content>Email</Content>
										<Value>Email</Value>
										<mba:choose>
				    					<mba:when test="${notification.notificationChannel eq email}">
				    						<Selected>1</Selected>	
				    					</mba:when>
				    					</mba:choose>
									</Option>
									<Option>
										<Content>Fax</Content>
										<Value>Fax</Value>
										<mba:choose>
				    					<mba:when test="${notification.notificationChannel eq fax}">
				    						<Selected>1</Selected>	
				    					</mba:when>
				    					</mba:choose>
									</Option>
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder></Placeholder>
                    <Frame X="20" Y="${ycord}" Width="80" Height="33" />  
                     <mba:set var="ycord" value="${ycord+40}"></mba:set>                
             	</NOTIFICATION_CHANNEL${rowCounter.index+1}>
                
               <NOTIFICATION_ADDRESS${rowCounter.index+1}>
                    <Type>Text</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Size></Size>
                    <Value><mba:out value="${notification.notificationAddress}"/></Value>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="120" Y="${yaddcord}" Width="160" Height="27" />
                     <mba:set var="yaddcord" value="${yaddcord+40}"></mba:set>  
               </NOTIFICATION_ADDRESS${rowCounter.index+1}>
                
                </mba:forEach>
        
                <Continue>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Confirm</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Submit"></Target>
                   
                    <Frame X="150" Y="270" Width="70" Height="27" />
                </Continue>
                
                
                
                <CancelButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
					<!-- Fix for ticket 653207. Added page name for Back. On click of back, user should be navigated to Transfers Menu. -->
                    <Target Action="Back">iPhone_TransactionMenu</Target>
                 <!--   <Target Action="Back"></Target>-->
                     <Frame X="75" Y="270" Width="70" Height="27" />
                   <!--   <ShowAlertOnClick>Alert</ShowAlertOnClick>-->
                </CancelButton>
                
                
                
            </Column1>
            
            
        </Rec1>
    </SearchTransactionsFormGenericView>
    
    
    <Alert>
        <Type>Dialog</Type> 
        <Title>Cancel</Title>
        <Style></Style>  
        <Message>
            <Type>Display</Type>
            <Content>Are you sure you want to cancel.</Content>
            <Style></Style>
        </Message>
        
        <ButtonTag>
            <Type>Button</Type> 
            <DisplayType>DialogButton</DisplayType> 
            <Value>Yes</Value>
            <Target Action="Back"></Target >
        </ButtonTag>
        <ButtonTag>
            <Type>Button</Type> 
            <DisplayType>DialogButton</DisplayType> 
            <Value>No</Value>
            <Target Action="Dismiss"></Target >
        </ButtonTag>
    </Alert>
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<UserType>
		<Type>HiddenDisplay</Type>
		<Content><mba:out name="USER_TYPE" object="cache" scope="session"/></Content>
	</UserType>
</iPhone_BeneficiaryTransfer_NotificationDetails>
