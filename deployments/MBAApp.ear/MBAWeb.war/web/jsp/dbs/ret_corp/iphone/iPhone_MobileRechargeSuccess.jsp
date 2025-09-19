<%@ include file="CommonInclude.jsp" %>
<iPhone_MobileRechargeSuccess>
	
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

	<mba:mbparam/>




	<DashBoard_MainHeader>
		<Type>Image</Type>
		<ImgSrc>tobbar_bg.png</ImgSrc>
		<AltText></AltText>
		<Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
	</DashBoard_MainHeader>

	<DashBoard_MainHeaderDisplay>
		<Type>Display</Type>
		<Content>Account Transfer</Content>
		<Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
	</DashBoard_MainHeaderDisplay>



	

	<SuccessPage_SuccessMessagebackgroundDisplay>
		<Type>Image</Type>
		<ImgSrc>topstrip.png</ImgSrc>
		<AltText></AltText>
		<Style>10.2.1_SuccessPage_Message_ButtonStyle</Style>
	</SuccessPage_SuccessMessagebackgroundDisplay>
	
	<SuccessDisplay>
		<Type>Display</Type>
		<Content><mba:out name="SUCCESS_MSG" object="cache"/></Content>
		<Style>10.2.1_SuccessPage_HeaderLabel1</Style>
        </SuccessDisplay>
                                                                                      
        
	<ButtonOK>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value>OK</Value>
		<Style>10.2.1_SuccessPage_OK_ButtonStyle3</Style>
		<ImgSrc>logout_plain.png</ImgSrc>
		<Target Action="Back">iPhone_DashboardPage</Target>
	</ButtonOK>

	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>


</iPhone_MobileRechargeSuccess>