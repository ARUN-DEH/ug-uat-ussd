<%@ include file="CommonInclude.jsp" %>
<Android_SelfEnrollSmsAndUssdPwd>
<!-- MBK_008 Android Self Enrollment start -->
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
			
			<Himg3>faq_btn_105.png</Himg3>
			<!-- <Hlink3>NonLoggedInnContextHelp_Android_Iphone&amp;helpPage=Android_LoginRq&amp;__AUTHENTICATE__=__AUTHENTICATE__&amp;USER_TYPE=1&amp;AUTHENTICATION_REQUEST=True</Hlink3> -->
			<mba:Help/>
			<Endflg>EndHere</Endflg>
			<Flg>N</Flg>

		</Data>
	</HeaderCustom>


	<DivDataType>
		<Type>DIVStart</Type>
		<Style>akhil_fbSearchTransactiondiv</Style>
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

<mba:cget name="NEXT_CHANNEL_PAGE" var="flag" />
<!-- MBK Android Self Enrollment start -->
	<mba:choose>
		<mba:when test="${flag eq 'SMSUSSD' }">
	<lb>
		<Type>LineBreak</Type>
	</lb>
	  <Text>
        <Type>Display</Type>
        <Content>SMS</Content>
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
						<Content>Enter new SMS Password</Content>
						<Style>SelfEnrollLabel35_1026</Style>
					</Display>
				</xxxx>
			</List>
			<LginNewPwd>
				<Type>Password</Type>
				<Value></Value>
				<Rqd>True</Rqd>
				<Style>Actext3</Style>
			</LginNewPwd>
		</ComboList>
	</Combo1>	
	<Combo2>
		<Type>Combo</Type>
		<Style>combo_style</Style>
		<ComboList>
		<Style>combo_list_style</Style>
		<List>
   			<PWDIndicatorLabel_loginPwd>
				<Type>Display</Type>
				<Content>Password Strength:</Content>
				<Style>indicator_text_style_left_self</Style>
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
   <PwdCustomIndicator_loginPwd>
       <Type>Custom</Type>
       <DataTypeName>PwdCustomIndicatorLoginPwd</DataTypeName>
	   <Data></Data>
	   <style>indicator_style_selfenroll</style>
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
						<Content>Confirm New SMS Password</Content>
						<Style>SelfEnrollLabel35_1026</Style>
					</Display>
				</xxxx>
			</List>
			<ConfrmLginNewPwd>
				<Type>Password</Type>
				<Value></Value>
				<Rqd>True</Rqd>
				<Style>Actext3</Style>
			</ConfrmLginNewPwd>
		</ComboList>
	</Combo1>
	 <lb>
		<Type>LineBreak</Type>
	</lb>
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
			<USSDPwd>
				<Type>Password</Type>
				<Value></Value>
				<Rqd>True</Rqd>
				<Size>6</Size>
				<Style>Actext_selfEnrollment_ussd</Style>
			</USSDPwd>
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
			<cnfrmnewUSSD>
				<Type>Password</Type>
				<Value></Value>
				<Rqd>True</Rqd>
				<Size>6</Size>
				<Style>Actext_selfEnrollment_ussd</Style>
			</cnfrmnewUSSD>
		</ComboList>
	</Combo1>
</mba:when>
<mba:when test="${flag eq 'USSD' }">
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
			<USSDPwd>
				<Type>Password</Type>
				<Value></Value>
				<Rqd>True</Rqd>
				<Size>6</Size>
				<Style>Actext_selfEnrollment_ussd</Style>
			</USSDPwd>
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

			<cnfrmnewUSSD>
				<Type>Password</Type>
				<Value></Value>
				<Rqd>True</Rqd>
				<Size>6</Size>
				<Style>Actext_selfEnrollment_ussd</Style>
			</cnfrmnewUSSD>
		</ComboList>
	</Combo1>
</mba:when>
	<mba:when test="${flag eq 'SMS' }">
			<lb>
				<Type>LineBreak</Type>
			</lb>
	  		<Text>
        		<Type>Display</Type>
        		<Content>SMS</Content>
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
						<Content>Enter new SMS Password</Content>
						<Style>SelfEnrollLabel35_1026</Style>
					</Display>
				</xxxx>
			</List>
			<LginNewPwd>
				<Type>Password</Type>
				<Value></Value>
				<Rqd>True</Rqd>
				<Style>Actext3</Style>
			</LginNewPwd>
		</ComboList>
	</Combo1>	
	<Combo2>
		<Type>Combo</Type>
		<Style>combo_style</Style>
		<ComboList>
		<Style>combo_list_style</Style>
		<List>
   			<PWDIndicatorLabel_loginPwd>
				<Type>Display</Type>
				<Content>Password Strength:</Content>
				<Style>indicator_text_style_left_self</Style>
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
   
   <Combo2>
		<Type>Combo</Type>
		<Style>combo_style</Style>
		<ComboList>
		<Style>combo_list_style</Style>
		<List>
			<PwdCustomIndicator_loginPwd>
		       <Type>Custom</Type>
		       <style>indicator_text_style_left_self</style>
		       <DataTypeName>PwdCustomIndicatorLoginPwd</DataTypeName>
			   <Data></Data>
		   </PwdCustomIndicator_loginPwd>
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
			<ConfrmLginNewPwd>
				<Type>Password</Type>
				<Value></Value>
				<Rqd>True</Rqd>
				<Style>Actext3</Style>
			</ConfrmLginNewPwd>
		</ComboList>
	</Combo1>
</mba:when>
<mba:otherwise>
<jsp:forward page="Android_SelfEnrollAccountSelections.jsp"></jsp:forward>
</mba:otherwise>
</mba:choose>
	 <lb>
		<Type>LineBreak</Type>
	</lb>
	  <DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	  </DivDataType>
	   <lb>
		<Type>LineBreak</Type>
	</lb> 
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<CancelBtn>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>FBWrapButton</Style>
		            <c:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
                    <mba:choose>
                    <mba:when test="${buildtype eq 'Pwd'}">
                    <OnClick>Android_LoginRq_UserPwd.xml</OnClick>
                    </mba:when>
                    <mba:otherwise>
                    <OnClick>Android_LoginRq.xml</OnClick>	 
                    </mba:otherwise>
                    </mba:choose>	
				</CancelBtn>
			</List>
				<List>
				<__AUTHENTICATE__>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit</Value>
					<Style>FBWrapButton</Style>
		            <!-- <OnClick>Android_SelfEnrolmentSuccess</OnClick> -->
				</__AUTHENTICATE__>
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
	<Back>
		               <Type>Custom</Type>
						<DataTypeName>CustomBack</DataTypeName>
		              <Data>
		                        <BackRqd>N</BackRqd>
		              </Data>        
    </Back>
    <!-- MBK_008 Android Self Enrollment end -->
</Android_SelfEnrollSmsAndUssdPwd>