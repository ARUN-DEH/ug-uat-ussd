<%@ include file="CommonInclude.jsp" %>
<iPhone_ViewCompletePmtDateCriteria>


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


	<DashBoard_MainHeader>
		<Type>Image</Type>
		<ImgSrc>tobbar_bg.png</ImgSrc>
		<AltText></AltText>
		<Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
	</DashBoard_MainHeader>

	<DashBoard_MainHeaderDisplay>
		<Type>Display</Type>
		<Content>View Payment Details</Content>
		<Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
	</DashBoard_MainHeaderDisplay>



	<DashBoard_HelpButton>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value></Value>
		<Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
		<ImgSrc>faq_btn.png</ImgSrc>
		<Target Action="New">
			FMB_10.2.1_Accounts_SearchTransactions
		</Target>
	</DashBoard_HelpButton>

	<DashBoard_SearchButton>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value></Value>
		<Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
		<ImgSrc>More_icon.png</ImgSrc>
		<Target Action="Submit"></Target>
	</DashBoard_SearchButton>

<mba:mbparam/>

	<SearchTransactionsFormGenericView border="1">
		<Type>Table</Type>
		<Style></Style>
		<Mode View="GenericView" X="10" Y="50" Width="300" Height="170" />
		<Rec1>
			<Frame X="10" Y="50" Width="300" Height="170" Style="" />
			<Column1>

				<FirstHeaderImage>
					<Type>Image</Type>
					<ImgSrc>bg1.png</ImgSrc>
					<AltText></AltText>
					<Frame X="0" Y="0" Width="300" Height="140" />
					<Style>
						FMB_10.2.1_SearchTransaction_GenericBGImage
					</Style>
				</FirstHeaderImage>


				<FromAccountDisplay>
					<Type>Display</Type>
					<Content>From </Content>
					<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					<Frame X="10" Y="0" Width="100" Height="30" />

				</FromAccountDisplay>

				<FromDisplayValue>
					<Type>Display</Type>
					<Content><mba:out name="FROM_DISPLAY" object="cache" entity="ACCOUNTID"/></Content>
					<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					<Frame X="100" Y="0" Width="100" Height="30" />

				</FromDisplayValue>


				<ToAccountDisplay>
					<Type>Display</Type>
					<Content>To </Content>
					<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					<Frame X="10" Y="30" Width="100" Height="30" />

				</ToAccountDisplay>

				<!-- masking removed during CR33  --> <!-- 1024 recon -->
				<ToAccountDisplayValue>
					<Type>Display</Type>
					<Content><mba:out name="TO_DISPLAY" object="cache"/></Content>
					<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					<Frame X="100" Y="30" Width="100" Height="30" />

				</ToAccountDisplayValue>


				<DateDisplay>
					<Type>Display</Type>
					<Content>Date </Content>
					<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					<Frame X="10" Y="60" Width="100" Height="30" />

				</DateDisplay>

				<TXN_DATE_FROM>
					<Type>Date</Type>
					<Title></Title>
					<Rqd></Rqd>
					<ValidationEnabled>False</ValidationEnabled>
					<Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
					<Placeholder></Placeholder>
					<Frame X="100" Y="60" Width="95" Height="30" />

				</TXN_DATE_FROM>

				<TXN_DATE_TO>
					<Type>Date</Type>
					<Title></Title>
					<Rqd></Rqd>
					<ValidationEnabled>False</ValidationEnabled>
					<Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
					<Placeholder></Placeholder>
					<Frame X="200" Y="60" Width="95" Height="30" />
				</TXN_DATE_TO>

			  <CancelRq>
					<Type>Button</Type>
					<DisplayType>Image</DisplayType>
					<Value>Cancel</Value>
					<Style>
						FMB_10.2.1_SearchTransactions_CancelButton
					</Style>
					<ImgSrc>cancel_normal.png</ImgSrc>
					<Target Action="Back">iPhone_PaymentMenu</Target>
					<Frame X="100" Y="105" Width="55" Height="27" />
				</CancelRq>

				<CompletePmtReq>
					<Type>Button</Type>
					<DisplayType>Image</DisplayType>
					<Value>Go</Value>
					<Style>
						FMB_10.2.1_SearchTransactions_GoButton
					</Style>
					<ImgSrc>go_normal.png</ImgSrc>
					<Target Action="Submit"></Target>
					<Frame X="170" Y="105" Width="45" Height="27" />
				</CompletePmtReq>				


			</Column1>


		</Rec1>
	</SearchTransactionsFormGenericView>
	
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

</iPhone_ViewCompletePmtDateCriteria>