<%@ include file="CommonInclude.jsp" %>
<Thick_FrgtPwdYesOtp>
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

<mba:Help />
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
				
	
<DispAcc border="0">

		<Type>Table</Type>

		<Disp_DATA>

			<Column1>

				<DispAcc_TYPE_DISPLAY>

					<Style>TableBodyText</Style>

					<Type>Display</Type>

					<Content>User Id:</Content>

				</DispAcc_TYPE_DISPLAY>

			</Column1>

			<Column2>

				<Style>Bodytext</Style>

				<CP>

					<Type>Display</Type>

					<Content>${ValueObject7}</Content>

					<Style>Bodytext</Style>

				</CP>

			</Column2>

		</Disp_DATA>

	</DispAcc>
	

	<l5>
		<Type>LineBreak</Type>
	</l5>

	<SMSOTP1>
		<Type>Password</Type>
		<Title>SMS OTP</Title>
		<Rqd>True</Rqd>
		<Style>Bodytext</Style>
		<TSize>10</TSize>
	</SMSOTP1>	
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBretbuttonCombostyle</Style>
		<ComboList>
			
				
			<List>
				<ContinueRq>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Update</Value>
					<Style>FBWrapButton</Style>
				</ContinueRq>
	
			</List>
			
			<List>
				<CancelFlow>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Back</Value>
					<Style>FBcancel_button</Style>
					<OnClick>Android_ForgotPwd.xml</OnClick>
				</CancelFlow>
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
	<helpPage>
	       <Type>HiddenDisplay</Type>
	       <Content>Thick_FrgtPwdYesOtp</Content>
	</helpPage>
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
</Thick_FrgtPwdYesOtp>