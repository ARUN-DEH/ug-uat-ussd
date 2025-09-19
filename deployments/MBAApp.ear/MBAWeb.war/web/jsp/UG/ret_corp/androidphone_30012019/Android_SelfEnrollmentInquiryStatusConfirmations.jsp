<%@ include file="CommonInclude.jsp" %>
<Android_SelfEnrollmentInquiryStatusConfirmations>
<!-- MBK_008 Android Self Enrollment start -->
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Customer Confirmations Details</Name>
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
    <mba:set var="SelfenrollOnlineDetails" value="${USERDEATILSVO}"></mba:set>
    
	<Combo4>
		<Type>Combo</Type>
		<Style>SelfEnrollCombo1_1026</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Request ID</Content>
					<Style>SelfEnrollDisplayLeft_1026</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="REQUEST_ID_OUTPUT" object="cache"/></Content>
					<Style>SelfEnrollDisplayRight_1026</Style>
				</Text>
			</List>
		</ComboList>
	</Combo4>

	<Line>
		<Type>Line</Type>
		<Style>SelfEnrollLine_1026</Style>
	</Line>
   
   <Combo4>
		<Type>Combo</Type>
		<Style>SelfEnrollCombo1_1026</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Request Type</Content>
					<Style>SelfEnrollDisplayLeft_1026</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="LAF_REQUEST_TYPE" object="cache"/></Content>
					<Style>SelfEnrollDisplayRight_1026</Style>
				</Text>
			</List>
		</ComboList>
	</Combo4>

	<Line>
		<Type>Line</Type>
		<Style>SelfEnrollLine_1026</Style>
	</Line>
	
	<Combo4>
		<Type>Combo</Type>
		<Style>SelfEnrollCombo1_1026</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Request Date</Content>
					<Style>SelfEnrollDisplayLeft_1026</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="REQUEST_DATE" object="cache"/></Content>
					<Style>SelfEnrollDisplayRight_1026</Style>
				</Text>
			</List>
		</ComboList>
	</Combo4>

	<Line>
		<Type>Line</Type>
		<Style>SelfEnrollLine_1026</Style>
	</Line>
	
	<Combo4>
		<Type>Combo</Type>
		<Style>SelfEnrollCombo1_1026</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Request Status</Content>
					<Style>SelfEnrollDisplayLeft_1026</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="REQUEST_STATUS" object="cache"/></Content>
					<Style>SelfEnrollDisplayRight_1026</Style>
				</Text>
			</List>
		</ComboList>
	</Combo4>

	<Line>
		<Type>Line</Type>
		<Style>SelfEnrollLine_1026</Style>
	</Line>
	
   <Combo3>
		<Type>Combo</Type>
		<Style>SelfEnrollCombo1_1026</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Name</Content>
					<Style>SelfEnrollDisplayLeft_1026</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<mba:out value="${SelfenrollOnlineDetails.firstName}"/><mba:out value=" "/><mba:out value="${SelfenrollOnlineDetails.middleName}"/><mba:out value=" "/><mba:out value="${SelfenrollOnlineDetails.lastName}"/>
					<Style>SelfEnrollDisplayRight_1026</Style>
				</Text>
			</List>
		</ComboList>
	</Combo3>
  
	<Line>
		<Type>Line</Type>
		<Style>SelfEnrollLine_1026</Style>
	</Line>
	
	<Combo4>
		<Type>Combo</Type>
		<Style>SelfEnrollCombo1_1026</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Customer ID</Content>
					<Style>SelfEnrollDisplayLeft_1026</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${SelfenrollOnlineDetails.customerId}"/></Content>
					<Style>SelfEnrollDisplayRight_1026</Style>
				</Text>
			</List>
		</ComboList>
	</Combo4>

	<Line>
		<Type>Line</Type>
		<Style>SelfEnrollLine_1026</Style>
	</Line>

	<Combo6>
		<Type>Combo</Type>
		<Style>SelfEnrollCombo1_1026</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Account No.</Content>
					<Style>SelfEnrollDisplayLeft_1026</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${SelfenrollOnlineDetails.accountId}"/></Content>
					<Style>SelfEnrollDisplayRight_1026</Style>
				</Text>
			</List>
		</ComboList>
	</Combo6>

	<Line>
		<Type>Line</Type>
		<Style>SelfEnrollLine_1026</Style>
	</Line>

	<Combo9>
		<Type>Combo</Type>
		<Style>SelfEnrollCombo1_1026</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Gender</Content>
					<Style>SelfEnrollDisplayLeft_1026</Style>
				</Text>
			</List>
			<List>
				<Account>
					<Type>Display</Type>
					<Content><mba:out value="${SelfenrollOnlineDetails.gender}"/></Content>
					<Style>SelfEnrollDisplayRight_1026</Style>
				</Account>
			</List>
		</ComboList>
	</Combo9>
	
	
	<Line>
		<Type>Line</Type>
		<Style>SelfEnrollLine_1026</Style>
	</Line>
	
	<Combo9>
		<Type>Combo</Type>
		<Style>SelfEnrollCombo1_1026</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Date Of Birth</Content>
					<Style>SelfEnrollDisplayLeft_1026</Style>
				</Text>
			</List>
			<List>
				<Account>
					<Type>Display</Type>
					<Content><mba:out value="${SelfenrollOnlineDetails.dob}"/></Content>
					<Style>SelfEnrollDisplayRight_1026</Style>
				</Account>
			</List>
		</ComboList>
	</Combo9>
	
	<Line>
		<Type>Line</Type>
		<Style>SelfEnrollLine_1026</Style>
	</Line>
	
	
	
	<Combo9>
		<Type>Combo</Type>
		<Style>SelfEnrollCombo1_1026</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Mobile Number</Content>
					<Style>SelfEnrollDisplayLeft_1026</Style>
				</Text>
			</List>
			<List>
				<MobileNumber>
					<Type>Display</Type>
					<Content><mba:out value="${SelfenrollOnlineDetails.mobileNumber}"/></Content>
					<Style>SelfEnrollDisplayRight_1026</Style>
				</MobileNumber>
			</List>
		</ComboList>
	</Combo9>
	<Line>
		<Type>Line</Type>
		<Style>SelfEnrollLine_1026</Style>
	</Line>
	
	<Combo9>
		<Type>Combo</Type>
		<Style>SelfEnrollCombo1_1026</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Email ID</Content>
					<Style>SelfEnrollDisplayLeft_1026</Style>
				</Text>
			</List>
			<List>
				<xxxx>
					<Type>Display</Type>
					<Content><mba:out value="${SelfenrollOnlineDetails.emailId}"/></Content>
					<Style>SelfEnrollDisplayRight_1026</Style>
				</xxxx>
			</List>
		</ComboList>
	</Combo9>
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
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
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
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
		     <BackRqd>Y</BackRqd>
		 </Data>        
    </Back>
<!-- MBK_008 Android Self Enrollment end -->
</Android_SelfEnrollmentInquiryStatusConfirmations>