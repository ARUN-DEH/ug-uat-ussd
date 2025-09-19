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
    
    
   <!-- <BackButton>
        <Type>Button</Type>
        <DisplayType>NavigationButton</DisplayType>
        <Alignment>Left</Alignment> 
        <Title>Back</Title>
        <ImgSrc>back.png</ImgSrc>
        <Target Action="Cancel"></Target>
        <Style>10.2.1_LogoutButtonStyle_Back</Style>
    </BackButton>-->
    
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
   
    

   <!--  <Request1_AccountStatement>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>
        <URL>iPhone_AccountStatement_main&amp;menuId=ACCSTM</URL>
        <Style>FMB_10.2.1_ServiceRequest_FirstImageLink</Style>
    </Request1_AccountStatement>
    
   <Request1_Display>
        <Type>Display</Type>
        <Content>Account Statement</Content>
      <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </Request1_Display> -->

    <c:set var="OAO_FLAG"  value="${requestScope['UI_CACHE_MANAGER'].cache['OAO_FLAG']}" />
<c:set var="OA_OPEN"  value="${requestScope['UI_CACHE_MANAGER'].cache['OA_OPEN']}" />

<c:set var="ODRFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['ODR_FLAG']}" />
<c:set var="DEMAND_DRAFT"  value="${requestScope['UI_CACHE_MANAGER'].cache['DEMAND_DRAFT']}" />

<c:set var="FDRFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDR_FLAG']}" />
<c:set var="FDBFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDB_FLAG']}" />
<c:set var="FDRenewal"  value="${requestScope['UI_CACHE_MANAGER'].cache['FD_RENEWAL']}" />
<c:set var="FDBreak"  value="${requestScope['UI_CACHE_MANAGER'].cache['FD_BREAK']}" />
<c:set var="FDOFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDO_FLAG']}" />
<c:set var="FDOpen"  value="${requestScope['UI_CACHE_MANAGER'].cache['FD_OPEN']}" />

<c:set var="LAO_FLAG"  value="${requestScope['UI_CACHE_MANAGER'].cache['LAO_FLAG']}" />
<c:set var="LAO_OPEN"  value="${requestScope['UI_CACHE_MANAGER'].cache['LAO_OPEN']}" />

<c:set var="applycc_flag"  value="${requestScope['UI_CACHE_MANAGER'].cache['APCC_FLAG']}" />
<c:set var="apply_cc"  value="${requestScope['UI_CACHE_MANAGER'].cache['APPLY_CC']}" />
<c:set var="LCR_FLAG"  value="${requestScope['UI_CACHE_MANAGER'].cache['LCR_FLAG']}" />
<c:set var="LOST_CC"  value="${requestScope['UI_CACHE_MANAGER'].cache['LOST_CC']}" />
<c:set var="linkcc_flag"  value="${requestScope['UI_CACHE_MANAGER'].cache['LCC_FLAG']}" />
<c:set var="link_cc"  value="${requestScope['UI_CACHE_MANAGER'].cache['LINK_CC']}" />
<c:set var="delinkcc_flag"  value="${requestScope['UI_CACHE_MANAGER'].cache['DLC_FLAG']}" />
<c:set var="delink_cc"  value="${requestScope['UI_CACHE_MANAGER'].cache['DELINK_CC']}" />
<c:set var="ChangeLimtCC_flag"  value="${requestScope['UI_CACHE_MANAGER'].cache['CCL_FLAG']}" />
<c:set var="Limit_CC"  value="${requestScope['UI_CACHE_MANAGER'].cache['CHANGE_CC']}" />
   <Request_Data>
		<Type>Custom</Type>
		<Data>
		<Content>Operative Accounts$(<c:if test="${OAO_FLAG=='1'}"><c:if test="${OA_OPEN=='Y'}">Open Operative Account$-OAO&amp;menuId=OAO</c:if></c:if>,<c:if test="${ODRFlag=='1'}"><c:if test="${DEMAND_DRAFT=='Y'}">Request Demand Draft$-ODREQ&amp;menuId=ODREQ&amp;Lookuppage=New</c:if></c:if>$)</Content>
		<Content>Deposit Accounts$(<c:if test="${FDOFlag=='1'}"><c:if test="${FDOpen=='Y'}">Open Fixed Deposit$-FDOPEN&amp;menuId=FDOPEN</c:if></c:if>,<c:if test="${FDRFlag=='1'}"><c:if test="${FDRenewal=='Y'}">Renew Fixed Deposit$-FDRE&amp;menuId=FDRE</c:if> </c:if>,<c:if test="${FDBFlag=='1'}">
   <c:if test="${FDBreak=='Y'}">Break Fixed Deposit$-FDB&amp;menuId=FDB</c:if>
    </c:if>$)</Content>
        <Content>Loan Accounts$(<c:if test="${LAO_FLAG=='1'}"><c:if test="${LAO_OPEN=='Y'}">Apply Car Loan$-LAO&amp;menuId=LAOPN</c:if></c:if>$)</Content>
		<Content>Credit Cards$(<c:if test="${applycc_flag=='1'}">
<c:if test="${apply_cc=='Y'}">Apply New Credit Card$-APPLYCC&amp;menuId=APLYCC</c:if></c:if>,<c:if test="${LCR_FLAG=='1'}"><c:if test="${LOST_CC=='Y'}">Report Lost Card$-ReportLostCard&amp;menuId=RLCRD</c:if></c:if>,<c:if test="${linkcc_flag=='1'}">
<c:if test="${link_cc=='Y'}">Link Credit Card$-LCCREQ&amp;menuId=LCCREQ</c:if></c:if>,<c:if test="${delinkcc_flag=='1'}">
<c:if test="${delink_cc=='Y'}">De-Link Credit Card$-DLCCREQ&amp;menuId=DLCCREQ</c:if></c:if>,<c:if test="${ChangeLimtCC_flag=='1'}">
<c:if test="${Limit_CC=='Y'}">Change Credit Card Limit$-CCLREQ&amp;menuId=CHCRDL</c:if></c:if>$)</Content>
		<Content>Account Statement$-iPhone_AccountStatement_main&amp;menuId=ACCSTM</Content>
		<Content>Status Of Service Requests$-iPhone_Status_Req&amp;menuId=SREQ</Content>  
		</Data>
	</Request_Data>
	
					<INTEREST_RATE_VALUE>
						<Type>HiddenDisplay</Type>						
						<Content><mba:out name="INTEREST_RATE_VALUE" object="cache" /></Content>											
					</INTEREST_RATE_VALUE>
<%-- <c:set var="ODRFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['ODR_FLAG']}" />
<c:set var="DEMAND_DRAFT"  value="${requestScope['UI_CACHE_MANAGER'].cache['DEMAND_DRAFT']}" />

<c:if test="${ODRFlag=='1'}">
<c:if test="${DEMAND_DRAFT=='Y'}">

    <RequestDemandImageLink>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>
        <URL>ODREQ</URL>
        <Style>FMB_10.2.1_Request_SubsequentImageLink</Style>
    </RequestDemandImageLink>
    
    <RequestDemandImageLinkDisplay>
        <Type>Display</Type>
        <Content>Request Demand Draft</Content>
        <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </RequestDemandImageLinkDisplay>
</c:if>
</c:if>
 
  <c:set var="ChangeLimtCC_flag"  value="${requestScope['UI_CACHE_MANAGER'].cache['CCL_FLAG']}" />
<c:set var="Limit_CC"  value="${requestScope['UI_CACHE_MANAGER'].cache['CHANGE_CC']}" />

<c:if test="${ChangeLimtCC_flag=='1'}">
<c:if test="${Limit_CC=='Y'}">

    <RequestDemandImageLink>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>
        <URL>CCLREQ</URL>
        <Style>FMB_10.2.1_Request_SubsequentImageLink</Style>
    </RequestDemandImageLink>
    
    <RequestDemandImageLinkDisplay>
        <Type>Display</Type>
        <Content>Change Credit Card Limit</Content>
        <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </RequestDemandImageLinkDisplay>
</c:if>
</c:if>   
    
    <c:set var="FDOFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDO_FLAG']}" />
<c:set var="FDOpen"  value="${requestScope['UI_CACHE_MANAGER'].cache['FD_OPEN']}" />
<c:if test="${FDOFlag=='1'}">
   <c:if test="${FDOpen=='Y'}">
   <Request1_FDOpen>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>
        <URL>FDOPEN</URL>
        <Style>FMB_10.2.1_Request_SubsequentImageLink</Style>
    </Request1_FDOpen>
    
   <Request1_Display>
        <Type>Display</Type>
        <Content>Open Fixed Deposit</Content>
      <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </Request1_Display>
    </c:if>
    </c:if>
   
   <c:set var="FDRFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDR_FLAG']}" />
<c:set var="FDBFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDB_FLAG']}" />
<c:set var="FDRenewal"  value="${requestScope['UI_CACHE_MANAGER'].cache['FD_RENEWAL']}" />
<c:set var="FDBreak"  value="${requestScope['UI_CACHE_MANAGER'].cache['FD_BREAK']}" />
	<c:if test="${FDRFlag=='1'}">
   <c:if test="${FDRenewal=='Y'}"> 
    <Request1_FDRenewal>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>
        <URL>FDRE</URL>
        <Style>FMB_10.2.1_Request_SubsequentImageLink</Style>
    </Request1_FDRenewal>
    
   <Request1_Display>
        <Type>Display</Type>
        <Content>Renew Fixed Deposit</Content>
      <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </Request1_Display>
    </c:if>
    </c:if>
    <c:if test="${FDBFlag=='1'}">
   <c:if test="${FDBreak=='Y'}">
    <Request1_BreakFD>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>
        <URL>FDB</URL>
        <Style>FMB_10.2.1_Request_SubsequentImageLink</Style>
    </Request1_BreakFD>
    
   <Request1_Display>
        <Type>Display</Type>
        <Content>Break Fixed Deposit</Content>
      <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </Request1_Display>
    </c:if>
    </c:if>
    
<Request1_StatusOfRequests>
        <Type>ImageLink</Type>
        <ImgSrc>grey.png</ImgSrc>
        <URL>iPhone_Status_Req</URL>
        <Style>FMB_10.2.1_Request_SubsequentImageLink</Style>
    </Request1_StatusOfRequests>
    
    <Request1_Display>
        <Type>Display</Type>
        <Content>Status Of Service Requests</Content>
      <Style>FMB_10.2.1_Request_ImageLinkDisplay</Style>
    </Request1_Display> --%>
     			<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		<mba:mbparam/>

</iPhone_ServiceRqs>