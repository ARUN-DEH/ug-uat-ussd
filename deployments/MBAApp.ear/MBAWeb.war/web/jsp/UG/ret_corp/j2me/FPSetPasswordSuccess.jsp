<%@ include file="CommonInclude.jsp" %>
<FPSetPasswordSuccess>

<message>
		<Type>Display</Type>
		<Content>Forgot Transaction Password</Content>
		<Style>WFMB</Style>
		<Rqd>True</Rqd>
	</message> 

	<lb>
		<Type>LineBreak</Type>
	</lb>
	

	
	
	<Display>
		<Type>Display</Type>
		<Content><mba:out name="SUCCESS_MSG" object="cache"/></Content>
		<Style>FBretDisp1</Style>
	</Display>
			
	<lb>
		<Type>LineBreak</Type>
	</lb>
	
	<ok_button>
		<Type>Button</Type> 
		<DisplayType>Button</DisplayType>
		<BtnValue>Ok</BtnValue>
		<Value>Ok</Value>
		<OnClick>SignOnRetRq_OTP</OnClick>
	</ok_button>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>

</FPSetPasswordSuccess>
