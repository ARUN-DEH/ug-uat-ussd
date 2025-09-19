<%@ include file="CommonInclude.jsp" %>
<FPUserId>
	<NavigationHeader>
		<Type>Navigation</Type>
		<Title></Title>
		<ImgSrc>Finacle_Logo.png</ImgSrc>
		<Style></Style>
	</NavigationHeader>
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
     <Content>Forgot Transaction Password</Content>
     <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
     </DashBoard_MainHeaderDisplay>
     
     <DashBoard_SearchButton>
     <Type>Button</Type>
     <DisplayType>Image</DisplayType>
     <Value></Value>
     <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
     <ImgSrc>More_icon.png</ImgSrc>
     <Target Action="Submit"></Target>
     </DashBoard_SearchButton>
     
          <HelpButton>
                  <Type>Button</Type>
                  <DisplayType>Image</DisplayType>
                  <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
                  <ImgSrc>faq_btn.png</ImgSrc>
                  <Target Action="New">NonLoggedInnContextHelp_Android_Iphone&amp;helpPage=FPUserId&amp;__AUTHENTICATE__=true&amp;USER_TYPE=1&amp;AUTHENTICATION_REQUEST=True</Target>
         </HelpButton>


	<SuccessPageForm_GenericView border="0">
		<Type>Table</Type>
		<Style></Style>
		<Mode View="GenericView" X="5" Y="40" Width="300" height="220" />
		<Canvas>
			<Frame X="10" Y="40" Width="300" Height="140" Style="" />
			<Column1>

				<GenericViewBackgroundImage>
					<Type>Image</Type>
					<ImgSrc>bg1.png</ImgSrc>
					<AltText>Secure Lock</AltText>
					<Frame X="0" Y="0" Width="300" Height="380" />
					<Style>LockImageStyle</Style>
				</GenericViewBackgroundImage>


				<OldPwdDisplay>
					<Type>Display</Type>
					<Content>User Id</Content>
					<Style>10.2.1_TransactionList_HeaderLabel</Style>
					<Frame X="15" Y="-5" Width="200" Height="60" />
				</OldPwdDisplay>



				<CorpId>
					<Type>Text</Type>
					<Title></Title>
					<Rqd>True</Rqd>
					<Style>FMB_10.2.1_ReportLostCardTxnPwdField</Style>
					<Placeholder></Placeholder>
					<Frame X="15" Y="35" Width="250" Height="30" />
				</CorpId>


				<SubmitRq>
					<Type>Button</Type>
					<DisplayType>Image</DisplayType>
					<Value>Continue</Value>
					<Style>10.2.1_SuccessPage_OK_ButtonStyle</Style>
					<ImgSrc>logout_plain.png</ImgSrc>
					<Target Action="Submit"></Target>

					<Frame X="105" Y="80" Width="80" Height="30" />
				</SubmitRq>


			</Column1>
		</Canvas>
	</SuccessPageForm_GenericView>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>

</FPUserId>