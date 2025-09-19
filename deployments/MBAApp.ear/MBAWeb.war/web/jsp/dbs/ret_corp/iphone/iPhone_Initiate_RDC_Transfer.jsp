<%@ include file="CommonInclude.jsp" %>
<iPhone_Initiate_RDC_Transfer>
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
		<Target Action="Logout">iPhone_LoginTabRq.xml</Target>
		<Style>10.2.1_LogoutButtonStyle</Style>
	</LogoutButton>

	<BackButton>
		<Type>Button</Type>
		<DisplayType>NavigationButton</DisplayType>
		<Alignment>Left</Alignment>
		<Title>Back</Title>
		<ImgSrc>back.png</ImgSrc>
		<mba:choose>
			<mba:when test="${BUILD_TYPE eq 'OTP'}">
      		 	<Target Action="New">iPhone_UserHomeTabPage</Target>
     	 	</mba:when>
      		<mba:otherwise>
      		 	<Target Action="New">iPhone_UserHomeTabPagePWD</Target>
      		</mba:otherwise>
     	</mba:choose>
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
		<Content>Remote Deposit</Content>
		<Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
	</DashBoard_MainHeaderDisplay>

	<mba:favorite />
	<mba:Help />

	<DashBoard_SearchButton>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value></Value>
		<Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
		<ImgSrc>More_icon.png</ImgSrc>
		<Target Action="Submit"></Target>
	</DashBoard_SearchButton>

	<SearchTransactionsFormGenericView border="1">
		<Type>Table</Type>
		<Style></Style>
		<Mode View="GenericView" X="0" Y="0" Width="320" Height="400" />
		<Rec1>
			<Frame X="0" Y="0" Width="320" Height="400" Style="" />
			
			<Column1>
			<BtnDepositCheck>
					<Type>Button</Type>
					<DisplayType>Image</DisplayType>
					<Value>Deposit Check</Value>
					<Style>FMB_10.2.1_RDC_Header_Buttons</Style>
					<ImgSrc>list.png</ImgSrc>
					<Frame X="0" Y="30" Width="160" Height="35" />
			</BtnDepositCheck>
				<BtnViewDepositCheck>
					<Type>Button</Type>
					<DisplayType>Image</DisplayType>
					<Value>View Deposited Check</Value>
					<Style>FMB_10.2.1_RDC_Header_Buttons</Style>
					<ImgSrc>list.png</ImgSrc>
					<Target Action="New">ViewChequeList_RDC_Transfer</Target>
					<Frame X="160" Y="30" Width="160" Height="35" />
				</BtnViewDepositCheck>
				<Line1>
					<Type>Image</Type>
					<ImgSrc>blue_selected.png</ImgSrc>
					<AltText></AltText>
					<UMEEnabled>True</UMEEnabled>
					<DisplayStyle>IMG</DisplayStyle>
					<Frame X="0" Y="62" Width="160" Height="3" />								
				</Line1>
				<DepositTo>
					<Type>Display</Type>
					<Content>Deposit To</Content>
					<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					<Frame X="8" Y="90" Width="150" Height="12" />130
				</DepositTo>
				<DEPOSIT_ACCOUNT>
					<Type>Options</Type>
					<Title></Title>
					<Rqd></Rqd>
					<Options>
						<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
							<Option>
								<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/> - ${accounts.accountNickName}</Content>
								<Value>${position.index}</Value>
								<Selected><mba:if test="${position.index == '0'}">1</mba:if></Selected>
							</Option>
						</mba:forEach>
					</Options>
					<Style>RDC_Dropdown</Style>
					<Placeholder></Placeholder>
					<Frame X="8" Y="90" Width="290" Height="25" />
				</DEPOSIT_ACCOUNT>
				
				<AmountDisplay>
					<Type>Display</Type>
					<Content>Amount</Content>
					<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					<Frame X="85" Y="160" Width="150" Height="12" />130
				</AmountDisplay>

				<ENTRY_AMT>
					<Type>Number</Type>
					<Title></Title>
					<Rqd></Rqd>
					<Value></Value>
					<Size></Size>
					<Style>FMB_10.2.1_SearchTransactions_TextStyle_RDC</Style>
					<Placeholder>0.00</Placeholder>
					<Frame X="85" Y="185" Width="220" Height="25" />152
				</ENTRY_AMT>

				<CurrecnyDisplay>
					<Type>Display</Type>
					<Content>Currency</Content>
					<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					<Frame X="8" Y="160" Width="292" Height="12" />178
				</CurrecnyDisplay>

				<TXN_CRN>
					<Type word-wrap="True">Options</Type>
					<Title></Title>
					<Rqd></Rqd>
					<Options>
						<mba:forEach items="${CRN}" var="cocd">
							<Option>
								<Content><mba:out value="${cocd.description}" /></Content>
								<Value><mba:out value="${cocd.code}" /></Value>
								<Selected><mba:if test="${cocd.code == PRPM_DATA['HOME_CUR_CODE']}">1</mba:if></Selected>
							</Option>
						</mba:forEach>
					</Options>
					<Style>RDC_Dropdown</Style>
					<Placeholder></Placeholder>
					<Frame X="8" Y="160" Width="65" Height="25" />
				</TXN_CRN>
				
				<CaptureChequeImages>
					<Type>Display</Type>
					<Content>Capture Check Images</Content>
					<ImgSrc>RDC_grey.png</ImgSrc>
					<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					<Frame X="8" Y="230" Width="292" Height="12" />
				</CaptureChequeImages>
				
				<Line1>
					<Frame X="8" Y="230" Width="292" Height="2" />
				</Line1>
				
				<BtnCaptureFront>
					<Type>Button</Type>
					<DisplayType>Image</DisplayType>
					<ImgSrc>RDC_grey.png</ImgSrc>
					<Value>Front of Check</Value>
					<Style>FMB_10.2.1_RDC_Capture_Button</Style>
					<backgroundColor>000000</backgroundColor>>
					<Target Action="Submit"></Target>
					<Frame X="8" Y="250" Width="144" Height="25" />
				</BtnCaptureFront>
				<Front_Image>
					<Type>Image</Type>
					<ImgSrc></ImgSrc>
					<AltText></AltText>
					<UMEEnabled>True</UMEEnabled>
					<DisplayStyle>IMG</DisplayStyle>
					<Frame X="8" Y="290" Width="144" Height="60" />								
				</Front_Image>
				<Back_Image>
					<Type>Image</Type>
					<ImgSrc></ImgSrc>
					<AltText></AltText>
					<UMEEnabled>True</UMEEnabled>
					<DisplayStyle>IMG</DisplayStyle>
					<Frame X="160" Y="290" Width="144" Height="60" />								
				</Back_Image>
				
				<BtnCaptureBack>
					<Type>Button</Type>
					<DisplayType>Image</DisplayType>
					<Value>Back of Check</Value>
					<Style>FMB_10.2.1_RDC_Capture_Button</Style>
					<ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
					<Target Action="Submit"></Target>
					<Frame X="160" Y="250" Width="144" Height="25" />
				</BtnCaptureBack>

				<BtnContinue>
					<Type>Button</Type>
					<DisplayType>Image</DisplayType>
					<Value>Continue</Value>
					<Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
					<ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
					<Target Action="Submit"></Target>
					<Frame X="160" Y="370" Width="70" Height="25" />
				</BtnContinue>

				<BtnCancel>
					<Type>Button</Type>
					<DisplayType>Image</DisplayType>
					<Value>Cancel</Value>
					<Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
					<ImgSrc>RDC_grey.png</ImgSrc>
					<Target Action="Back"></Target>
					<Frame X="86" Y="370" Width="70" Height="25" />
				</BtnCancel>

			</Column1>
		</Rec1>
	</SearchTransactionsFormGenericView>

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>

</iPhone_Initiate_RDC_Transfer>