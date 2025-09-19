<%@ include file="CommonInclude.jsp" %>
<iPhone_InitiateSingleRecurringPaymentsView>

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

	<!--<DashBoard_HelpButton>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value></Value>
		<Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
		<ImgSrc>faq_btn.png</ImgSrc>
		<Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
	</DashBoard_HelpButton>-->
	
	<mba:Help/>
<mba:favorite/>
	<DashBoard_SearchButton>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value></Value>
		<Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
		<ImgSrc>More_icon.png</ImgSrc>
		<Target Action="Submit"></Target>
	</DashBoard_SearchButton>

	<AccountTransferSegment>
		<Type>SegmentControl</Type>
		<SegmentFrame X="10" Y="35" Width="300" Height="35" />
		<TargetFrame X="0" Y="75" Width="320" Height="250" />
		<Style>FMB_10.2.1_TransferSegment</Style>
		<Segments>

			<Segment>
				<Title>Single Time</Title>
				<Selected>1</Selected>

				<SearchTransactionsFormGenericView border="1">
					<Type>Table</Type>
					<Style></Style>
					<Mode View="GenericView" X="10" Y="0" Width="300" Height="190" />
					<Rec1>
						<Frame X="5" Y="0" Width="300" Height="190" Style="" />
						<Column1>

							<FirstHeaderImage>
								<Type>Image</Type>
								<ImgSrc>bg1.png</ImgSrc>
								<AltText></AltText>
								<Frame X="0" Y="0" Width="300" Height="190" />
								<Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
							</FirstHeaderImage>

							<DateDisplay>
								<Type>Display</Type>
								<Content>Date</Content>
								<Style>FMB_10.2.1_NormalDisplayStyle</Style>
								<Frame X="10" Y="90" Width="100" Height="30" />
							</DateDisplay>

							<TXN_DATE_FROM>
								<Type>Date</Type>
								<Title></Title>
								<Rqd></Rqd>
								<DefDay></DefDay>
								<DefMonth></DefMonth>
								<DefYear></DefYear>
								<Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
								<Placeholder></Placeholder>
								<ValidationEnabled>False</ValidationEnabled>
								<Frame X="95" Y="90" Width="90" Height="30" />
							</TXN_DATE_FROM>

							<TXN_DATE_TO>
								<Type>Date</Type>
								<Title></Title>
								<Rqd></Rqd>
								<DefDay></DefDay>
								<DefMonth></DefMonth>
								<DefYear></DefYear>
								<Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
								<ValidationEnabled>False</ValidationEnabled>
								<Placeholder></Placeholder>
								<Frame X="195" Y="90" Width="90" Height="30" />
							</TXN_DATE_TO>

							<ButtonSngGo>
								<Type>Button</Type>
								<DisplayType>Image</DisplayType>
								<Value>Go</Value>
								<Style>FMB_10.2.1_SearchTransactions_GoButton</Style>
								<ImgSrc>go_normal.png</ImgSrc>
								<Target Action="Submit"></Target>
								<Frame X="170" Y="130" Width="45" Height="27" />
							</ButtonSngGo>

							<ButtonCancel>
								<Type>Button</Type>
								<DisplayType>Image</DisplayType>
								<Value>Cancel</Value>
								<Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
								<ImgSrc>cancel_normal.png</ImgSrc>
								<Target Action="Back">iPhone_PaymentMenu</Target>
								<Frame X="100" Y="130" Width="55" Height="27" />
							</ButtonCancel>

						</Column1>

					</Rec1>
				</SearchTransactionsFormGenericView>

				<DEBIT_ACCOUNT>
					<Type>Custom</Type>
					<DataTypeName>Select Account</DataTypeName>
					<Data>
					<mba:forEach items="${ValueObject1}" var="account" varStatus="position">
					
						<Title><mba:out value="${account.accountNumber}" entity="ACCOUNTID"/></Title>
						<Value>${position.index}</Value>
					
					</mba:forEach>
					</Data>
				</DEBIT_ACCOUNT>

				<CREDIT_ACCOUNT>
					<Type>Custom</Type>
					<DataTypeName>Select Biller</DataTypeName>
					<Data>
					<mba:forEach items="${ValueObject2}" var="biller" varStatus="position">
					
						<Title><mba:out value="${biller.billerNickName}" /></Title>
						<Title>${position.index}</Title>
					
					</mba:forEach>
					</Data>
				</CREDIT_ACCOUNT>

			</Segment>

			<Segment>
				<Title>Recurring</Title>
				<Selected>0</Selected>

				<SearchTransactionsFormGenericView border="1">
					<Type>Table</Type>
					<Style></Style>
					<Mode View="GenericView" X="10" Y="0" Width="300" Height="190" />
					<Rec1>
						<Frame X="5" Y="0" Width="300" Height="190" Style="" />
						<Column1>

							<FirstHeaderImage>
								<Type>Image</Type>
								<ImgSrc>bg1.png</ImgSrc>
								<AltText></AltText>
								<Frame X="0" Y="0" Width="300" Height="190" />
								<Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
							</FirstHeaderImage>

							<DateDisplay>
								<Type>Display</Type>
								<Content>Date</Content>
								<Style>FMB_10.2.1_NormalDisplayStyle</Style>
								<Frame X="10" Y="90" Width="100" Height="30" />
							</DateDisplay>

							<TXN_DATE_FROM>
								<Type>Date</Type>
								<Title></Title>
								<Rqd></Rqd>
								<DefDay></DefDay>
								<DefMonth></DefMonth>
								<DefYear></DefYear>
								<Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
								<Placeholder></Placeholder>
								<ValidationEnabled>False</ValidationEnabled>
								<Frame X="95" Y="90" Width="90" Height="30" />
							</TXN_DATE_FROM>

							<TXN_DATE_TO>
								<Type>Date</Type>
								<Title></Title>
								<Rqd></Rqd>
								<DefDay></DefDay>
								<DefMonth></DefMonth>
								<DefYear></DefYear>
								<Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
								<Placeholder></Placeholder>
								<ValidationEnabled>False</ValidationEnabled>
								<Frame X="195" Y="90" Width="90" Height="30" />
							</TXN_DATE_TO>

							<ButtonRecGo>
								<Type>Button</Type>
								<DisplayType>Image</DisplayType>
								<Value>Go</Value>
								<Style>FMB_10.2.1_SearchTransactions_GoButton</Style>
								<ImgSrc>go_normal.png</ImgSrc>
								<Target Action="Submit"></Target>
								<Frame X="170" Y="130" Width="45" Height="27" />
							</ButtonRecGo>

							<ButtonCancel>
								<Type>Button</Type>
								<DisplayType>Image</DisplayType>
								<Value>Cancel</Value>
								<Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
								<ImgSrc>cancel_normal.png</ImgSrc>
								<Target Action="Back">iPhone_PaymentMenu</Target>
								<Frame X="100" Y="130" Width="55" Height="27" />
							</ButtonCancel>

						</Column1>

					</Rec1>
				</SearchTransactionsFormGenericView>

				<%-- The below tag is changed from INITOR_ID to INITOR_VIEWPAYMENT to handle styling issues
				at client side. However the selected value is sent to server with INITOR_ID as param name --%>
				<DEBIT_ACCOUNT>
					<Type>Custom</Type>
					
					<DataTypeName>Select Account</DataTypeName>
					
					<Data>					
					<mba:forEach items="${ValueObject1}" var="account" varStatus="position">
						<Title><mba:out value="${account.accountNumber}" entity="ACCOUNTID"/></Title>
						<Value>${position.index}</Value>
					</mba:forEach>
					</Data>
				</DEBIT_ACCOUNT>

				<%-- The below tag is changed from BENF_ID to BENF_VIEWPAYMENT to handle styling issues
				at client side. However the selected value is sent to server with BENF_VIEWPAYMENT as param name --%>
				<CREDIT_ACCOUNT>
					<Type>Custom</Type>
					
					<DataTypeName>Select Biller</DataTypeName>
					<Data>					
				<mba:forEach items="${ValueObject2}" var="biller" varStatus="position">
					
						<Title><mba:out value="${biller.billerNickName}" /></Title>
						<Title>${position.index}</Title>
					
					</mba:forEach>
					</Data>
				</CREDIT_ACCOUNT>

			</Segment>

		</Segments>

	</AccountTransferSegment>

</iPhone_InitiateSingleRecurringPaymentsView>