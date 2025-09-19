<%@ include file="CommonInclude.jsp" %>
<c:set var="already_eb_flow"  value="${requestScope['UI_CACHE_MANAGER'].cache['ALREADY_EB_FLOW']}" />		   
<mba:choose>
<mba:when test="${already_eb_flow eq 'YES'}">
<Android_ChannelsSuccess>
<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Register for Mobile Banking Channels</Name>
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
            <mba:Help/>


			<Endflg>EndHere</Endflg>
			<Flg>N</Flg>

		</Data>
	</HeaderCustom>
<DivDataType>
		<Type>DIVStart</Type>		
		<Style>SelfEnroll_OtherChannel_Success_div</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	
			<Display>
			<Type>Display</Type>
			<Content>User is registered and MPIN is set successfully. Please click on Ok to login.</Content>
			<Style>SelfEnroll_OtherChannel_Success_MainLabel</Style>
			<!-- <Style>FBConfirmationMsgDisp</Style> -->
		</Display>


			<LineBreak1>
				<Type>LineBreak</Type>
			</LineBreak1>

			<DivDataType>
				<Type>DIVEnd</Type>
				<Value>DivDataType</Value>
			</DivDataType>
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			
			<List>
 <SelfEnrollOtherChannelsSuccessOk>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Ok</Value>
					<Style>FBretOKbutton_Left</Style>
                    <OnClick>Android_LoginTabRq.xml</OnClick>						
				</SelfEnrollOtherChannelsSuccessOk>
				</List>
		</ComboList>
	</ButtonCombo>	
</Android_ChannelsSuccess>
</mba:when>
<mba:otherwise>
<Android_SelfEnrollmentChannelSelection>
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Channel selections </Name>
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
			<Hlink3>NonLoggedInnContextHelp_Android_Iphone&amp;helpPage=Android_LoginRq&amp;__AUTHENTICATE__=__AUTHENTICATE__&amp;USER_TYPE=1&amp;AUTHENTICATION_REQUEST=True</Hlink3>

			<Endflg>EndHere</Endflg>
			<Flg>N</Flg>
		</Data>
	</HeaderCustom>
	<DivDataType>
		<Type>DIVStart</Type>
		<Style>akhil_fbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	
     <LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	 <Text>
        <Type>Display</Type>
        <Content>Welcome!</Content>
        <Style>SelfEnrollmentTextLabel3_1026</Style>
     </Text> 
      <Text>
        <Type>Display</Type>
        <Content>Your User ID is <mba:out name="USER_ID" object="cache"/></Content>
        <Style>SelfEnrollmentTextLabel4_1026</Style>
     </Text> 
	 <c:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
                    <mba:choose>
                    <mba:when test="${buildtype eq 'Pwd'}">
                    </mba:when>
                    <mba:otherwise>
					<Display>
							<Type>Display</Type>
							<Content>
								<mba:out value="${CONFIRM_MPIN_MESSAGE}" />
							</Content>
							<Style>SelfEnrollmentMobileNumberLabel_1026</Style>
						</Display>                  	 
                    </mba:otherwise>
                    </mba:choose>	
   

     <Text>
        <Type>Display</Type>
        <Content>Please select the channels for enrollment</Content>
        <Style>SelfEnrollmentMobileNumberLabel_1026</Style>
     </Text>  
		<Line>
		<Type>Line</Type>
		<Style>SelfEnrollLine_1026</Style>
	</Line>
	<Display>
		<Type>Display</Type>
		<Content>Channal Name</Content>
		<Style>SelfEnrollmentOfflineChannalselection_1026</Style>
    </Display>
    	<Line>
		<Type>Line</Type>
		<Style>SelfEnrollLine_1026</Style>
	</Line>
	
	 <mba:forEach items="${CHANNAL_ARRAY}" var="channal" varStatus="counter"> 
		<mba:out value="${channal.getChannal_code()}" />						
		<Combo2>
		<Type>Combo</Type>
		<Style><mba:out value="${counter.index%2 == '0' ? 'SelfEnrollOfflineChannelRow1_1026' :'SelfEnrollOfflineChannelRow2_1026'}"/></Style>
		<ComboList>
			<List>
	  			<Channal_List_CheckBox>	
				<Type word-wrap="True">CheckBox</Type>
				<DisplayStyle>C</DisplayStyle>
        		<Options>
	       		<Option>
	        		<Content></Content>
	       		    <Value><mba:out value="${channal.getChannal_code()}" /></Value>
	        		<Checked><mba:out value="${channal.getChannal_Selection_Status()}" /></Checked>
	        	</Option>
       		   </Options>
       		  </Channal_List_CheckBox>
   			</List>
		   <List>
				   <Display>
						<Type>Display</Type>
						<Content><mba:out value="${channal.getChannal_Name()}" /></Content>
						<Style>SelfEnrollmentOfflineChannalselection_1026</Style>
				  </Display>
		   </List>
  		 </ComboList>
   </Combo2>		
</mba:forEach>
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
				<Skip_btn>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Skip</Value>
					<Style>FBWrapButton</Style>
				</Skip_btn>
			</List>
			<List>
				<__AUTHENTICATE__>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Continue</Value>
					<Style>FBWrapButton</Style>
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
</Android_SelfEnrollmentChannelSelection>
</mba:otherwise>
</mba:choose>