<%@ include file="CommonInclude.jsp" %>
<ChequeImageInquiry>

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

	<BackButton>
		<Type>Button</Type>
		<DisplayType>NavigationButton</DisplayType>
		<Alignment>Left</Alignment>
		<Title>Back</Title>
		<ImgSrc>back.png</ImgSrc>
		<Target Action="Cancel"></Target>
		<Style>10.2.1_LogoutButtonStyle_Back</Style>
	</BackButton>

	<mba:mbparam />


	<DashBoard_MainHeader>
		<Type>Image</Type>
		<ImgSrc>tobbar_bg.png</ImgSrc>
		<AltText></AltText>
		<Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
	</DashBoard_MainHeader>

	<DashBoard_MainHeaderDisplay>
		<Type>Display</Type>
		<Content>Cheque Image</Content>
		<Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
	</DashBoard_MainHeaderDisplay>

	<mba:Help />
	<mba:favorite />

	<SearchTransactionsFormGenericView border="1">
		<Type>Table</Type>
		<Style></Style>
		<Mode View="GenericView" X="0" Y="0" Width="320" Height="400" />
		<Rec1>
			<Frame X="0" Y="0" Width="320" Height="400" Style="" />
			
			<Column1>
			
			<DepositTo>
					<Type>Display</Type>
					<Content>Deposit To</Content>
					<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					<Frame X="10" Y="60" Width="120" Height="12" />130
				</DepositTo>
	
	<ACCOUNT_ID>
		<Type>Options</Type>
		<Options>
			<mba:forEach items="${ValueObject1}" var="accounts"
				varStatus="position">
				<Option>
					<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID" /> - ${accounts.accountNickName}</Content>
					<Value>${accounts.accountNumber}</Value>
					<Selected><mba:if test="${position.index == '0'}">1</mba:if></Selected>
				</Option>
			</mba:forEach>
		</Options>
		<Style>RDC_Dropdown</Style>
		<Placeholder></Placeholder>
		<Frame X="8" Y="55" Width="290" Height="25" />
	</ACCOUNT_ID>

	<AmountDisplay>
					<Type>Display</Type>
					<Content>Cheque Number</Content>
					<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					<Frame X="8" Y="130" Width="150" Height="12" />
				</AmountDisplay>

				<CHEQUE_NUMBER>
					<Type>Number</Type>
					<Title></Title>
					<Rqd></Rqd>
					<Value></Value>
					<Size></Size>
					<Style>FMB_10.2.1_SearchTransactions_TextStyle_RDC</Style>
					<Placeholder>0.00</Placeholder>
					<Frame X="8" Y="145" Width="290" Height="25" />
				</CHEQUE_NUMBER>

	<BtnView>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value>View</Value>
		<Style>FMB_10.2.1_SearchTransactions_GoButton</Style>
		<ImgSrc>make.png</ImgSrc>
		<Target Action="Submit"></Target>
		<Frame X="130" Y="220" Width="60" Height="25" />
	</BtnView>
	
	</Column1>
		</Rec1>
	</SearchTransactionsFormGenericView>

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>

</ChequeImageInquiry>