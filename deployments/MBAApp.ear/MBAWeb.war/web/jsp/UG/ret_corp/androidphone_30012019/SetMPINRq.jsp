<%@ include file="CommonInclude.jsp" %>

<mba:cget name="EXISTING_DEVICE" var="exDev" />
<mba:cget name="CLIENT_ID" var="cdeviceID" />
<mba:cget name="DEVICE_TYPE" var="dtype" />

<SetMPINRq>

	<HeaderCustom>
	  <Type>Custom</Type>
	  <DataTypeName>PageHead</DataTypeName>
	  <Data>
	   <Style1>FBHeadingLeft</Style1>
	   <Name>Activation</Name>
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
   <PWD_STRENGTH_INDICATOR>
           <Type>Custom</Type>
           <DataTypeName>PWD_STRENGTH_INDICATOR</DataTypeName>
                      <Data>
                   	<Content><mba:out name="PWD_FIELDS" object="cache"/></Content>
                      </Data>
   </PWD_STRENGTH_INDICATOR>

   <PWD_STRENGTH_RULES_CUSTOM>
	 <Type>Custom</Type>
    <DataTypeName>PWD_STRENGTH_RULES_CUSTOM</DataTypeName>
		<Data>
		    <Content><mba:out name="WEAK_PWD_RULE" object="cache"/></Content>
            <Content><mba:out name="FAIR_PWD_RULE" object="cache"/></Content>
		    <Content><mba:out name="STRONG_PWD_RULE" object="cache"/></Content>
		    <Content><mba:out name="VSTRONG_PWD_RULE" object="cache"/></Content>
		    <Content><mba:out name="MIN_LENGTH_OF_PASSWORD" object="cache"/></Content>
		</Data> 
    </PWD_STRENGTH_RULES_CUSTOM>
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
				<Style>Actext3</Style>
			</Activation_NewMPIN>
			
			

		</ComboList>
	</Combo1>
	<lb>
		<Type>LineBreak</Type>
	</lb>
	
  <L1>
		<Type>LineBreak</Type>
	</L1>
	<Combo2>
		<Type>Combo</Type>
		<Style>combo_style</Style>
		<ComboList>
		<Style>combo_list_style</Style>
			<List>
        <PWDIndicatorLabel_Txnpwd>
		<Type>Display</Type>
		<Content>MPIN Strength:</Content>
		<Style>indicator_text_style_left</Style>
      </PWDIndicatorLabel_Txnpwd>
   </List>
   <List>
   <PWDIndicator_Txnpwd>
		<Type>Display</Type>
		<Content></Content>
		<Style>indicator_text_style_right</Style>
  </PWDIndicator_Txnpwd>
   </List>
   </ComboList>
   </Combo2>
    <lb>
		<Type>LineBreak</Type>
	</lb>
   <PwdCustomIndicator_Txnpwd>
       <Type>Custom</Type>
       <DataTypeName>PwdCustomIndicatorTxnpwd</DataTypeName>
	   <Data></Data>
	   <Style>indicator_style</Style>
   </PwdCustomIndicator_Txnpwd>
   <L1>
		<Type>LineBreak</Type>
   </L1>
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
				<Style>Actext3</Style>
			</Activation_ConfirmMPIN>

		</ComboList>
	</Combo1>
	<lb>
		<Type>LineBreak</Type>
	</lb>
	<c:choose>
		<c:when test="${exDev != null}">
			<Combo1>
				<Type>Combo</Type>
				<Style>combo1Style_Act</Style>
				<ComboList>
					<List>
						<xxxx>
							<Display>
								<Type>Display</Type>
								<Content>Device Name</Content>
								<Style>Display_Act1</Style>
							</Display>
						</xxxx>
					</List>
					<Activation_DeviceName>
						<Type>Text</Type>
						<Size>15</Size>
						<Value>
							<mba:out value="${exDev[1]}" />
						</Value>
						<Style>Actext3_Last</Style>
					</Activation_DeviceName>
				</ComboList>
			</Combo1>
		</c:when>
		<c:otherwise>
			<Combo1>
				<Type>Combo</Type>
				<Style>combo1Style_Act</Style>
				<ComboList>
					<List>
						<xxxx>
							<Display>
								<Type>Display</Type>
								<Content>Device Name</Content>
								<Style>Display_Act1</Style>
							</Display>
						</xxxx>
					</List>
					<Activation_DeviceName>
						<Type>Text</Type>
						<Size>15</Size>
						<Value>
							<mba:out value="${dtype}" />_<mba:out value="${cdeviceID}" />
						</Value>
						<Style>Actext3_Last</Style>
					</Activation_DeviceName>
				</ComboList>
			</Combo1>
		</c:otherwise>
	</c:choose>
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
						<Content>Device ID</Content>
						<Style>Display_Act1</Style>
					</Display>
				</xxxx>
			</List>
			<deviceID_display>
				<Type>Display</Type>
				<Content>
					<mba:out value="${cdeviceID}" />
				</Content>
				<Style>Fbdisplay_105</Style>
			</deviceID_display>
		</ComboList>
	</Combo1>

	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>

	<License_Data>
		<Type>Custom</Type>
		<Data>
			<Content>
				<mba:out name="LICENSE_USERID" object="cache" />
			</Content>
			<Content>
				<mba:out name="LICENSE_CLIENTID" object="cache" />
			</Content>
			<Content>
				<mba:out name="LICENSE_SEED" object="cache" />
			</Content>
		</Data>
	</License_Data>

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

			<c:set var="SelfMpin"  value="${requestScope['UI_CACHE_MANAGER'].cache['SelfMpin']}" />
            <mba:choose>
            <mba:when test="${SelfMpin eq 'Yes'}">			
			<List>
				<SelfEnroll_MPIN>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit</Value>
					<Style>FBWrapButton</Style>
				</SelfEnroll_MPIN>
			</List>			
            </mba:when>
            <mba:otherwise>
				<List>
				<Set_MPIN>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit</Value>
					<Style>FBWrapButton</Style>
				</Set_MPIN>
			</List>
            </mba:otherwise>
            </mba:choose>	
		</ComboList>
	</ButtonCombo>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />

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
	
	
</SetMPINRq>