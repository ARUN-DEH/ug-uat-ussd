<%@ include file="CommonInclude.jsp" %>
<iPhone_BillPaymentInitiation>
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
		<Content>Bill Payments</Content>
		<Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
	</DashBoard_MainHeaderDisplay>

	<!--<DashBoard_HelpButton>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value></Value>
		<Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
		<ImgSrc>faq_btn.png</ImgSrc>
		<Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
	</DashBoard_HelpButton>-->
	
	<mba:Help/>

	<DashBoard_SearchButton>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value></Value>
		<Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
		<ImgSrc>More_icon.png</ImgSrc>
		<Target Action="Submit"></Target>
	</DashBoard_SearchButton>

	<SearchTransactionsFormGenericView
		border="1">
		<Type>Table</Type>
		<Style></Style>
		<Mode View="GenericView" X="9" Y="40" Width="300" Height="300" />
		<Rec1>
			<Frame X="9" Y="40" Width="300" Height="300" Style="" />
			<Column1>
				<FirstHeaderImage>
					<Type>Image</Type>
					<ImgSrc>bg1.png</ImgSrc>
					<AltText></AltText>
					<Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
					<Frame X="0" Y="0" Width="300" Height="295" />
				</FirstHeaderImage>

				<CurrecnyDisplay>
					<Type>Display</Type>
					<Content>Currency</Content>
					<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					<Frame X="5" Y="45" Width="100" Height="30" />
				</CurrecnyDisplay>

				<TXN_CRN>
					<Type>Options</Type>
					<Title></Title>
					<Rqd></Rqd>
					<Options>
						<mba:forEach items="${ValueObject3}" var="cocd">
							<Option>
								<Content><mba:out value="${cocd.description}" /></Content>
								<Value><mba:out value="${cocd.code}" /></Value>
							</Option>
						</mba:forEach>
					</Options>
					<Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
					<Placeholder></Placeholder>
					<Frame X="90" Y="10" Width="100" Height="35" />
				</TXN_CRN>

				<ToBillerDisplay>
					<Type>Display</Type>
					<Content>To</Content>
					<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					<Frame X="5" Y="80" Width="100" Height="40" />
				</ToBillerDisplay>

				<ToBillerName>
					<Type>Display</Type>
					<Content>
						<mba:out name="BILLER_NICK_NAME" object="cache" />
					</Content>
					<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					<Frame X="90" Y="80" Width="100" Height="40" />
				</ToBillerName>

				<AmountDisplay>
					<Type>Display</Type>
					<Content>Amount</Content>
					<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					<Frame X="5" Y="110" Width="100" Height="40" />
				</AmountDisplay>

				<AmountDisplayValue>
					<Type>Display</Type>
					<Content>
						<mba:out name="BilAmtRq" object="cache" />
					</Content>
					<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					<Frame X="90" Y="110" Width="100" Height="40" />
				</AmountDisplayValue>

				<DateDisplay>
					<Type>Display</Type>
					<Content>Due Date</Content>
					<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					<Frame X="5" Y="145" Width="100" Height="30" />

				</DateDisplay>

				<FromDateDropdown>
					<Type>Display</Type>
					<Content>
						<mba:out name="DUE_DATE" object="cache" />
					</Content>
					<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					<Frame X="90" Y="138" Width="100" Height="40" />
				</FromDateDropdown>
				<DateDisplay>
                    <Type>Display</Type>
                    <Content>Txn. Date</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="175" Width="100" Height="30" />
                </DateDisplay>
                
                <TXN_DATE>
                    <Type>Date</Type>
                    <Title></Title>
                    <DefDay> </DefDay>
                    <DefMonth> </DefMonth>
                    <DefYear></DefYear>                    
                    <Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
                    <Placeholder></Placeholder>
                    <Frame X="90" Y="177" Width="100" Height="27" />
                </TXN_DATE> 

				<TextRemarksDisplay>
					<Type>Display</Type>
					<Content>Remarks</Content>
					<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					<Frame X="5" Y="205" Width="100" Height="40" />
				</TextRemarksDisplay>

				<TextRemarks>
					<Type>Text</Type>
					<Title></Title>
					<Rqd></Rqd>
					<Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
					<Placeholder></Placeholder>
					<Size>25</Size>
					<Frame X="90" Y="210" Width="185" Height="30" />
				</TextRemarks>

				<ButtonContinue>
					<Type>Button</Type>
					<DisplayType>Image</DisplayType>
					<Value>Continue</Value>
					<Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
					<ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
					<Target Action="Submit"></Target>
					<Frame X="150" Y="255" Width="70" Height="30" />
				</ButtonContinue>

				<ButtonCancel>
					<Type>Button</Type>
					<DisplayType>Image</DisplayType>
					<Value>Cancel</Value>
					<Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
					<ImgSrc>cancel_normal.png</ImgSrc>
					<Target Action="Back"></Target>
					<Frame X="75" Y="255" Width="70" Height="30" />
				</ButtonCancel>
			</Column1>
		</Rec1>
	</SearchTransactionsFormGenericView>

	<INITOR_ACCOUNT>
		<Type>Custom</Type>
		<mba:forEach items="${ValueObject1}" var="account">
			<DataTypeName>Select Account</DataTypeName>
			<Data>
				<Title><mba:out value="${account.accountNumber}" entity="ACCOUNTID"/></Title>
				<Value><mba:out value="${account.accountNumber}" />|<mba:out value="${account.accountType}" />|<mba:out value="${account.bankCode}" />|<mba:out value="${account.branchCode}" />|<mba:out value="${account.currencyCode}" />|<mba:out value="${account.accountNickName}" /></Value>
			</Data>
		</mba:forEach>
	</INITOR_ACCOUNT>

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
</iPhone_BillPaymentInitiation>