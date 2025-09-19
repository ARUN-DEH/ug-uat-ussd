<%@ include file="CommonInclude.jsp" %>
<iPhone_ServiceRqs>

            
            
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
        <Content>Requests</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    
       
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
   
    

    <Request1_AccountStatement>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>
        <URL>iPhone_AccountStatement_main</URL>
        <Style>FMB_10.2.1_ServiceRequest_FirstImageLink</Style>
    </Request1_AccountStatement>
    
    <Request1_Display>
        <Type>Display</Type>
        <Content>Account Statement</Content>
      <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </Request1_Display>

    
    <Request1_ReportLostCard>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>
        <URL>FMB_Requests_reportlostCard</URL>
        <Style>FMB_10.2.1_Request_SubsequentImageLink</Style>
    </Request1_ReportLostCard>
    
    
    <Request1_Display>
        <Type>Display</Type>
        <Content>Fixed Deposit Renewal</Content>
        <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </Request1_Display>  
    
    <Request1_NewAccountOpening>
        <Type>ImageLink</Type>
        <URL>FMB_NewAccountOpening</URL>
        <ImgSrc>grey.png</ImgSrc>
        <Style>FMB_10.2.1_Request_SubsequentImageLink</Style>
    </Request1_NewAccountOpening>
    
    
    <Request1_Display>
        <Type>Display</Type>
        <Content>Break Fixed Deposit</Content>
        <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </Request1_Display>  
    
    <Request1_DDRequest>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>
        <URL>FMB_ServiceRequests_Changecreditlimit</URL>
        <Style>FMB_10.2.1_Request_SubsequentImageLink</Style>
    </Request1_DDRequest>
    
    
    <Request1_Display>
        <Type>Display</Type>
        <Content>Demand Draft</Content>
        <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </Request1_Display>
    
    <Request1_ChangeCreditLimit>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>
        <URL>FMB_ServiceRequests_Changecreditlimit</URL>
        <Style>FMB_10.2.1_Request_SubsequentImageLink</Style>
    </Request1_ChangeCreditLimit>
    
    
    <Request1_Display>
        <Type>Display</Type>
        <Content>Link Credit Card</Content>
        <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </Request1_Display>  
    
    <Request1_NewATMPinRequests>
        <Type>ImageLink</Type>
        <URL>FMB_ServiceRequests_newatmpinrequest</URL>
        <ImgSrc>grey.png</ImgSrc>
        <Style>FMB_10.2.1_Request_SubsequentImageLink</Style>
    </Request1_NewATMPinRequests>
    
    
    <Request1_Display>
        <Type>Display</Type>
        <Content>Delink Credit Card</Content>
        <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </Request1_Display>    
    
    <Request1_StatusOfRequests>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>
        <URL>iPhone_Status_Req</URL>
        <Style>FMB_10.2.1_ServiceRequest_FirstImageLink</Style>
    </Request1_StatusOfRequests>
    
    <Request1_Display>
        <Type>Display</Type>
        <Content>Status Of Service Requests</Content>
      <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </Request1_Display>
    
    
  <!--
    <Request1_LoanAccountOpening>
        <Type>ImageLink</Type>
        <ImgSrc>Title_strip.png</ImgSrc>
        <Style>10.2.1_ServiceRequest_ImageLink</Style>
    </Request1_LoanAccountOpening>
    
    
    <Request1_Display>
        <Type>Display</Type>
        <Content>Loan Account Opening</Content>
        <Style>10.2.1_ServiceRequest_TextPassFieldStyle</Style>
    </Request1_Display>        
    
    
    <Request1_FixedDepositOpening>
       <Type>ImageLink</Type>
       <ImgSrc>Title_strip.png</ImgSrc>
       <Style>10.2.1_ServiceRequest_ImageLink</Style>
     </Request1_FixedDepositOpening>
     
     
     <Request1_Display>
       <Type>Display</Type>
       <Content>Fixed Deposit Opening</Content>
       <Style>10.2.1_ServiceRequest_TextPassFieldStyle</Style>
       </Request1_Display>        
     
    <Request1_OperatingAccountOpening>
        <Type>ImageLink</Type>
        <ImgSrc>Title_strip.png</ImgSrc>
        <Style>10.2.1_ServiceRequest_ImageLink</Style>
    </Request1_OperatingAccountOpening>
    
    
    <Request1_Display>
        <Type>Display</Type>
        <Content>Operating Account Opening</Content>
        <Style>10.2.1_ServiceRequest_TextPassFieldStyle</Style>
    </Request1_Display>          
     -->
     			<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		<mba:mbparam/>

</iPhone_ServiceRqs>