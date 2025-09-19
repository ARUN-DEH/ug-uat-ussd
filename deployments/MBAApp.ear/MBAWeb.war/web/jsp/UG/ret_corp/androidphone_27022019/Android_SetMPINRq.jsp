<%@ include file="CommonInclude.jsp" %>
<Android_SetMPINRq>
<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>SET MPIN</Name>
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
			<Hlink3>NonLoggedInnContextHelp_Android_Iphone&amp;helpPage=Android_SetMPINRq&amp;__AUTHENTICATE__=__AUTHENTICATE__&amp;USER_TYPE=1&amp;AUTHENTICATION_REQUEST=True</Hlink3>
			

			<Endflg>EndHere</Endflg>
			<Flg>N</Flg>

		</Data>
	</HeaderCustom>
	
	 <Text>
            <Type>Display</Type>
            <Content>Enter the MPIN</Content>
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
					<Display>
						<Type>Display</Type>
						<Content>Enter new MPIN</Content>
						<Style>Display_Act1</Style>
					</Display>
				</xxxx>
			</List>
			
					<Activation_NewMPIN>
						<Type>Password</Type>
						<Value></Value>
						<Style>Actext2</Style>
					</Activation_NewMPIN>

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
						<Content>Confirm new MPIN</Content>
						<Style>Display_Act1</Style>
					</Display>
				</xxxx>
			</List>
			
					<Activation_ConfirmMPIN>
						<Type>Password</Type>
						<Value></Value>
						<Style>Actext2</Style>
					</Activation_ConfirmMPIN>
			
		</ComboList>
</Combo1>
		
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBretbuttonCombostyle</Style>
		<ComboList>
		<List>
				<Cancel>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Cancel</Value>
					<Style>FBcancel_button</Style>				
				</Cancel>
			</List>
			<List>
				<Set_MPIN>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit</Value>
					<Style>FBWrapButton</Style>
					
				</Set_MPIN>
	
			</List>
			
		</ComboList>
	</ButtonCombo>	
		
	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
	
	<License_Data>
		<Type>Custom</Type>
		<Data>
		<Content><mba:out name="LICENSE_USERID" object="cache"/></Content>
		<Content><mba:out name="LICENSE_CLIENTID" object="cache"/></Content>
		<Content><mba:out name="LICENSE_SEED" object="cache"/></Content>
		</Data>
	</License_Data>

	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>
	<Back>
	               <Type>Custom</Type>
					<DataTypeName>CustomBack</DataTypeName>
	              <Data>
	                        <BackRqd>Y</BackRqd>
	                        
	              </Data>        
    </Back>
    <MPINRULES_CUSTOM>
		<Type>Custom</Type>
		<DataTypeName>MPINRULES_CUSTOM</DataTypeName>
		<Data>
		<Content><mba:out name="MIN_LENGTH_OF_MPIN" object="cache"/></Content>
		<Content><mba:out name="MAX_LENGTH_OF_MPIN" object="cache"/></Content>
		<Content><mba:out name="MPIN_SPECIAL_CHAR_MANDATORY" object="cache"/></Content>
		<Content><mba:out name="MPIN_SPECIAL_CHARSET" object="cache"/></Content>
		<Content><mba:out name="MPINDIGITMAND" object="cache"/></Content>
		<Content><mba:out name="MPIN_NUM_CHARACTERS_EXCLUDE" object="cache"/></Content>
		<Content><mba:out name="MPINALPHAMAND" object="cache"/></Content>
		<Content><mba:out name="MPIN_CHARACTERS_CASE_TYPE" object="cache"/></Content>
		<Content><mba:out name="MPIN_ALPHA_CHARACTERS_EXCLUDE" object="cache"/></Content>
		<Content><mba:out name="MPINFOURCHARMAND" object="cache"/></Content>
		<Content><mba:out name="RET_MAX_MPIN_IN_HISTORY" object="cache"/></Content>
		</Data>
	</MPINRULES_CUSTOM>
</Android_SetMPINRq>

	
