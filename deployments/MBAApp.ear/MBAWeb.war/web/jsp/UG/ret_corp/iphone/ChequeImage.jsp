<%@ include file="CommonInclude.jsp" %>
<ChequeImage>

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

	<!-- <BackButton>
		<Type>Button</Type>
		<DisplayType>NavigationButton</DisplayType>
		<Alignment>Left</Alignment>
		<Title>Back</Title>
		<ImgSrc>back.png</ImgSrc>
		<Target Action="Cancel"></Target>
		<Style>10.2.1_LogoutButtonStyle_Back</Style>
	</BackButton> -->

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
					<Mode View="GenericView" X="0" Y="0" Width="320" Height="450" />
					<Rec1>
						<Frame X="0" Y="0" Width="320" Height="450" Style="" />
						 <Column1>
						 
				<SuccessPage_AccountDisplay>
                    <Type>Display</Type>
                    <Content>Account No.</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="30" Width="200" Height="60"/>
                </SuccessPage_AccountDisplay>
                
                <SuccessPage_AccountValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="ACCOUNT_ID" object="cache" entity="ACCOUNTID" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="30" Width="200" Height="60"/>
                </SuccessPage_AccountValueDisplay>
                      
                <SuccessPage_ChequeDisplay>
                    <Type>Display</Type>
                    <Content>Cheque No.</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="60" Width="200" Height="60"/>
                </SuccessPage_ChequeDisplay>
                
                <SuccessPage_ToAccountValueDisplay>
                    <Type>Display</Type>
					<mba:choose>
						<mba:when test="${CHQ ne 'NA'}">
							<Content>${ValueObject3[CHQ].chequeNumber}</Content>
						</mba:when>
						<mba:otherwise>
							<Content>${CHEQUE_NUMBER}</Content>
						</mba:otherwise>
					</mba:choose>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="60" Width="200" Height="60"/>
                </SuccessPage_ToAccountValueDisplay>
                
                
                <Image>
		<Type>Image</Type>
		<ImgSrc>${IMG_URL};jsessionid=${dispatchsessionkey}?CMS_DOC_NAME=${CMSDOC_NAME}</ImgSrc>
		<AltText></AltText>
		<Frame X="0" Y="120" Width="320" Height="270" />
                    <Style></Style>
              
	</Image>
    
    <Ok_Button>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>OK</Value>
                    <Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Back"></Target>
                    <Frame X="130" Y="400" Width="60" Height="30"/>
                </Ok_Button>
	
	 </Column1>
	
	</Rec1>
	
	
	
	
	 
                
                
				</SearchTransactionsFormGenericView>
				
				
				   
				

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>

</ChequeImage>