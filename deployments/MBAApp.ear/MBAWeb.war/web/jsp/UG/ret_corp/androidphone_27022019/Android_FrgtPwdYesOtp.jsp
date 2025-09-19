<%@ include file="CommonInclude.jsp" %>
<Android_FrgtPwdYesOtp>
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

	<lb>
		<Type>LineBreak</Type>
	</lb>

	
	
	<DivDataType>
		<Type>DIVStart</Type>
		<Style>FBActiDiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>	
				
	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Username</Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<CorpId>
						<Type>Display</Type>
						<Content>${ValueObject7}</Content>
						<Value></Value>
						<Style>Display_Act</Style>
					</CorpId>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>

	<lb>
		<Type>LineBreak</Type>
	</lb>
	
	
	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>OTP</Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<SMSOTP>
						<Type>Password</Type>
						<Rqd>True</Rqd>
						<Value></Value>
						<Style>Actext3</Style>
					</SMSOTP>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>		
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBretbuttonCombostyle</Style>
		<ComboList>
			
				
			
			<List>
				<CancelFlow>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Back</Value>
					<Style>FBcancel_button</Style>
					<OnClick>Android_ForgotPwd.xml</OnClick>
				</CancelFlow>
			</List>
			
			<List>
				<ContinueRq>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Update</Value>
					<Style>FBWrapButton</Style>
				</ContinueRq>
	
			</List>
			
		</ComboList>
	</ButtonCombo>	
		
		<Back>
		               <Type>Custom</Type>
						<DataTypeName>CustomBack</DataTypeName>
		              <Data>
		                        <BackRqd>Y</BackRqd>
		              </Data>        
    </Back>
	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
	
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
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
</Android_FrgtPwdYesOtp>