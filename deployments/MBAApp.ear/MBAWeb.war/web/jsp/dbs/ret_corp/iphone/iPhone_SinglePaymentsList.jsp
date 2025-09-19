<%@ include file="CommonInclude.jsp" %>
<iPhone_SinglePaymentsList>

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

	<mba:Help/>
	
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

	 <TransactionList_RefernceId>
        <Type>Display</Type>
        <Content>Reference Id</Content>
        <Style>FMB_10.2.1_Accounts_TransactionList_RecentDisplay_Black</Style>
    </TransactionList_RefernceId>
	<TransactionList_Date>
		<Type>Display</Type>
		<Content>Date</Content>
        <Style>AAAA_Date</Style>
	</TransactionList_Date>

	<TransactionList_Description>
		<Type>Display</Type>
		<Content>Amount</Content>
        <Style>AAAA_Amount</Style>
	</TransactionList_Description>

	<TransactionList_CrDr>
		<Type>Display</Type>
		<Content>Status</Content>
        <Style>AAAA_Status</Style>
	</TransactionList_CrDr>

	<TransactionList_MainTable border="0.1">
		<Type>Table</Type>
		<Style></Style>
		<Mode View="GenericViewInTable" X="4" Y="56" Width="312" Height="240" />
		<mba:forEach items="${ValueObject3}" var="payment" varStatus="position">
		<Rec1>
			<Frame X="0" Y="0" Width="312" Height="24"
				Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray"
				TargetURL="iPhoneSinglePaymentDetailURLRq&amp;position=${position.index}" />
			<Column1>
				<ReferenceId>
                	<Type>Display</Type>
                	<!--1024 recon start-->
                	<mba:choose>
		    
		    					<mba:when test="${payment.hostReferenceNumber ne ''}">
		    					
		    					<Content><mba:out value="${payment.hostReferenceNumber}" /></Content>
		    					
		    					</mba:when>
		    					
		    					<mba:otherwise>
		    					<Content><mba:out value="${payment.referenceId}"/></Content>  <!-- this line alone existed in 1025 and 1024 -->
		    					</mba:otherwise>
		    					
					</mba:choose>
                	 <!--1024 recon end-->
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="10" Y="-1" Width="50" Height="27"/>
                </ReferenceId>
				<TransactionList_Date>
					<Type>Display</Type>
					<Content><mba:out value="${payment.transactionDate}"/></Content>
					<Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray
					</Style>
					<Frame X="90" Y="-1" Width="60" Height="27"/>
				</TransactionList_Date>

				<TransactionList_Amount>
					<Type>Display</Type>
					<Content><mba:out value="${payment.totalAmount}"/> <mba:out value="${payment.transactionCurrency}"/></Content>
					<Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray
					</Style>
					<Frame X="170" Y="-1" Width="75" Height="27"/>
				</TransactionList_Amount>

				<TransactionList_Status>
					<Type>Display</Type>
					<Content><mba:out value="${payment.transactionStatusDescription}"/></Content>
					<Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray
					</Style>
					<Frame X="240" Y="-1" Width="60" Height="27"/>
				</TransactionList_Status>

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
	
</iPhone_SinglePaymentsList>