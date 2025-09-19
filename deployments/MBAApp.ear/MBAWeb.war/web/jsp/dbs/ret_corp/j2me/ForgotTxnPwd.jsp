<%@ include file="CommonInclude.jsp" %>
<FPUserId>
	<message>
		<Type>Display</Type>
		<Content>Forgot Transaction Password</Content>
		<Style>WFMB</Style>
		<Rqd>True</Rqd>
	</message>
	
	<mba:Help/>

	<lb>
		<Type>LineBreak</Type>
	</lb>

	<CorpId>
		<Type>Text</Type>
		<Title>User Id</Title>
		<Value></Value>
		<Size>25</Size>
		<Rqd>True</Rqd>
		<Style>TextInputBox</Style>
	</CorpId>

	<lb>
		<Type>LineBreak</Type>
	</lb>



	<lb>
		<Type>LineBreak</Type>
	</lb>
	<SubmitRq>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Continue</Value>
		<Style>FBOKbutton_locate</Style>
	</SubmitRq>

	<CancelRq>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<BtnValue>Back</BtnValue>
		<Value>Back</Value>
		<OnClick>ForgotPassword</OnClick>
	</CancelRq>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>
	<helpPage>
	       <Type>HiddenDisplay</Type>
	       <Content>ForgotTxnPwd</Content>
	</helpPage>
	
</FPUserId>