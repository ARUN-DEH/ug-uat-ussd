<%@ include file="CommonInclude.jsp" %>
<SelfEnrollmentInquireOTP>
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Authorization</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<mba:Help/>

			<List>
				<__BACK__>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value>Back</Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
			</List>
		</ComboList>
	</Combo1>

	<OTPHeader>
		<Type>Display</Type>
		<Content>If you have already received an OTP, please enter the OTP and Continue else please Generate OTP</Content>
		<Style>Bodytext</Style>
	</OTPHeader>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<OTPValue>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<OTP>
					<Type>Number</Type>
					<Title>SMS OTP</Title>
					<Value></Value>
					<Style>Bodytext</Style>
				</OTP>
			</List>
			<List>
				<BtnGenerateOTP>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Generate OTP</Value>
					<Style>selectButton</Style>
				</BtnGenerateOTP>
			</List>
		</ComboList>
	</OTPValue>

	<mba:cget name="BUILDTYPE" var="flag" />
	<mba:choose>
		<mba:when test="${flag eq 'Pwd'}">
			<BtnContinue>
				<Type>Button</Type>
				<DisplayType>Submit</DisplayType>
				<Value>Continue</Value>
				<Style>selectButton</Style>
			</BtnContinue>
		</mba:when>
		<mba:otherwise>
			<BtnMPIN>
				<Type>Button</Type>
				<DisplayType>Submit</DisplayType>
				<Value>Continue</Value>
				<Style>selectButton</Style>
			</BtnMPIN>
		</mba:otherwise>
	</mba:choose>

	<c:set var="buildtype" value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
	<CancelRq>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<Value>Cancel</Value>
		<Style>selectButton</Style>
		<mba:choose>
			<mba:when test="${buildtype eq 'Pwd'}">
				<OnClick>SignOnRetRq_Pwd</OnClick>			
			</mba:when>
			<mba:otherwise>
				<OnClick>SignOnRetRq_OTP</OnClick>			
			</mba:otherwise>  
	    </mba:choose>   
 	</CancelRq>
	
	<helpPage>
		<Type>HiddenDisplay</Type>
		<Content>SelfEnrollmentInquireOTP</Content>
	</helpPage>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</SelfEnrollmentInquireOTP>
