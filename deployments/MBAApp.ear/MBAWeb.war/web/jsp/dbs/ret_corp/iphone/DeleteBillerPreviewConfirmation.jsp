<%@ include file="CommonInclude.jsp" %>
<DeleteBillerPreviewConfirmation>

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
		<Content>Delete Biller</Content>
		<Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
	</DashBoard_MainHeaderDisplay>

	<mba:Help/>
    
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
	       <Mode View="GenericView" X="5" Y="30" Width="300" height="50"/>
	
	        <Canvas>
	            <Frame X="10" Y="30" Width="300" Height="50" 
	            Style=""/>
	            <Column1>
		<RemarkDisplay>
						<Type>Display</Type>
						<Content>Remarks</Content>
						<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					<Frame X="5" Y="10" Width="150" Height="20"/>		
		</RemarkDisplay>
	
					<Remarks>
						<Type>Text</Type>
						<Title></Title>
						
						<Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
						<Placeholder></Placeholder>
						<Size>25</Size>
						<Frame X="150" Y="10" Width="100" Height="20"/>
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
		<Target Action="Back">iPhone_PaymentMenu</Target>
	</ButtonCancel>
	
	<SubmitBillerDeleteRq>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value>Submit</Value>
		<Frame X="90" Y="0" Width="60" Height="30" Style=""/>
	    <Style>Transaction_Confirmation_Button_Submit</Style>
		<ImgSrc>go_normal.png</ImgSrc>
		<Target Action="Submit"></Target>
	</SubmitBillerDeleteRq>

</DeleteBillerPreviewConfirmation>