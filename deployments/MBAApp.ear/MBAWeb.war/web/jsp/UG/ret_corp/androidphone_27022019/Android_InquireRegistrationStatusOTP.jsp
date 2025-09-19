<%@ include file="CommonInclude.jsp" %>
<Android_InquireRegistrationStatusOTP>
<!-- <tTabTemplates>removetTab</tTabTemplates> -->
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Autherizations</Name>
			<HeadIndicator>NotHead</HeadIndicator>
			<Dummy1>NA</Dummy1>
			<Dummy2>NA</Dummy2>
			<Dummy3>NA</Dummy3>
			<Dummy4>NA</Dummy4>
			<Dummy5>NA</Dummy5>

			<Icon1>alertson_normal.png</Icon1>
			<Link1>NoPageLink</Link1>

			<Icon2>statistics_normal.png</Icon2>
			<Link2>NoPageLink </Link2>

			<Icon3>sale_normal.png</Icon3>
			<Link3>NoPageLink </Link3>

			<Icon4>favourite_normal.png</Icon4>
			<Link4>NoPageLink</Link4>

			<Icon5>preferences_normal.png</Icon5>
			<Link5>NoPageLink</Link5>	
			
			<Himg3>faq_btn_105.png</Himg3>
			<Hlink3>NonLoggedInnContextHelp_Android_Iphone&amp;helpPage=Android_LoginRq&amp;__AUTHENTICATE__=__AUTHENTICATE__&amp;USER_TYPE=1&amp;AUTHENTICATION_REQUEST=True</Hlink3>

			<Endflg>EndHere</Endflg>
			<Flg>N</Flg>

		</Data>
	</HeaderCustom>


	<DivDataType>
		<Type>DIVStart</Type>
		<Style>akhil_fbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	
 
	<Line>
		<Type>Line</Type>
		<Style>SelfEnrollLine_1026</Style>
	</Line>
	
	<Line>
		<Type>Line</Type>
		<Style>SelfEnrollLine_1026</Style>
	</Line>
	
	 <Text>
        <Type>Display</Type>
        <Content>If you have already received an OTP,please enter the OTP and Submit.Else,please "Generate OTP"</Content>
        <Style>SelfEnrollmentTextLabel2_1026</Style>
     </Text>  
         <LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
    <Text>
        <Type>Display</Type>
        <Content>SMS OTP</Content>
        <Style>SelfEnrollmentTextLabel2_1026</Style>
     </Text>  
				
	<Combo1>
		<Type>Combo</Type>
		<Style>SelfEnrollCombo1_1026</Style>
		<ComboList>
			<List>			
				<xxxx>
					<OTP>
						<Type>Password</Type>
						<Value></Value>
						<Style>SelfEnrollText4_1026</Style>
					</OTP>
				</xxxx>
			</List>
			<List>
			<ButtonConfirm>
				<SelfEnroll_GenerateOTP>  
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Generate OTP</Value>
					<Style>SelfEnrollOTPButton_1026</Style>
				</SelfEnroll_GenerateOTP>
			</ButtonConfirm>
			</List>
		</ComboList>
	</Combo1>
	
   
   
	
	 
     
     
	
	  <DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	  </DivDataType>
	 
	     <lb>
		<Type>LineBreak</Type>
	</lb>  
	 
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
		<List>
				<CancelBtn>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>FBWrapButton</Style>
		           	<c:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
                    <mba:choose>
                    <mba:when test="${buildtype eq 'Pwd'}">
                    <OnClick>Android_LoginRq_UserPwd.xml</OnClick>
                    </mba:when>
                    <mba:otherwise>
                    <OnClick>Android_LoginRq.xml</OnClick>	 
                    </mba:otherwise>
                    </mba:choose>	
				</CancelBtn>
			</List>
			
				<c:set var="flag"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILDTYPE']}" />
                    <mba:choose>
                 	<mba:when test="${flag eq 'Pwd'}">
                    <List>
				<__AUTHENTICATE__>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Continue</Value>
					<Style>FBWrapButton</Style>
		            <!-- <OnClick>Android_SelfEnrolmentSuccess</OnClick> -->
				</__AUTHENTICATE__>
			</List>
                    </mba:when>
                    <mba:otherwise>
                    <List>
					<__MPIN__>
						<Type>Button</Type>
						<DisplayType>Submit</DisplayType>
						<Value>Continue</Value>
						<Style>FBWrapButton</Style>
			            <!-- <OnClick>Android_SelfEnrolmentSuccess</OnClick> -->
					</__MPIN__>
					</List>
                    </mba:otherwise>
                    </mba:choose>
		</ComboList>
	</ButtonCombo>
	
	 <USER_TYPE>
		<Type>HiddenDisplay</Type>
		<Content>1</Content>
	</USER_TYPE>
	
	<Language>
		<Type>HiddenDisplay</Type>
		<Content>en</Content>
	</Language>
	
	<AUTHENTICATION_REQUEST>
		<Type>HiddenDisplay</Type>
		<Content>True</Content>
	</AUTHENTICATION_REQUEST>
	<Back>
		               <Type>Custom</Type>
						<DataTypeName>CustomBack</DataTypeName>
		              <Data>
		                        <BackRqd>Y</BackRqd>
		              </Data>        
    </Back>
</Android_InquireRegistrationStatusOTP>