<%@ include file="CommonInclude.jsp" %>

<Thick_FrgtPwdNoOtp>


	
	
		<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Forgot Password</Name>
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

			<!-- <Himg1>More_icon.png</Himg1> <Hlink1>NoPageLink</Hlink1> -->

<mba:Help/>	
			<Endflg>EndHere</Endflg>
			
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<Display>
		<Type>Display</Type>
		<Content>OTP has been sent to your mobile number registered with Bank ${ValueObject7}</Content>
		<Style>PwdExpBodytext</Style>	
	</Display>
	
	<line7>
		<Type>LineBreak</Type>
	</line7>
	
	
		<__AUTHENTICATE__>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>OK</Value>
		<Style>selectButton</Style>	
	</__AUTHENTICATE__>
	
	<USER_TYPE>
		<Type>HiddenDisplay</Type>
		<Content>1</Content>
	</USER_TYPE>
	<MBLocale>
		<Type>HiddenDisplay</Type>
		<Content>en</Content>
	</MBLocale>
	<AUTHENTICATION_REQUEST>
		<Type>HiddenDisplay</Type>
		<Content>True</Content>
	</AUTHENTICATION_REQUEST>
	<!--
		<DB_ACCOUNT_TYPE> <Type>HiddenDisplay</Type> <Content>OPR</Content>
		</DB_ACCOUNT_TYPE>
	-->
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		
		<mba:mbparam/>
		<helpPage>
	       <Type>HiddenDisplay</Type>
	       <Content>Thick_FrgtPwdNoOtp</Content>
	</helpPage>
		<Back>
	               <Type>Custom</Type>
					<DataTypeName>CustomBack</DataTypeName>
	              <Data>
	                        <BackRqd>N</BackRqd>
	                        <ToastMessage>Back disabled</ToastMessage>
	              </Data>        
    </Back>
</Thick_FrgtPwdNoOtp>
