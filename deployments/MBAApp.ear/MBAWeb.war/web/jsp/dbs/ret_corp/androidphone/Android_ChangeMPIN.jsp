<%@ include file="CommonInclude.jsp" %>
<Android_ChangeMPIN>

      <HeaderCustom>
                                <Type>Custom</Type>
                                <DataTypeName>PageHead</DataTypeName>
                                <Data>
                                                <Style1>FBHeadingLeft</Style1>             
                                                <Name>Change MPIN</Name>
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
                                                <Himg1>More_icon.png</Himg1>
                                                <Hlink1>NoPageLink</Hlink1>
                                                 <mba:favorite/>
                                                <mba:Help/>
                                                <!--
                                                
                                                <Himg2>search.png</Himg2>
                                               <Hlink2>OpTxnHistory</Hlink2>
                                                
                                                <Himg3>faq_btn.png</Himg3>
                                                <Hlink3>NoPageLink</Hlink3>-->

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
						<Content>Enter old MPIN</Content>
						<Style>Display_Act1</Style>
					</Display>
				</xxxx>
			</List>
			
					<ChangeMpin_OldMPIN>
						<Type>Password</Type>
						<Value></Value>
						<Style>Actext2</Style>
					</ChangeMpin_OldMPIN>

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
						<Content>Enter new MPIN</Content>
						<Style>Display_Act1</Style>
					</Display>
				</xxxx>
			</List>
			
					<ChangeMpin_NewMPIN>
						<Type>Password</Type>
						<Value></Value>
						<Style>Actext2</Style>
					</ChangeMpin_NewMPIN>

		</ComboList>
</Combo1>
 	<lb>
		<Type>LineBreak</Type>
	</lb>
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
			
					<ChangeMpin_ConfirmMPIN>
						<Type>Password</Type>
						<Value></Value>
						<Style>Actext2</Style>
					</ChangeMpin_ConfirmMPIN>
			
		</ComboList>
</Combo1>
		
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBretbuttonCombostyle</Style>
		<ComboList>
			<List>
			<Clear>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>FBcancel_button</Style>	
					<OnClick>Android_MorePage</OnClick>				

			</Clear>
			</List>
			<List>
				<Change_MPIN>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit</Value>
					<Style>FBWrapButton</Style>
				</Change_MPIN>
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
	

</Android_ChangeMPIN>

	
