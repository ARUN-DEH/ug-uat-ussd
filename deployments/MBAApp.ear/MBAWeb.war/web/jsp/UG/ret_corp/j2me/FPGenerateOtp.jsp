<%@ include file="CommonInclude.jsp" %>
<FPGenerateOtp>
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
        <Content>OTP has been sent to your mobile number registered with bank</Content>
        <Style>centerParaDis</Style>
     </Text>  
				
	<lb>
		<Type>LineBreak</Type>
	</lb>
			
	
				<CancelBtn>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<OnClick>SignOnRetRq_OTP</OnClick>
				</CancelBtn>
	
				<ExitApplication>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Exit Application</Value>
				</ExitApplication>
			
			<ProceedBtn>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Proceed</Value>
					<Style>selectButton</Style>	
				</ProceedBtn>		
	

	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>
	
	<helpPage>
	       <Type>HiddenDisplay</Type>
	       <Content>FPGenerateOtp</Content>
	</helpPage>
    
</FPGenerateOtp>