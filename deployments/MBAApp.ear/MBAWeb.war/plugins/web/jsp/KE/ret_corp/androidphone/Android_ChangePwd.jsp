<%@ include file="CommonInclude.jsp" %>
<Android_ChangePwd>

      
      <lb>
		<Type>LineBreak</Type>
	 </lb>
	
	<DivDataType>
		<Type>DIVStart</Type>
		<Style>FBActiDiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>


<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Change Password</Name>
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

<mba:Help isforpassword="true"/> 
			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>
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
<Combo2>
		<Type>Combo</Type>
		<ComboList>

			<List>
				<LoginPwdChk>
					<Type>CheckBox</Type>
					<Style>Bodytext</Style>
					<Title></Title>
					<Options>
						<Option>
							<Content></Content>
							<Value>LginPwd</Value>
						</Option>
					</Options>
				</LoginPwdChk>
			</List>

			<List>
				<Disp>
					<Type>Display</Type>
					<Content>Login Password</Content>
					<Style>Bodytext</Style>
				</Disp>
			</List>

		</ComboList>
	</Combo2>


	<Line1>
		<Type>LineBreak</Type>
	</Line1>

<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Enter Old Password</Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<LginOldPwd>
						<Type>Password</Type>
						<Rqd></Rqd>
						<Value></Value>
						<Style>Actext3</Style>
					</LginOldPwd>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>	
	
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
						<Content>Enter New Password</Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<LginNewPwd>
						<Type>Password</Type>
						<Rqd></Rqd>
						<Value></Value>
						<Style>Actext3</Style>
					</LginNewPwd>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>	
	
	<L1>
		<Type>LineBreak</Type>
	</L1>
	<Combo2>
		<Type>Combo</Type>
		<Style>combo_style</Style>
		<ComboList>
		<Style>combo_list_style</Style>
			<List>
   <PWDIndicatorLabel_loginPwd>
		<Type>Display</Type>
		<Content>Password Strength:</Content>
		<Style>indicator_text_style_left</Style>
   </PWDIndicatorLabel_loginPwd>
   </List>
   <List>
   <PWDIndicator_loginPwd>
		<Type>Display</Type>
		<Content></Content>
		<Style>indicator_text_style_right</Style>
  </PWDIndicator_loginPwd>
   </List>
   </ComboList>
   </Combo2>
   <L1>
		<Type>LineBreak</Type>
	</L1>
   <PwdCustomIndicator_loginPwd>
       <Type>Custom</Type>
       <DataTypeName>PwdCustomIndicatorLoginPwd</DataTypeName>
	   <Data></Data>
	   <style>indicator_style</style>
   </PwdCustomIndicator_loginPwd>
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
						<Content>Confirm New Password</Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<LginNewCnfPwd>
						<Type>Password</Type>
						<Rqd></Rqd>
						<Value></Value>
						<Style>Actext3</Style>
					</LginNewCnfPwd>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>	
	


	<L1>
		<Type>LineBreak</Type>
	</L1>

	<Combo2>
		<Type>Combo</Type>
		<ComboList>

			<List>
				<TxnPwdChk>
					<Type>CheckBox</Type>
					<Style>Bodytext</Style>
					<Title></Title>
					<Options>
						<Option>
							<Content></Content>
							<Value>TxnPwd</Value>
						</Option>
					</Options>
				</TxnPwdChk>
			</List>

			<List>
				<Disp>
					<Type>Display</Type>
					<Content>Transaction Password</Content>
					<Style>Bodytext</Style>
				</Disp>
			</List>

		</ComboList>
	</Combo2>

	<Line1>
		<Type>LineBreak</Type>
	</Line1>
	
	
	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Enter Old Password</Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<TxnOldPwd>
						<Type>Password</Type>
						<Rqd></Rqd>
						<Value></Value>
						<Style>Actext3</Style>
					</TxnOldPwd>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>	
	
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
						<Content>Enter New Password</Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<TxnNewPwd>
						<Type>Password</Type>
						<Rqd></Rqd>
						<Value></Value>
						<Style>Actext3</Style>
					</TxnNewPwd>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>	
	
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
		<Content>Password Strength:</Content>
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
						<Content>Confirm New Password</Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<TxnNewCnfPwd>
						<Type>Password</Type>
						<Rqd></Rqd>
						<Value></Value>
						<Style>Actext3</Style>
					</TxnNewCnfPwd>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>	
	

	
	
	
	<L1>
		<Type>LineBreak</Type>
	</L1>
	
	
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBretbuttonCombostyle</Style>
	<ComboList>
		<List>
			<SubmitRq>
				<Type>Button</Type>
				<DisplayType>Submit</DisplayType>
				<Value>Continue</Value>
				<Style>selectButton</Style>
			</SubmitRq>
		</List>
		
			<List>
				<CancelFlow>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Back</Value>
					<Style>FBcancel_button</Style>
					<OnClick>Android_MoreTabPageUrlRqsPWD</OnClick>
				</CancelFlow>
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
</Android_ChangePwd>

	
