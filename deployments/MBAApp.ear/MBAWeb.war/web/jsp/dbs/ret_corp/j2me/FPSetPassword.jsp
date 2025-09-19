<%@ include file="CommonInclude.jsp" %>
<FPSetPassword>
		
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
	
	<TxnNewPwd>
		<Type>Password</Type>
		<Title>Enter New Password</Title>
		<Value></Value>
		<Size></Size>
		<Rqd>True</Rqd>
		<Style>TextInputBox</Style>
	</TxnNewPwd>
	
	<lb>
		<Type>LineBreak</Type>
	</lb>
	
	<TxnNewCnfPwd>
		<Type>Password</Type>
		<Title>Confirm New Password</Title>
		<Value></Value>
		<Size>25</Size>
		<Rqd>True</Rqd>
		<Style>TextInputBox</Style>
	</TxnNewCnfPwd>
	
	<lb>
		<Type>LineBreak</Type>
	</lb>
	
	
	
				<CancelBtn>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<OnClick>SignOnRetRq_OTP</OnClick>
				</CancelBtn>
			
				<ChangePwd>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit</Value>
					<Style>selectButton</Style>	
				</ChangePwd>
			
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>
	
	<helpPage>
	       <Type>HiddenDisplay</Type>
	       <Content>FPSetPassword</Content>
	</helpPage>
   
</FPSetPassword>
