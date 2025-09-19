<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<iPhone_MiniStatement_Details>

	<SuccessPage_NavigationHeader>
		<Type>Navigation</Type>
		<Title></Title>
		<ImgSrc>Finacle_Logo.png</ImgSrc>
		<Style></Style>
	</SuccessPage_NavigationHeader>
	<LogoutButton>
		<Type>Button</Type>
		<DisplayType>NavigationButton</DisplayType>
		<Alignment>Right</Alignment>
		<Title>Logout</Title>
		<ImgSrc>logout_plain.png</ImgSrc>
		<Target Action="Logout">FutureBank_LoginTabPage</Target>
		<Style>10.2.1_LogoutButtonStyle</Style>
	</LogoutButton>
	<mba:mbparam />
	<BackButton>
		<Type>Button</Type>
		<DisplayType>NavigationButton</DisplayType>
		<Alignment>Left</Alignment>
		<Title>Back</Title>
		<ImgSrc>back.png</ImgSrc>
		<Target Action="Cancel">iPhone_Ministatement</Target>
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
		<Content>MiniStatement Details</Content>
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
	<SuccessPageForm_GenericView border="0">
		<Type>Table</Type>
		<Style></Style>
		<Mode View="GenericView" X="0" Y="29" Width="400" height="400" />
		<Canvas>
			<Frame X="0" Y="29" Width="400" Height="400" Style="" />
			<Column1>
			<mba:set var="miniStatement" value="${ValueObject1}"></mba:set>
	<mba:set var="i" value="${SELECT_ID}"></mba:set>
	<c:set var="arrayLength"  value="${fn:length(ValueObject1)}" />
	<GenericViewBackgroundImage>
		<Type>Image</Type>
		<ImgSrc>bg1.png</ImgSrc>
		<AltText>Secure Lock</AltText>
		<Style>FMB_ConfirmationImage</Style>
		<Frame X="0" Y="0" Width="400" Height="400" />
	</GenericViewBackgroundImage>
	<mba:choose>
	<mba:when test="${arrayLength eq 1}">
	</mba:when>
	 <mba:when test="${SELECT_ID eq 0}">
		
		 <NEXT_DETAILS>
									<Type>ImageLink</Type>
									<ImgSrc>Black_right.png</ImgSrc>
									<mba:url>iPhone_MiniStatement_Details&amp;SELECT_ID=<mba:out value="${SELECT_ID+1}"/></mba:url>
									<Style>ArrowStyleLeft</Style>
									 <Frame X="300" Y="150" Width="15" Height="15" />
								</NEXT_DETAILS>
								
	</mba:when>
	 <mba:when test = "${SELECT_ID eq arrayLength-1}">
	 <PREVIOUS_DETAILS>
									<Type>ImageLink</Type>
									<ImgSrc>Black_left.png</ImgSrc>
									<mba:url>iPhone_MiniStatement_Details&amp;SELECT_ID=<mba:out value="${SELECT_ID-1}"/></mba:url>
									<Style>ArrowStyleLeft</Style>
									 <Frame X="10" Y="150" Width="15" Height="15" />
								</PREVIOUS_DETAILS>
                                           
	</mba:when>
	<mba:otherwise>
	
	<PREVIOUS_DETAILS>
									<Type>ImageLink</Type>
									<ImgSrc>Black_left.png</ImgSrc>
									<mba:url>iPhone_MiniStatement_Details&amp;SELECT_ID=<mba:out value="${SELECT_ID-1}"/></mba:url>
									<Style>ArrowStyleLeft</Style>
									 <Frame X="10" Y="150" Width="15" Height="15" />
								</PREVIOUS_DETAILS>
                                         
                                       <NEXT_DETAILS>
									<Type>ImageLink</Type>
									<ImgSrc>Black_right.png</ImgSrc>
									<mba:url>iPhone_MiniStatement_Details&amp;SELECT_ID=<mba:out value="${SELECT_ID+1}"/></mba:url>
									<Style>ArrowStyleLeft</Style>
									 <Frame X="300" Y="150" Width="15" Height="15" />
								</NEXT_DETAILS>
   
	</mba:otherwise>
	</mba:choose>
<SuccessPage_ReferenceDisplay>
		<Type>Display</Type>
		<Content>Date</Content>
		<Style>FMB_ConfirmationLabelThird</Style>
		<Frame X="30" Y="15" Width="50" Height="60" />
	</SuccessPage_ReferenceDisplay>
	<SuccessPage_ReferenceValueDisplay>
		<Type>Display</Type>
		<Content>
		<mba:out value="${miniStatement[i].transactionDate}"/>
		</Content>
		<Style>FMB_ConfirmationLabelThird</Style>
		<Frame X="30" Y="35" Width="300" Height="60" />
	</SuccessPage_ReferenceValueDisplay>
	<SuccessPage_AccountDisplay>
		<Type>Display</Type>
		<Content>Value Date</Content>
		<Style>FMB_ConfirmationLabelThird</Style>
		<Frame X="30" Y="55" Width="300" Height="60" />
	</SuccessPage_AccountDisplay>
	<SuccessPage_AccountValueDisplay>
		<Type>Display</Type>
		<Content>
			<mba:out value="${miniStatement[i].valueDate}"/>
		</Content>
		<Style>FMB_ConfirmationLabelThird</Style>
		<Frame X="30" Y="75" Width="300" Height="60" />
	</SuccessPage_AccountValueDisplay>
	<SuccessPage_ReasonDisplay>
		<Type>Display</Type>
		<Content>Description</Content>
		<Style>FMB_ConfirmationLabelThird</Style>
			<Frame X="30" Y="95" Width="300" Height="60" />
	</SuccessPage_ReasonDisplay>
	<SuccessPage_ReasonValueDisplay>
		<Type>Display</Type>
		<Content><mba:out value="${miniStatement[i].transactionRemarks}"/></Content>
	<Style>FMB_ConfirmationLabelThird</Style>
	<Frame X="30" Y="115" Width="300" Height="60" />
	</SuccessPage_ReasonValueDisplay>
	<SuccessPage_ReasonDisplay>
		<Type>Display</Type>
		<Content>Amount</Content>
		<Style>FMB_ConfirmationLabelThird</Style>
		<Frame X="30" Y="135" Width="300" Height="60" />
	</SuccessPage_ReasonDisplay>
	<SuccessPage_ReasonValueDisplay>
		<Type>Display</Type>
		<Content><mba:out value="${miniStatement[i].amount}"/></Content>
		 <Style>${miniStatement[i].amountType == 'DR' ? 'DrTextTran' : 'CrTextTran'}</Style>
		<Frame X="30" Y="155" Width="300" Height="60" />
	</SuccessPage_ReasonValueDisplay>
	<SuccessPage_ReasonDisplay>
		<Type>Display</Type>
		<Content>Transaction Type</Content>
		<Style>FMB_ConfirmationLabelThird</Style>
		<Frame X="30" Y="175" Width="300" Height="60" />
	</SuccessPage_ReasonDisplay>
	<SuccessPage_ReasonValueDisplay>
		<Type>Display</Type>
		<Content><mba:out value="${miniStatement[i].amountType}"/></Content>
		<Style>FMB_ConfirmationLabelThird</Style>
	<Frame X="30" Y="195" Width="300" Height="60" />
	</SuccessPage_ReasonValueDisplay>
		 <%-- <mba:if test="${not empty (miniStatement[i].instrumentId)}"> 
<SuccessPage_ReasonDisplay>
		<Type>Display</Type>
		<Content>Instrument ID</Content>
		<Style>FMB_ConfirmationLabelThird</Style>
			<Frame X="30" Y="215" Width="300" Height="60" />
		</SuccessPage_ReasonDisplay>
		<SuccessPage_ReasonValueDisplay>
									<Type>ImageLink</Type>
									<ImgSrc>white_right.png</ImgSrc>
									<mba:url>iPhone_MiniStatement_Details&amp;SELECT_ID=<mba:out value="${SELECT_ID+1}"/></mba:url>
									<Style>ArrowStyleLeft</Style>
									 <Frame X="250" Y="-5" Width="300" Height="60" />
								</SuccessPage_ReasonValueDisplay>
		<SuccessPage_ReasonValueDisplay>
		 <Type>HyperlinkDisplay</Type>
		<Content><mba:out value="${miniStatement[i].instrumentId}"/></Content>
		<mba:url>ChequeImage&amp;CHEQUE_NUMBER=${miniStatement[i].instrumentId}&amp;CHQ=NA"/></mba:url>
         <mba:url>ChequeImage&amp;CHEQUE_NUMBER=<mba:out value="${miniStatement[i].instrumentId}"/></mba:url>
         <Style></Style>
		<Frame X="30" Y="245" Width="300" Height="60" />
		</SuccessPage_ReasonValueDisplay>
						</mba:if>  --%>
		<mba:if test="${not empty (miniStatement[i].instrumentId)}"> 
			<SuccessPage_ReasonDisplay>
				<Type>Display</Type>
				<Content>Instrument ID</Content>
				<Style>FMB_ConfirmationLabelThird</Style>
				<Frame X="30" Y="215" Width="300" Height="60" />
			</SuccessPage_ReasonDisplay>
		
			<SuccessPage_ReasonValueDisplay>
				 <Type>Display</Type>
				<Content><mba:out value="${miniStatement[i].instrumentId}" /></Content>
       			<%--  <mba:url>ChequeImage&amp;CHEQUE_NUMBER=<mba:out value="${TransactionHistory[i].instrumentId}"/></mba:url> --%>
        		<Style>FMB_ConfirmationLabelThird</Style>
				<Frame X="30" Y="245" Width="300" Height="60" />
			</SuccessPage_ReasonValueDisplay>
			
			<ImageLink1LeftMini>
			    <Type>ImageLink</Type>
				<ImgSrc>cheques_small.png</ImgSrc>
				<mba:url>ChequeImage&amp;CHEQUE_NUMBER=${miniStatement[i].instrumentId)&amp;CHQ=NA</mba:url>
				<Frame X="38" Y="238" Width="80" Height="84" />
			</ImageLink1LeftMini>
	</mba:if> 
</Column1>
</Canvas>
</SuccessPageForm_GenericView>
	<HiddenDisplayCount>
		<Type>HiddenDisplay</Type>
		<Content></Content>
		<Style>FMB_ConfirmationLabelFourth</Style>
	</HiddenDisplayCount>
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
</iPhone_MiniStatement_Details>