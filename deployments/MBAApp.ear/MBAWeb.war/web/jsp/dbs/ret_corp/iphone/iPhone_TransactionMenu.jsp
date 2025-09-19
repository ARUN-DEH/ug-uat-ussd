<%@ include file="CommonInclude.jsp" %>
<iPhone_TransactionMenu>
    
     <Request1_NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </Request1_NavigationHeader> 
    
    <LogoutButton>
         <Type>Button</Type>
         <DisplayType>NavigationButton</DisplayType>
         <Alignment>Right</Alignment> 
         <Title>Logout</Title>
         <ImgSrc>logout_plain.png</ImgSrc>
         <Target Action="Logout">FutureBank_LoginTabPage</Target>
         <Style>10.2.1_LogoutButtonStyle</Style>
     </LogoutButton>
     
        
      <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Transfers</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <mba:Help/>
       
     <!--<DashBoard_HelpButton>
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
    </DashBoard_SearchButton> -->
    

    

    <TransfersLandingPage>
        <Type>Custom</Type> 
		<DataTypeName>TransfersModule</DataTypeName> 
		<Data> 
			            
        </Data>
    </TransfersLandingPage>

    
 
<!--

    <Request1_StatusOfRequests>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>
        <URL>FMB_10.2.1_TransfersEntryPage</URL>
        <Style>FMB_10.2.1_ServiceRequest_FirstImageLink</Style>
    </Request1_StatusOfRequests>
    
    <Request1_Display>
        <Type>Display</Type>
        <Content>Account Transfer</Content>
        <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </Request1_Display>

    
    <Request1_ReportLostCard>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>
        <URL>FMB_10.2.1_TransfersAdhocStepOnePage</URL>
        <Style>FMB_10.2.1_Request_SubsequentImageLink</Style>
    </Request1_ReportLostCard>
    
    
    <Request1_Display>
        <Type>Display</Type>
        <Content>Adhoc transfer</Content>
        <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </Request1_Display>  
    
    <Request1_NewAccountOpening>
        <Type>ImageLink</Type>
        <URL>FMB_10.2.1_ViewTransfersDetails_IncompleteCompleteForm</URL>        
        <ImgSrc>grey.png</ImgSrc>
        <Style>FMB_10.2.1_Request_SubsequentImageLink</Style>
    </Request1_NewAccountOpening>
    
    
    <Request1_Display>
        <Type>Display</Type>
        <Content>View Transferred Details</Content>
        <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </Request1_Display>  
    
    <Request1_DDRequest>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>
        <URL>FMB_10.2.1_Transfers_ManageBeneficiaryLandingPage</URL>
        <Style>FMB_10.2.1_Request_SubsequentImageLink</Style>
    </Request1_DDRequest>
    
    
    <Request1_Display>
        <Type>Display</Type>
        <Content>Manage Beneficiary</Content>
        <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </Request1_Display>
    
    <Transfers_ViewMMIDLink>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>
        <URL>FMB_10.2.1_Transfers_ViewMMID</URL>
        <Style>FMB_10.2.1_Request_SubsequentImageLink</Style>
    </Transfers_ViewMMIDLink>
    
    
    <Transfers_ViewMMIDDisplay>
        <Type>Display</Type>
        <Content>View MMID</Content>
        <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </Transfers_ViewMMIDDisplay>

    
    <Transfers_IMPSTransfersLink>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>
        <URL>FMB_10.2.1_Transfers_IMPSTransfer</URL>
        <Style>FMB_10.2.1_Request_SubsequentImageLink</Style>
    </Transfers_IMPSTransfersLink>
    
    
    <Transfers_IMPSTransfersDisplay>
        <Type>Display</Type>
        <Content>IMPS Transfer</Content>
        <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </Transfers_IMPSTransfersDisplay>
    
    
    <Transfers_IMPSTransfersLink>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>
        <URL>FMB_10.2.1_ViewTransfersDetails_ScheduledForm</URL>
        <Style>FMB_10.2.1_Request_SubsequentImageLink</Style>
    </Transfers_IMPSTransfersLink>
    
    
    <Transfers_IMPSTransfersDisplay>
        <Type>Display</Type>
        <Content>View Transfer Details Scheduled</Content>
        <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </Transfers_IMPSTransfersDisplay>
    
    <Transfers_IMPSTransfersLink>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>
        <URL>FMB_10.2.1_TransfersBeneficiaryEntryPage</URL>
        <Style>FMB_10.2.1_Request_SubsequentImageLink</Style>
    </Transfers_IMPSTransfersLink>
    
    
    <Transfers_IMPSTransfersDisplay>
        <Type>Display</Type>
        <Content>Beneficiary Transfer</Content>
        <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </Transfers_IMPSTransfersDisplay>


    
      -->

    
 	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>
</iPhone_TransactionMenu>