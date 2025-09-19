<%@ include file="CommonInclude.jsp" %>
<FPSmsOtp>
	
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
	
	 <Text>
        <Type>Display</Type>
        <Content>If you already received an OTP, please enter the OTP and Continue. Else, Please Generate OTP.</Content>
     </Text>  
         
     <lb>
		<Type>LineBreak</Type>
	</lb>
	
	<SMSOTP>
		<Type>Number</Type>
		<Title>SMS OTP</Title>
		<Value></Value>
		<Size></Size>
		<Style>TextInputBox</Style>
	</SMSOTP>

	<lb>
		<Type>LineBreak</Type>
	</lb>
			

				<CancelBtn>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<OnClick>SignOnRetRq_OTP</OnClick>
				</CancelBtn>
	
			<GenerateOTP>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Generate OTP</Value>
					<Style>selectButton</Style>
				</GenerateOTP>
		
			<Submit_SMSOTP>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Continue</Value>
					<Style>selectButton</Style>
			</Submit_SMSOTP>		
		
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>
	
	<helpPage>
	       <Type>HiddenDisplay</Type>
	       <Content>FPSmsOtp</Content>
	</helpPage>
</FPSmsOtp>