<%@ include file="CommonInclude.jsp" %>
<Stop_ScheduledTxn_Success>
<mba:set var="REFERENCE_PAGE" value="${requestScope['UI_CACHE_MANAGER'].cache['REFERENCE_PAGE']}"></mba:set>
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
		<Content>Stop Scheduled Payment</Content>
		</mba:when>
		<mba:otherwise>
		<Content>Stop Scheduled Transaction</Content>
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
	
	<SuccessPage_SuccessMessagebackgroundDisplay>
        <Type>Image</Type>
        <ImgSrc>topstrip.png</ImgSrc>
        <AltText></AltText>
        <Style>10.2.1_SuccessPage_Message_ButtonStyle</Style>
     </SuccessPage_SuccessMessagebackgroundDisplay>
	<SuccessDisplay>
        <Type>Display</Type>
        <Content><mba:out name="SUCCESS_MESSAGE" object="cache"/></Content>
        <Style>10.2.1_SuccessPage_HeaderLabelThree</Style>
	</SuccessDisplay>

	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<mba:choose>
	<mba:when test="${REFERENCE_PAGE eq 'SLFSINGREC'}">
	<mba:menuAccess menuid="RVSTXN,CVSTXN,RVRTXN,CVRTXN">
	<ViewTransferDetail>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value>View Transfer Details</Value>
		<Style>10.2.1_SuccessPage_MakeAnotherTransfer_ButtonStyle</Style>
		<ImgSrc>make.png</ImgSrc>
		<Target Action="New">iPhone_ViewSelfTransfer&amp;menuId=VSCHFT</Target>
	</ViewTransferDetail>
	</mba:menuAccess>
	</mba:when>
	
	<mba:when test="${REFERENCE_PAGE eq 'TPFSINGREC'}">
	<mba:menuAccess menuid="RVSTXN,CVSTXN,RVRTXN,CVRTXN">
	<ViewPaymentDetail>
	<Type>Button</Type>
	<DisplayType>Image</DisplayType>
	<Value>View Transfer Details</Value>
	<Style>10.2.1_SuccessPage_MakeAnotherTransfer_ButtonStyle</Style>
	<ImgSrc>make.png</ImgSrc>
	<Target Action="New">iPhone_ViewOtherTransfer&amp;menuId=VOSCFT</Target>
	</ViewPaymentDetail>
	</mba:menuAccess>
	</mba:when>
	
	<mba:when test="${REFERENCE_PAGE eq 'CCSINGREC'}">
	<mba:menuAccess menuid="RVSTXN,CVSTXN,RVRTXN,CVRTXN">
	<ViewPaymentDetail>
	<Type>Button</Type>
	<DisplayType>Image</DisplayType>
	<Value>View Transfer Details</Value>
	<Style>10.2.1_SuccessPage_MakeAnotherTransfer_ButtonStyle</Style>
	<ImgSrc>make.png</ImgSrc>
	<Target Action="New">ViewCreditCardTransfer&amp;menuId=VCCFT</Target>
	</ViewPaymentDetail>
	</mba:menuAccess>
	</mba:when>
	<mba:otherwise>
	<mba:menuAccess menuid="RVSTXN,CVSTXN,RVRTXN,CVRTXN">
	<ViewPaymentDetail>
	<Type>Button</Type>
	<DisplayType>Image</DisplayType>
	<Value>View Scheduled Payments</Value>
	<Style>10.2.1_SuccessPage_MakeAnotherTransfer_ButtonStyle</Style>
	<ImgSrc>make.png</ImgSrc>
	<Target Action="New">iPhoneSingleRecurringURLRq&amp;menuId=VSRPMT</Target>
	</ViewPaymentDetail>
	</mba:menuAccess>
	</mba:otherwise>
	</mba:choose>
	<OkButton>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value>Ok</Value>
		<Style>10.2.1_SuccessPage_OK_ButtonStyle2</Style>
		<ImgSrc>cancel_normal.png</ImgSrc>
		<mba:choose>
		<mba:when test="${REFERENCE_PAGE eq 'BILLSINGREC'}">
		<Target Action="Back">iPhone_PaymentMenu</Target>
		</mba:when>
		<mba:otherwise>
		<Target Action="Back">iPhone_TransactionMenu</Target>
		</mba:otherwise>
		</mba:choose>
	</OkButton>
</Stop_ScheduledTxn_Success>