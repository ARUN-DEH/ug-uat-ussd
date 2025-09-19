<%@ include file="CommonInclude.jsp" %>
<Stop_ScheduledTxn_Submit>
<mba:set var="REFERENCE_PAGE" value="${requestScope['UI_CACHE_MANAGER'].cache['REFERENCE_PAGE']}"></mba:set>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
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
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />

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
		<mba:choose>
		<mba:when test="${REFERENCE_PAGE eq 'BILLSINGREC'}">
		<Content>Stop Scheduled Payment</Content> <!-- 1024 recon -->
		</mba:when>
		<mba:otherwise>
		<Content>Stop Scheduled Transaction</Content> <!-- 1024 recon -->
		</mba:otherwise>
		</mba:choose>
		<Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
	</DashBoard_MainHeaderDisplay>

	<DashBoard_HelpButton>
	        <Type>Button</Type>
	        <DisplayType>Image</DisplayType>
	        <Value></Value>                      
	        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
	        <ImgSrc>faq_btn.png</ImgSrc>
	        <Target Action="New">FMB_Accounts_SearchTransactions</Target>
    	</DashBoard_HelpButton >
    
	<DashBoard_SearchButton>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value></Value>
		<Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
		<ImgSrc>More_icon.png</ImgSrc>
		<Target Action="Submit"></Target>
	</DashBoard_SearchButton>
		<TransactionConfirmationSegment>
        <Type>SegmentControl</Type>                                                                                       
        <SegmentFrame X="10" Y="35" Width="300" Height="0" />    
        <TargetFrame X="0" Y="35" Width="320" Height="220" />       
        <Style>Hidden_Segment</Style>
        <Segments>
          <Segment>
            <Title></Title>                                                                               
               <Selected>1</Selected>
	<SuccessPageForm_GenericView border="0">
	        <Type>Table</Type>
	        <Style></Style>
	       <Mode View="GenericView" X="5" Y="30" Width="300" height="120"/>
	       
	       
	
	        <Canvas>
	            <Frame X="10" Y="30" Width="300" Height="120" 
	            Style=""/>
				
	            <Column1>
	            
	            <mba:choose>
					<mba:when test="${cm.cache['StopSelect'] eq 'I'}">
	            <Text>
					<Type>Display</Type>
					<Content>Your immediate Payment is due on </Content>
					<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					<Frame X="10" Y="15" Width="200" Height="30"/>	
				</Text>
				
				<TextDate>
					<Type>Display</Type>
					<Content><mba:out object="cache" name="STOP_INSTANCE"/></Content>
					<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					<Frame X="200" Y="15" Width="200" Height="30"/>
				</TextDate>
				
				</mba:when>
				</mba:choose>
				
					<RemarkDisplay>
						<Type>Display</Type>
						<Content>Remarks</Content>
						<Style>FMB_10.2.1_NormalDisplayStyle</Style>
						<Frame X="10" Y="40" Width="200" Height="30"/>			
					</RemarkDisplay>
	
					<Remarks>
						<Type>Text</Type>
						<Title></Title>
						<Rqd></Rqd>
						<Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
						<Placeholder></Placeholder>
						<Size>25</Size>
						<Frame X="100" Y="40" Width="170" Height="30"/>
					</Remarks>
		</Column1>
		</Canvas>
    </SuccessPageForm_GenericView>
     </Segment>
         </Segments>
        </TransactionConfirmationSegment>
	<mba:authorization/>
	
	<ButtonCancel>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value>Cancel</Value>
		<Frame X="20" Y="0" Width="60" Height="30" Style=""/>
            <Style>Transaction_Confirmation_Button_Cancel</Style>
		<ImgSrc>greyButtonRechargeMobile.png</ImgSrc>
		<mba:choose>
		<mba:when test="${REFERENCE_PAGE eq 'BILLSINGREC'}">
		<Target Action="Back">iPhone_PaymentMenu</Target>
		</mba:when>
		<mba:otherwise>
		<Target Action="Back">iPhone_TransactionMenu</Target>
		</mba:otherwise>
		</mba:choose>
	</ButtonCancel>

	<ConfirmRq>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value>Submit</Value>
		<Frame X="90" Y="0" Width="60" Height="30" Style=""/>
	    <Style>Transaction_Confirmation_Button_Submit</Style>
		<ImgSrc>go_normal.png</ImgSrc>
		<Target Action="Submit"></Target>
	</ConfirmRq>

</Stop_ScheduledTxn_Submit>