<%@ include file="CommonInclude.jsp" %>

<Android_ServiceRqs>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Requests</Name>
			<HeadIndicator>Requests</HeadIndicator>
			<Dummy1>NA</Dummy1>
			<Dummy2>NA</Dummy2>
			<Dummy3>NA</Dummy3>
			<Dummy4>NA</Dummy4>
			<Dummy5>NA</Dummy5>

			<Icon1>alertson_normal.png</Icon1>
			<Link1>NoPageLink</Link1>

			<Icon2>statistics_normal.png</Icon2>
			<Link2>NoPageLink </Link2>

			<Icon3>sale_normal.png</Icon3>
			<Link3>NoPageLink </Link3>

			<Icon4>favourite_normal.png</Icon4>
			<Link4>NoPageLink</Link4>

			<Icon5>preferences_normal.png</Icon5>
			<Link5>NoPageLink</Link5>


			<Himg1>More_icon.png</Himg1>
			<Hlink1>NoPageLink</Hlink1>

			<mba:Help/>

			<!--<Himg3>faq_btn.png</Himg3>
			<Hlink3>NoPageLink</Hlink3>-->

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>
<c:set var="OAO_FLAG"  value="${requestScope['UI_CACHE_MANAGER'].cache['OAO_FLAG']}" />
<c:set var="OA_OPEN"  value="${requestScope['UI_CACHE_MANAGER'].cache['OA_OPEN']}" />

<c:set var="ODRFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['ODR_FLAG']}" />
<c:set var="DEMAND_DRAFT"  value="${requestScope['UI_CACHE_MANAGER'].cache['DEMAND_DRAFT']}" />
<mba:menuAccess menuid="RSREQ,CSREQ">

    <TransferRq>

       <Type>Custom</Type>

       <DataTypeName>Expand</DataTypeName>

        <Data>

        <Title>Operative Accounts</Title>

        <Style>titleLeftDisplay_Expand12</Style>

        <DatePerRow>1</DatePerRow>
        <c:if test="${OAO_FLAG=='1'}">
        <c:if test="${OA_OPEN=='Y'}">

        <AccountTransferType>Open Operative Account</AccountTransferType>

        <Style>titleLeftDisplay_Expands</Style>


    <URL>OAO&amp;menuId=OAO</URL>
    </c:if>
    </c:if>
    <c:if test="${ODRFlag=='1'}">
     <c:if test="${DEMAND_DRAFT=='Y'}">

        <AccountTransferType>Request Demand Draft</AccountTransferType>

        <Style>titleLeftDisplay_Expands</Style>


         <URL>ODREQ&amp;menuId=ODREQ&amp;Lookuppage=New</URL>
    </c:if>
    </c:if>
    </Data>
	</TransferRq>
</mba:menuAccess>
<c:set var="FDRFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDR_FLAG']}" />
<c:set var="FDBFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDB_FLAG']}" />
<c:set var="FDRenewal"  value="${requestScope['UI_CACHE_MANAGER'].cache['FD_RENEWAL']}" />
<c:set var="FDBreak"  value="${requestScope['UI_CACHE_MANAGER'].cache['FD_BREAK']}" />
<c:set var="FDOFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDO_FLAG']}" />
<c:set var="FDOpen"  value="${requestScope['UI_CACHE_MANAGER'].cache['FD_OPEN']}" />
<mba:menuAccess menuid="RSREQ,CSREQ">

    <TransferRq>

    <Type>Custom</Type>

    <DataTypeName>Expand</DataTypeName>

    <Data>

       <Title>Deposit Accounts</Title>

       <Style>titleLeftDisplay_Expand12</Style>
  
       <DatePerRow>1</DatePerRow>
   <c:if test="${FDOFlag=='1'}">
   <c:if test="${FDOpen=='Y'}">

    <AccountTransferType>Open Fixed Deposit</AccountTransferType>

    <Style>titleLeftDisplay_Expands</Style>


    <URL>FDOPEN&amp;menuId=FDOPEN</URL>
    </c:if>
    </c:if>
    <c:if test="${FDRFlag=='1'}">
   <c:if test="${FDRenewal=='Y'}">

    <AccountTransferType>Renew Fixed Deposit</AccountTransferType>

    <Style>titleLeftDisplay_Expands</Style>


    <URL>FDRE&amp;menuId=FDRE</URL>
    </c:if>
    </c:if>
   <c:if test="${FDBFlag=='1'}">
   <c:if test="${FDBreak=='Y'}">

    <AccountTransferType>Break Fixed Deposit</AccountTransferType>

    <Style>titleLeftDisplay_Expands</Style>


    <URL>FDB&amp;menuId=FDB</URL>
    </c:if>
    </c:if>
    </Data>
	</TransferRq>
</mba:menuAccess>
<c:set var="LAO_FLAG"  value="${requestScope['UI_CACHE_MANAGER'].cache['LAO_FLAG']}" />
<c:set var="LAO_OPEN"  value="${requestScope['UI_CACHE_MANAGER'].cache['LAO_OPEN']}" />
<mba:menuAccess menuid="RSREQ,CSREQ">

    <TransferRq>

    <Type>Custom</Type>

    <DataTypeName>Expand</DataTypeName>

    <Data>

    <Title>Loan Accounts</Title>

    <Style>titleLeftDisplay_Expand12</Style>

    <DatePerRow>1</DatePerRow>
<c:if test="${LAO_FLAG=='1'}">
<c:if test="${LAO_OPEN=='Y'}">

    <AccountTransferType>Apply Car Loan</AccountTransferType>

    <Style>titleLeftDisplay_Expands</Style>


    <URL>LAO&amp;menuId=LAOPN</URL>
    </c:if>
    </c:if>
   
    </Data>
	</TransferRq>
</mba:menuAccess>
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
<mba:menuAccess menuid="RSREQ,CSREQ">

    <TransferRq>

    <Type>Custom</Type>

    <DataTypeName>Expand</DataTypeName>

    <Data>

    <Title>Credit Cards</Title>

    <Style>titleLeftDisplay_Expand12</Style>

    <DatePerRow>1</DatePerRow>
   <c:if test="${applycc_flag=='1'}">
<c:if test="${apply_cc=='Y'}">

    <AccountTransferType>Apply New Credit Card</AccountTransferType>

    <Style>titleLeftDisplay_Expands</Style>


    <URL>APPLYCC&amp;menuId=APLYCC</URL>
    </c:if>
    </c:if>
<c:if test="${LCR_FLAG=='1'}">
<c:if test="${LOST_CC=='Y'}">
 <AccountTransferType>Report Lost Card</AccountTransferType>

    <Style>titleLeftDisplay_Expands</Style>


    <URL>ReportLostCard&amp;menuId=RLCRD</URL>
    </c:if>
    </c:if>
<c:if test="${linkcc_flag=='1'}">
<c:if test="${link_cc=='Y'}">
 <AccountTransferType>Link Credit Card</AccountTransferType>

    <Style>titleLeftDisplay_Expands</Style>


    <URL>LCCREQ&amp;menuId=LCCREQ</URL>
    </c:if>
    </c:if>
 <c:if test="${delinkcc_flag=='1'}">
<c:if test="${delink_cc=='Y'}">
 <AccountTransferType>De-Link Credit Card</AccountTransferType>

    <Style>titleLeftDisplay_Expands</Style>


    <URL>DLCCREQ&amp;menuId=DLCCRE</URL>
    </c:if>
    </c:if>
  <c:if test="${ChangeLimtCC_flag=='1'}">
<c:if test="${Limit_CC=='Y'}">
 <AccountTransferType>Change Credit Card Limit</AccountTransferType>

    <Style>titleLeftDisplay_Expands</Style>


    <URL>CCLREQ&amp;menuId=CHCRDL</URL>
    </c:if>
    </c:if>
    </Data>
	</TransferRq>
</mba:menuAccess>


	  
<mba:menuAccess menuid="RSREQ,CSREQ">

	<Arrow>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<Value>Account Statement</Value>
		<Style>footertext2</Style>
		<OnClick>Android_AccountStatement_main&amp;menuId=ACCSTM</OnClick>
	</Arrow>
</mba:menuAccess>



					

<mba:menuAccess menuid="RSREQ,CSREQ">	
<Arrow>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<Value>Status of Requests</Value>
		<Style>footertext2</Style>
		<OnClick>Android_Status_Req&amp;menuId=SREQ</OnClick>
	</Arrow>
</mba:menuAccess>

					<INTEREST_RATE_VALUE>
						<Type>HiddenDisplay</Type>						
						<Content><mba:out name="INTEREST_RATE_VALUE" object="cache" /></Content>											
					</INTEREST_RATE_VALUE>
					
	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>

	<lb>
		<Type>LineBreak</Type>
	</lb>

	<lb>
		<Type>LineBreak</Type>
	</lb>
			<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		<mba:mbparam/>
		
		<Back>
			<Type>Custom</Type>
			<DataTypeName>CustomBack</DataTypeName>
			<Data>
				<BackRqd>N</BackRqd>
				<ToastMessage>Back disabled</ToastMessage>
	
			</Data>
		</Back>
</Android_ServiceRqs>
