<%@ include file="CommonInclude.jsp" %>

<ThickSignOnRetRq>
<LineBreak1>
		<Type>Line</Type>
		<Style>clsLine</Style>
	</LineBreak1>
<Header>Welcome to Mobile Banking</Header>
	<message>
		<Type>Display</Type>
		<Content>Welcome to  Mobile Banking</Content>
		<Style>WFMB</Style>
		<Rqd>True</Rqd>
	</message>
	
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
	<PassWord>
		<Type>Password</Type>
		<Title>Password</Title>
		<Value></Value>
		
		<Rqd>True</Rqd>
		<Style>TextInputBox</Style>
	</PassWord>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	
	<Link_ForgotMPIN>
			<Type>HyperlinkDisplay</Type>
			<Content>Forgot Password</Content>
			<URL>Thick_ForgotUserIDPwdRq</URL>	
		</Link_ForgotMPIN>
		
		<ContactUs>
			<Type>HyperlinkDisplay</Type>
			<Content>ContactUs</Content>
			<URL>ContactUs&amp;__AUTHENTICATE__=__AUTHENTICATE__&amp;USER_TYPE=1&amp;MBLocale=en</URL>
		</ContactUs>
		<LocateUs>
			<Type>HyperlinkDisplay</Type>
			<Content>Locate ATM and Branch</Content>
			<URL>OtherServices</URL>
		</LocateUs>
		
		<LineBreak>
			<Type>LineBreak</Type>
		</LineBreak>
		
		
		<__AUTHENTICATE__>
			<Type>Button</Type>
			<DisplayType>Submit</DisplayType>
			<BtnValue>Login</BtnValue>
			<Value>Login</Value>
		</__AUTHENTICATE__>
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
		<DBAccounts>
			<Type>HiddenDisplay</Type>
			<Content>OPR-ODA#R2_OD3,OPR-CAA#R2_CA6|DEP-TDA#R2_TD3,DEP-TDA#R2_TD4|LON-LAA#R2_LAA1
			</Content>
		</DBAccounts>
		<AUTHENTICATION_REQUEST>
			<Type>HiddenDisplay</Type>
			<Content>True</Content>
	</AUTHENTICATION_REQUEST>
</ThickSignOnRetRq>
