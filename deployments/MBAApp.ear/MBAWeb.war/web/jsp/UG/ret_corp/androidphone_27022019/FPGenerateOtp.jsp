<%@ include file="CommonInclude.jsp" %>
<FPGenerateOtp>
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
	
	<DivDataType>
		<Type>DIVStart</Type>
		<Style>FBActiDiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>	
	
	<Text>
        <Type>Display</Type>
        <Content>OTP has been sent to your mobile number registered with bank</Content>
        <Style>centerParaDis</Style>
     </Text>  
				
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
					<mba:choose>
				<mba:when test="${USER_TYPE eq '1'}">
            		<OnClick>Android_LoginRq.xml</OnClick>
           	 	</mba:when>
            	<mba:otherwise>
            		<OnClick>Android_CorpLoginRq.xml</OnClick>
            	</mba:otherwise>
            </mba:choose>
					<Style>Login1</Style>
				</Cancel>
	
			</List>
			<List>
			<ProceedBtn>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Proceed</Value>
					<Style>Login2</Style>	
				</ProceedBtn>		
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
    
</FPGenerateOtp>