<%@ include file="CommonInclude.jsp" %>
<FPSmsOtp>
	<HeaderCustom>

		<Type>Custom</Type>

		<DataTypeName>PageHead</DataTypeName>
		

		<Data>

			<Style1>FBHeadingLeft</Style1>

			<Name>Forgot Transaction Password</Name>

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
			<mba:Help/>
			<Endflg>EndHere</Endflg>

			<Flg>Y</Flg>


		</Data>

	</HeaderCustom>
	<lb>
		<Type>LineBreak</Type>
	</lb>
	
	 <Text>
        <Type>Display</Type>
        <Content>If you already received an OTP, please enter the OTP and Continue. Else, Please Generate OTP.</Content>
        <Style>centerParaDis</Style>
     </Text>  
         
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
					<SMSOTPText>
						<Type>Display</Type>
						<Content>SMS OTP</Content>
						<Style>Display_Act</Style>
					</SMSOTPText>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<SMSOTP>
						<Type>Number</Type>
						<Value></Value>
						<Style>Actext3</Style>
					</SMSOTP>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>

	<lb>
		<Type>LineBreak</Type>
	</lb>
			
	
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBretbuttonCombostyle</Style>
		<ComboList>

			<List>
				<Cancel>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>FBcancel_button1</Style>
					<mba:choose>
				<mba:when test="${USER_TYPE eq '1'}">
            		<OnClick>Android_LoginRq.xml</OnClick>
           	 	</mba:when>
            	<mba:otherwise>
            		<OnClick>Android_CorpLoginRq.xml</OnClick>
            	</mba:otherwise>
            </mba:choose>
						
				</Cancel>
			</List>
			
			<List>
				<GenerateOTP>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Generate OTP</Value>
					<Style>FB_myFBSubmit2</Style>
				</GenerateOTP>

			</List>
			<List>
				<Submit_SMSOTP>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Continue</Value>
					<Style>FB_myFBSubmit1</Style>
				</Submit_SMSOTP>

			</List>
		</ComboList>
	</ButtonCombo>
		
	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>


	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>
	<Back>
               <Type>Custom</Type>
				<DataTypeName>CustomBack</DataTypeName>
              <Data>
                        <BackRqd>N</BackRqd>
                        <ToastMessage>Back disabled</ToastMessage>
              </Data>        
    </Back>
</FPSmsOtp>