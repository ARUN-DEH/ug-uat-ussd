<%@ include file="CommonInclude.jsp" %>
<Android_InquireRegistrationStatus>
<!-- <tTabTemplates>removetTab</tTabTemplates> -->
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Inquire Registrations Status </Name>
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
   
      <lb>
		<Type>LineBreak</Type>
	</lb>
	
	
        <Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
					<RequestID>
						<Type>Display</Type>
						<Content>Request ID</Content>
						<Style>Display_Act1</Style>
					</RequestID>
			</List>
			
			<List>
			<RequestId>
				<Type>Text</Type>
				<Value></Value>
				<Style>Actext3</Style>
			</RequestId>
			</List>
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
					<Display>
						<Type>Display</Type>
						<Content>Customer ID</Content>
						<Style>Display_Act1</Style>
					</Display>
			</List>

			<CustId>
				<Type>Text</Type>
				<Value></Value>
				<Style>Actext3</Style>
			</CustId>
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
						<Content>Account ID</Content>
						<Style>Display_Act1</Style>
					</Display>
				</xxxx>
			</List>

			<AccntId>
				<Type>Text</Type>
				<Value></Value>
				<Style>Actext3</Style>
			</AccntId>
		</ComboList>
	</Combo1>
	
    <lb>
		<Type>LineBreak</Type>
	</lb>
	   <lb>
		<Type>LineBreak</Type>
	</lb>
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
					<Value>Go</Value>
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
		                        <BackRqd>Y</BackRqd>
		              </Data>        
    </Back>
</Android_InquireRegistrationStatus>