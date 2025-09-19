<%@ include file="CommonInclude.jsp" %>
<FPSetPassword>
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

			<Himg1>More_icon.png</Himg1>

			<Hlink1>NoPageLink</Hlink1>

			<mba:Help isforpassword="true"/>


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
	

   <lb>
		<Type>LineBreak</Type>
	</lb>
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
						<Content>Enter New Password</Content>
						<Style>Display_Act1</Style>
						<Rqd>True</Rqd>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<TxnNewPwd>
						<Type>Password</Type>
						<Value></Value>
						<Style>Actext2</Style>
						<Rqd>True</Rqd>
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
						<Style>Display_Act1</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<TxnNewCnfPwd>
						<Type>Password</Type>
						<Value></Value>
						<Style>Actext2</Style>
					</TxnNewCnfPwd>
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
				<CancelRq>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>FBcancel_button</Style>
					<mba:choose>
				<mba:when test="${USER_TYPE eq '1'}">
					<OnClick>Android_LoginTabRq.xml</OnClick>
           	 	</mba:when>
            	<mba:otherwise>
            		<OnClick>Android_CorpLoginTabRq.xml</OnClick>
            	</mba:otherwise>
            </mba:choose>
				</CancelRq>
			</List>
			<List>
				<ChangePwd>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit</Value>
					<Style>FBWrapButton</Style>
				</ChangePwd>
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
   
</FPSetPassword>
