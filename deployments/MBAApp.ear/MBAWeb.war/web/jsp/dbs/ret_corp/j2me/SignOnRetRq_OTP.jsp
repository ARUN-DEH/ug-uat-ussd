<%@ include file="CommonInclude.jsp" %>

<SignOnRetRq_OTP>
	<Header>Welcome to Mobile Banking</Header>
	<message>
		<Type>Display</Type>
		<Content>Welcome to Finacle Mobile Banking</Content>
		<Style>WFMB</Style>
		<Rqd>True</Rqd>
	</message>
	<Help>
	          <Type>Button</Type>
	          <Value>Help</Value>      
	          <Style>btnhelp</Style>
	          <ScaleFactor>.2</ScaleFactor>
	          <ValidationEnabled>False</ValidationEnabled>
	          <DisplayType>Submit</DisplayType>
    </Help>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<CorpId>
		<Type>Text</Type>
		<Title>User Id</Title>
		<Value></Value>
		<Size>25</Size>
		<Rqd>True</Rqd>
		<Style>TextInputBox</Style>
	</CorpId>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<PIN>
		<Type>Password</Type>
		<Title>MPIN</Title>
		<Value></Value>
		<Size></Size>
		<Rqd>True</Rqd>
		<Style>TextInputBox</Style>
	</PIN>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<Link_Activate>
		<Type>HyperlinkDisplay</Type>
		<Content>Activate Mobile Banking</Content>
		<URL>Thick_ActivateRq</URL>
		
	</Link_Activate>
	
	<Link_ForgotMPIN>
		<Type>HyperlinkDisplay</Type>
		<Content>Forgot MPIN</Content>
		<URL>Thick_ForgotMPINRq</URL>
		
	</Link_ForgotMPIN>
	
	<Link_ForgotPwd>
			<Type>HyperlinkDisplay</Type>
			<Content>Forgot Password</Content>
			<URL>ForgotPassword</URL>	
	</Link_ForgotPwd>

	<Language>
		<Type>HyperlinkDisplay</Type>
		<Content>Language</Content>
		<URL>New_IMCTC_LanguageSelection</URL>	
	</Language>
	
	<ContactUs>
		<Type>HyperlinkDisplay</Type>
		<Content>ContactUs</Content>
		<URL>ContactUs&amp;__AUTHENTICATE__=__AUTHENTICATE__&amp;USER_TYPE=1&amp;MBLocale=en&amp;BUILDTYPE=MPIN</URL>
	</ContactUs>
	
<%-- 	<LocateUs>
		<Type>HyperlinkDisplay</Type>
		<Content>Locate ATM and Branch</Content>
		<URL>OtherServices</URL>
	</LocateUs>--%>
	
	<Link_LocatorMenuMobile>
		<Type>HyperlinkDisplay</Type>
		<Content>Locator Services</Content>
		<URL>J2ME_LocatorMenu</URL>
	</Link_LocatorMenuMobile>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<SignOn>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<BtnValue>Login</BtnValue>
		<Value>Login</Value>
	</SignOn>
	
	<CancelRq>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<BtnValue>Exit</BtnValue>
		<Value>Exit</Value>
		<ValidationEnabled>False</ValidationEnabled>
		<OnClick></OnClick>
	</CancelRq>
	
	<USER_TYPE>
		<Type>HiddenDisplay</Type>
		<Content>1</Content>
	</USER_TYPE>
	<Language>
		<Type>HiddenDisplay</Type>
		<Content>en</Content>
	</Language>
	<MBLocale>
			<Type>HiddenDisplay</Type>
			<Content>en</Content>
	</MBLocale>
	<DBAccounts>
		<Type>HiddenDisplay</Type>
		<Content>OPR-ODA#R2_OD3,OPR-CAA#R2_CA6|DEP-TDA#R2_TD3,DEP-TDA#R2_TD4|LON-LAA#R2_LAA1
		</Content>
	</DBAccounts>
	<__AUTHENTICATE__>
			<Type>HiddenDisplay</Type>
			<Content>True</Content>
	</__AUTHENTICATE__>
	<AUTHENTICATION_REQUEST>
		<Type>HiddenDisplay</Type>
		<Content>True</Content>
	</AUTHENTICATION_REQUEST>
	<helpPage>
      <Type>HiddenDisplay</Type>
      <Content>SignOnRetRq_OTP</Content>
     </helpPage>
</SignOnRetRq_OTP>