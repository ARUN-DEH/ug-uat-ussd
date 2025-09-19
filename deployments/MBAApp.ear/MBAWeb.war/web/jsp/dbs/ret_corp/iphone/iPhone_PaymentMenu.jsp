<%@include file="CommonInclude.jsp" %>
<iPhone_PaymentMenu>
    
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
        <Content>Payments</Content>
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
    </DashBoard_HelpButton >-->
    
     <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>   
    
    <mba:mbparam/>
    
   <BillPaymentLandingPage>
        <Type>Custom</Type>
	<DataTypeName>TransfersModule</DataTypeName>
	<Data>
	<Title>Operative Accounts</Title>	
    </Data>
    </BillPaymentLandingPage>

    <!--  
	
    <mba:menuAccess menuid="RINPMT,CINPMT">
    <Request1_StatusOfRequests>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>
        <URL>iPhone_BillPmt</URL>
        <Style>FMB_10.2.1_ServiceRequest_FirstImageLink</Style>
    </Request1_StatusOfRequests>
    </mba:menuAccess>
    
    <mba:menuAccess menuid="RINPMT,CINPMT">
    <Request1_Display>
        <Type>Display</Type>
        <Content>Bill Payments</Content>
        <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </Request1_Display>
    </mba:menuAccess>

    <Request1_ReportLostCard>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>        
        <URL>iPhone_BillsPresentmentUrlRq</URL>
        <Style>FMB_10.2.1_Request_SubsequentImageLink</Style>
    </Request1_ReportLostCard>
    
    <Request1_Display>
        <Type>Display</Type>
        <Content>View &amp; Pay Bills</Content>
        <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </Request1_Display>  
    
    <Request1_NewAccountOpening>
        <Type>ImageLink</Type>       
        <URL>iPhone_AdhocPayments_ListBillers</URL>     
        <ImgSrc>grey.png</ImgSrc>
        <Style>FMB_10.2.1_Request_SubsequentImageLink</Style>
    </Request1_NewAccountOpening>
    
    <Request1_Display>
        <Type>Display</Type>
        <Content>Adhoc Bill Payment</Content>
        <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </Request1_Display>
    
    <Request1_NewAccountOpening>
        <Type>ImageLink</Type>
        
        <URL>FMB_ViewScheduledPaymentsForm</URL>
        <ImgSrc>grey.png</ImgSrc>
        <Style>FMB_10.2.1_Request_SubsequentImageLink</Style>
    </Request1_NewAccountOpening>
    
    <Request1_Display>
        <Type>Display</Type>
        <Content>View Scheduled Payments</Content>
        
        <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </Request1_Display>

    <Request1_DDRequest>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>
        
        <URL>FMB_ViewScheduledPaymentsForm</URL>
        <Style>FMB_10.2.1_Request_SubsequentImageLink</Style>
    </Request1_DDRequest>
    
    
    <Request1_Display>
        <Type>Display</Type>
        <Content>Incoming Payment Requests</Content>
        <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </Request1_Display>
    
    
    <Request1_DDRequest>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>
        <URL>FMB_ManageBillerLandingPage</URL>
        <Style>FMB_10.2.1_Request_SubsequentImageLink</Style>
    </Request1_DDRequest>
    
    
    <Request1_Display>
        <Type>Display</Type>
        
          <Content>Manage Biller</Content>
        <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </Request1_Display>
    
    <Request1_IMPSPayment>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>
        <URL>IMPSMerchantPaymentEnterDetails&amp;menuId=IMPSPM</URL>
        <Style>FMB_10.2.1_ServiceRequest_FirstImageLink</Style>
    </Request1_IMPSPayment>

    <Request1_Display>
        <Type>Display</Type>
        <Content>IMPS Merchant Payment</Content>
        <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </Request1_Display>
   
	-->
    <IMPSMerchantPayment>
		<Type>Custom</Type>
		<Data>
			<Content>IMPS Merchant Payment$-IMPSMerchantPaymentEnterDetails&amp;menuId=IMPSPM</Content>
		</Data>
	</IMPSMerchantPayment>
    
 <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
 
   
         
</iPhone_PaymentMenu>