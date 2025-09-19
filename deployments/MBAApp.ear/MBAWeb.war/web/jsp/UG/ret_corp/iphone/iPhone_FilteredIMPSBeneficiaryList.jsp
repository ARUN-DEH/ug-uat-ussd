<%@ include file="CommonInclude.jsp" %>
<iPhone_FilteredIMPSBeneficiaryList>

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

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />

	<DashBoard_MainHeader>
		<Type>Image</Type>
		<ImgSrc>tobbar_bg.png</ImgSrc>
		<AltText></AltText>
		<Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
	</DashBoard_MainHeader>

	<DashBoard_MainHeaderDisplay>
		<Type>Display</Type>
		<Content>Manage Beneficiary</Content>
		<Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
	</DashBoard_MainHeaderDisplay>
	
	<mba:Help/>
	
	<TransactionList_MainTable border="0.1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericViewInTable" X="4" Y="40" Width="312" Height="245"/>
        
         <mba:forEach items="${ValueObject4}" var="benfList" varStatus="position">
         <mba:if test="${not empty benfList.benNickName}">
<c:set var="count" value="1" />
        <Rec1>
            <Frame X="0" Y="0" Width="312" Height="40" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" TargetURL="ViewIMPSBeneficiaryDetails&amp;ValueObject10=${position.index}"/>
            <Column1>
            
                <Account_NickName>
                    <Type>Display</Type>
                    <Content><mba:out value="${benfList.benNickName}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="15" Y="2" Width="100" Height="27"/>
                </Account_NickName>
                              
                <ArrowImage>
                        <Type>Image</Type>
                        <ImgSrc>arrow.png</ImgSrc>
                        <AltText></AltText>
                        <Style>10.2.1_Dashboard_WelcomeImageStyle</Style>
                        <Frame X="290" Y="15" Width="7" Height="10"/>
                </ArrowImage>
                       
            </Column1>
        </Rec1>
       </mba:if>
        </mba:forEach>
            <mba:if test="${count!='1'}">
<Text>
				<Type>CenterDisplay</Type>
				<Content>No IMPS Beneficiaries found for this search criteria</Content>
			</Text>
</mba:if>         
    </TransactionList_MainTable>

</iPhone_FilteredIMPSBeneficiaryList>