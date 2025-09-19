<%@ include file="CommonInclude.jsp" %>
<Android_SetPassword>
<!-- <tTabTemplates>removetTab</tTabTemplates> -->
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Set Password</Name>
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
			<Flg>N</Flg>

		</Data>
	</HeaderCustom>

<mba:set var="NewChannels" value="${NEW_REG_FLAVORS}"/>	

	<DivDataType>
		<Type>DIVStart</Type>
		<Style>akhil_fbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	 <lb>
		<Type>LineBreak</Type>
	</lb>
<mba:if test="${NewChannels.contains('S')}">	
	 <Text>
        <Type>Display</Type>
        <Content>SMS</Content>
        <Style>SelfEnrollmentSetPasswordLabel_1026</Style>
     </Text>  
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
						<Content>Enter new SMS Password</Content>
						<Style>SelfEnrollLabel35_1026</Style>
					</Display>
				</xxxx>
			</List>

			<smspassword>
				<Type>Password</Type>
				<Value></Value>
				<Rqd>True</Rqd>
				<Style>Actext3</Style>
			</smspassword>
			
			

		</ComboList>
	</Combo1>	
	
		<Combo2>
		<Type>Combo</Type>
		<Style>combo_style</Style>
		<ComboList>
		<Style>combo_list_style</Style>
			<List>
        <PWDIndicatorLabel_Txnpwd>
		<Type>Display</Type>
		<Content>Password Strength:</Content>
		<Style>indicator_text_style_left_self2</Style>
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
    <Combo2>
		<Type>Combo</Type>
		<Style>combo_style</Style>
		<ComboList>
		<Style>combo_list_style</Style>
		<List>
			<PwdCustomIndicator_Txnpwd>
       <Type>Custom</Type>
	   <Style>indicator_text_style_left_self</Style>
       <DataTypeName>PwdCustomIndicatorTxnpwd</DataTypeName>
	   <Data></Data>
	   
   </PwdCustomIndicator_Txnpwd>
   		</List>
   		<List>
   		</List>
   		</ComboList>
   </Combo2>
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
						<Content>Confirm New SMS Password</Content>
						<Style>SelfEnrollLabel35_1026</Style>
					</Display>
				</xxxx>
			</List>

			<smspassword_confirm>
				<Type>Password</Type>
				<Value></Value>
				<Rqd>True</Rqd>
				<Style>Actext3</Style>
			</smspassword_confirm>
		</ComboList>
	</Combo1>
	
	  <lb>
		<Type>LineBreak</Type>
	</lb>
	
	</mba:if>
	
	<mba:if test="${NewChannels.contains('U')}"> 
	 <lb>
		<Type>LineBreak</Type>
	</lb>
	  <Text>
        <Type>Display</Type>
        <Content>USSD</Content>
        <Style>SelfEnrollmentSetPasswordLabel_1026</Style>
     </Text>  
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
						<Content>Enter new USSD PIN</Content>
						<Style>SelfEnrollLabel35_1026</Style>
					</Display>
				</xxxx>
			</List>
			<ussdpin>
				<Type>Password</Type>
				<Value></Value>
				<Rqd>True</Rqd>
				<Style>Actext3</Style>
				<Size>10</Size>
			</ussdpin>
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
						<Content>Confirm new USSD PIN</Content>
						<Style>SelfEnrollLabel35_1026</Style>
					</Display>
				</xxxx>
			</List>

			<ussdpin_confirm>
				<Type>Password</Type>
				<Value></Value>
				<Rqd>True</Rqd>
				<Style>Actext3</Style>
				<Size>10</Size>
			</ussdpin_confirm>
		</ComboList>
	</Combo1>
	
	 <lb>
		<Type>LineBreak</Type>
	</lb>
	
	</mba:if>
	  <DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	  </DivDataType>
	 
	   <lb>
		<Type>LineBreak</Type>
	</lb> 
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>SelfEnrollButtonCombo_1026</Style>
		<ComboList>
			<List>
			<c:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
<mba:choose>

<mba:when test="${buildtype eq 'Pwd'}">
<SelfEnroll_OtherChannels_Cancel>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>SelfEnrollCancelButton_1026</Style>
		            <OnClick>Android_LoginTabRqUserPwd.xml</OnClick>
				</SelfEnroll_OtherChannels_Cancel>
</mba:when>
<mba:otherwise>
<SelfEnroll_OtherChannels_Cancel>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>SelfEnrollCancelButton_1026</Style>
		            <OnClick>Android_LoginTabRq.xml</OnClick>
				</SelfEnroll_OtherChannels_Cancel>
</mba:otherwise>
</mba:choose>

				
			</List>
				<List>
				<SelfEnroll_OtherChannels_Submit>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Continue</Value>
					<Style>SelfEnrollSubmitButton_1026</Style>
		            <!-- <OnClick>Android_SelfEnrolmentSuccess</OnClick> -->
				</SelfEnroll_OtherChannels_Submit>
			</List>
		</ComboList>
	</ButtonCombo>

	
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
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	<Back>
		               <Type>Custom</Type>
						<DataTypeName>CustomBack</DataTypeName>
		              <Data>
		                        <BackRqd>Y</BackRqd>
		              </Data>        
    </Back>
</Android_SetPassword>