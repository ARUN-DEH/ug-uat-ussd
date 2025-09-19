<%@ include file="CommonInclude.jsp" %>
<iPhone_IncompletePmtResults>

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

   <mba:mbparam/>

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

	<mba:Help/>

	<DashBoard_Search>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value></Value>
		<Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
		<ImgSrc>search.png</ImgSrc>
		<Target Action="New">iPhone_ViewIncompletePmtDateCriteria</Target>
	</DashBoard_Search>

	<DashBoard_SearchButton>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value></Value>
		<Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
		<ImgSrc>More_icon.png</ImgSrc>
		<Target Action="Submit"></Target>
	</DashBoard_SearchButton>


	<TransactionList_Description>
		<Type>Image</Type>
		<ImgSrc>recent_trans.png</ImgSrc>
		<AltText></AltText>
		<Style>FMB_10.2.1_Accounts_SeachTransaction_HeaderTwo</Style>
	</TransactionList_Description>

	<TransactionList_Date>
		<Type>Display</Type>
		<Content>Date </Content>
		<Style>
			FMB_10.2.1_Accounts_TransactionList_RecentDisplay_Black
		</Style>
	</TransactionList_Date>

	<TransactionList_Description>
		<Type>Display</Type>
		<Content>Amount </Content>
		<Style>FMB_10.2.1_CheckPage_checkNumberTwo</Style>
	</TransactionList_Description>

	<TransactionList_CrDr>
		<Type>Display</Type>
		<Content>Status </Content>
		<Style>FMB_10.2.1_CheckPage_AmountTwo</Style>
	</TransactionList_CrDr>





	<TransactionList_MainTable border="0.1">
		<Type>Table</Type>
		<Style></Style>
		<Mode View="GenericViewInTable" X="4" Y="56" Width="312"
			Height="240" />
	<mba:forEach items="${ValueObject3}" var="txnRecords" varStatus="position">
		<Rec1>
			<Frame X="0" Y="0" Width="312" Height="24"
				Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray"			
				TargetURL="iPhone_IncompleteCompletePmtDetails&amp;position=${position.index}" />
				
			<Column1>

				<DateCol>
					<Type>Display</Type>
					<Content><mba:out value="${txnRecords.txnDate}"/></Content>
					<Style>
						FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray
					</Style>
					<Frame X="10" Y="-1" Width="100" Height="27" />
				</DateCol>

				<AmountCol>
					<Type>Display</Type>
					<Content><mba:out value="${txnRecords.amountWithCurr}"/></Content>
					<Style>
						FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray
					</Style>
					<Frame X="97" Y="-1" Width="90" Height="27" />
				</AmountCol>

				<StatusCol>
					<Type>Display</Type>
					<Content><mba:out value="${txnRecords.txnStatus}"/></Content>
					<Style>
						FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray
					</Style>
					<Frame X="200" Y="-1" Width="100" Height="27" />
				</StatusCol>


				<AccessoryImage>
					<Type>Image</Type>
					<ImgSrc>arrow.png</ImgSrc>
					<AltText></AltText>
					<Style></Style>
					<Frame X="290" Y="5" Width="7" Height="10" />
				</AccessoryImage>



			</Column1>
		</Rec1>
     </mba:forEach>		

	</TransactionList_MainTable>

<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

</iPhone_IncompletePmtResults>

