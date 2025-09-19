<%@ include file="CommonInclude.jsp" %>
<iPhone_PendingBillDetails>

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
		<Content>Pending Bill</Content>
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
	</DashBoard_HelpButton>-->

	<DashBoard_SearchButton>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value></Value>
		<Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
		<ImgSrc>More_icon.png</ImgSrc>
		<Target Action="Submit"></Target>
	</DashBoard_SearchButton>

	<mba:set var="count" value="5"></mba:set>

	<GenericViewBackgroundImage>
		<Type>Image</Type>
		<ImgSrc>bg1.png</ImgSrc>
		<AltText>Secure Lock</AltText>
		<Style>FMB_ConfirmationImage</Style>
	</GenericViewBackgroundImage>

	<SuccessPage_ReferenceDisplay>
		<Type>Display</Type>
		<Content>Biller Name</Content>
		<Style>FMB_ConfirmationLabelThird</Style>
	</SuccessPage_ReferenceDisplay>

	<SuccessPage_ReferenceValueDisplay>
		<Type>Display</Type>
		<Content>
			<mba:out name="BILLER_NAME" object="cache" />
		</Content>
		<Style>FMB_ConfirmationLabelSecond</Style>
	</SuccessPage_ReferenceValueDisplay>

	<seperator>
		<Type>Image</Type>
		<ImgSrc>seperator.png</ImgSrc>
		<AltText></AltText>
		<Style>FMB_ConfirmationImageTwo</Style>
	</seperator>

	<SuccessPage_AccountDisplay>
		<Type>Display</Type>
		<Content>Biller Nick Name</Content>
		<Style>FMB_ConfirmationLabelThird</Style>
	</SuccessPage_AccountDisplay>

	<SuccessPage_AccountValueDisplay>
		<Type>Display</Type>
		<Content>
			<mba:out name="BILLER_NICK_NAME" object="cache" />
		</Content>
		<Style>FMB_ConfirmationLabelSecond</Style>
	</SuccessPage_AccountValueDisplay>

	<seperator>
		<Type>Image</Type>
		<ImgSrc>seperator.png</ImgSrc>
		<AltText></AltText>
		<Style>FMB_ConfirmationImageTwo</Style>
	</seperator>

	<mba:forEach items="${ValueObject4}" var="consumerCode">

		<mba:set var="count" value="${count+1}"></mba:set>

		<SuccessPage_ChequeDisplay>
			<Type>Display</Type>
			<Content>
				<mba:out value="${consumerCode.fieldName}" />
			</Content>
			<Style>FMB_ConfirmationLabelThird</Style>
		</SuccessPage_ChequeDisplay>

		<SuccessPage_ChequeValueDisplay>
			<Type>Display</Type>
			<Content>
				<mba:out value="${consumerCode.fieldValue}" />
			</Content>
			<Style>FMB_ConfirmationLabelSecond</Style>
		</SuccessPage_ChequeValueDisplay>

		<seperator>
			<Type>Image</Type>
			<ImgSrc>seperator.png</ImgSrc>
			<AltText></AltText>
			<Style>FMB_ConfirmationImageTwo</Style>
		</seperator>

	</mba:forEach>

	<SuccessPage_ReasonDisplay>
		<Type>Display</Type>
		<Content>Bill Date</Content>
		<Style>FMB_ConfirmationLabelThird</Style>
	</SuccessPage_ReasonDisplay>

	<SuccessPage_ReasonValueDisplay>
		<Type>Display</Type>
		<Content>
			<mba:out name="BILL_DATE" object="cache" />
		</Content>
		<Style>FMB_ConfirmationLabelSecond</Style>
	</SuccessPage_ReasonValueDisplay>

	<seperator>
		<Type>Image</Type>
		<ImgSrc>seperator.png</ImgSrc>
		<AltText></AltText>
		<Style>FMB_ConfirmationImageTwo</Style>
	</seperator>

	<SuccessPage_ReasonDisplay>
		<Type>Display</Type>
		<Content>Amount Due</Content>
		<Style>FMB_ConfirmationLabelThird</Style>
	</SuccessPage_ReasonDisplay>

	<SuccessPage_ReasonValueDisplay>
		<Type>Display</Type>
		<Content>
			<mba:out name="BilAmtRq" object="cache" />
		</Content>
		<Style>FMB_ConfirmationLabelSecond</Style>
	</SuccessPage_ReasonValueDisplay>

	<seperator>
		<Type>Image</Type>
		<ImgSrc>seperator.png</ImgSrc>
		<AltText></AltText>
		<Style>FMB_ConfirmationImageTwo</Style>
	</seperator>

	<SuccessPage_ReasonDisplay>
		<Type>Display</Type>
		<Content>Due Date</Content>
		<Style>FMB_ConfirmationLabelThird</Style>
	</SuccessPage_ReasonDisplay>

	<SuccessPage_ReasonValueDisplay>
		<Type>Display</Type>
		<Content>
			<mba:out name="DUE_DATE" object="cache" />
		</Content>
		<Style>FMB_ConfirmationLabelSecond</Style>
	</SuccessPage_ReasonValueDisplay>

	<seperator>
		<Type>Image</Type>
		<ImgSrc>seperator.png</ImgSrc>
		<AltText></AltText>
		<Style>FMB_ConfirmationImageTwo</Style>
	</seperator>

	<ButtonReject>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value>Reject</Value>
		<Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
		<ImgSrc>cancel_normal.png</ImgSrc>
		<Target Action="Submit"></Target>
		<Frame X="70" Y="130" Width="80" Height="30" />
	</ButtonReject>

	<ButtonAccept>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value>Accept</Value>
		<Style>FMB_10.2.1_ReportLostCard_CancelButton</Style>
		<ImgSrc>logout_plain.png</ImgSrc>
		<Target Action="Submit"></Target>
		<Frame X="170" Y="130" Width="80" Height="30" />
	</ButtonAccept>

	<HiddenDisplayCount>
		<Type>HiddenDisplay</Type>
		<Content>${count}</Content>
		<Style>FMB_ConfirmationLabelFourth</Style>
	</HiddenDisplayCount>

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
</iPhone_PendingBillDetails>