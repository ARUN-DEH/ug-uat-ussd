<%@ include file="CommonInclude.jsp" %>
<Android_InquireRegistrationStatusCredit>
<!-- MBK_008 Android Self Enrollment start -->
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Autherizations</Name>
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
	
   
   <%--  <mba:set var="SelfenrollOnlineDetails" value="${USERDEATILSVO}"></mba:set> --%>
 
	<Line>
		<Type>Line</Type>
		<Style>SelfEnrollLine_1026</Style>
	</Line>

	
	 <Combo2>
		<Type>Combo</Type>
		<Style>SelfEnrollmentTextLabel2_1026</Style>
		<ComboList>
			<List>
				<SecQuestionsOne>
					<Type>Display</Type>
					<Style>SelfEnrollmentTextLabel2_1026</Style>
					<Title></Title>
					<Content>Please enter credit card details</Content>
				</SecQuestionsOne>
			</List>
		</ComboList>
	</Combo2>
     <LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
    <Combo2>
		<Type>Combo</Type>
		<Style>SelfEnrollmentTextLabel2_1026</Style>
		<ComboList>
			<List>
				<SecQuestionsOne>
					<Type>Display</Type>
					<Style>SelfEnrollmentTextLabel2_1026</Style>
					<Title></Title>
					<Content>Card Number</Content>
				</SecQuestionsOne>
			</List>
		</ComboList>
	</Combo2>
	
	 <Combo1>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign_secText</Style>
		<ComboList>
			<List>			
				<xxxx>
					<CardNumber1>
						<Type>Number</Type>
						<Value></Value>
						<Style>Actext3</Style>
						<Size>4</Size>
					</CardNumber1>
				</xxxx>
			</List>
			<List>
				<dash1>
					<Type>Display</Type>
					<Content>-</Content>
				</dash1>
			</List>
			<List>
				<xxxx>
					<CardNumber2>
						<Type>Number</Type>
						<Value></Value>
						<Style>Actext3</Style>
						<Size>4</Size>
					</CardNumber2>
				</xxxx>
			</List>
			<List>
				<dash1>
					<Type>Display</Type>
					<Content>-</Content>
				</dash1>
			</List>
			<List>
				<xxxx>
					<CardNumber3>
						<Type>Number</Type>
						<Value></Value>
						<Style>Actext3</Style>
						<Size>4</Size>
					</CardNumber3>
				</xxxx>
			</List>
			<List>
				<dash1>
					<Type>Display</Type>
					<Content>-</Content>
				</dash1>
			</List>
			<List>
				<xxxx>
					<CardNumber4>
						<Type>Number</Type>
						<Value></Value>
						<Style>Actext3</Style>
						<Size>4</Size>
					</CardNumber4>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>
     
    <Combo2>
		<Type>Combo</Type>
		<Style>SelfEnrollmentTextLabel2_1026</Style>
		<ComboList>
			<List>
				<xxxxx>
					<Type>Display</Type>
					<Style>SelfEnrollmentTextLabel2_1026</Style>
					<Title></Title>
					<Content>Card Expired Date</Content>
				</xxxxx>
			</List>
		</ComboList>
	</Combo2>
	<Combo1>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<CardExpiryMonth>
					<Type>Options</Type>
					<TSize>100</TSize>
					<Style>FBOptionDisplay2</Style>
					<Options>
						<Option>
							<Content>Month</Content>
							<Value>Month</Value>
							<Selected>1</Selected>
						</Option>
						<mba:out name="CC_MONTH_LIST" object="cache"/>
					</Options>
				</CardExpiryMonth>
			</List>
			<List>
			<CardExpiryYear>
					<Type>Options</Type>
					<TSize>100</TSize>
					<Style>FBOptionDisplay2</Style>
					<Options>
						<Option>
							<Content>Year</Content>
							<Value>Year</Value>
							<Selected>1</Selected>
						</Option>
						<mba:out name="CC_YEAR_LIST" object="cache"/>
					</Options>
			</CardExpiryYear>
			</List>
		</ComboList>
	</Combo1>
	
    <Combo2>
		<Type>Combo</Type>
		<Style>SelfEnrollmentTextLabel2_1026</Style>
		<ComboList>
			<List>
				<SecQuestionsOne>
					<Type>Display</Type>
					<Style>SelfEnrollmentTextLabel2_1026</Style>
					<Title></Title>
					<Content>PIN</Content>
				</SecQuestionsOne>
			</List>
		</ComboList>
	</Combo2>
	
	   <Combo1>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign_self_PIN</Style>
		<ComboList>
			<List>			
				<AtmPin>
						<Type>Number</Type>
						<Value></Value>
						<Style>Actext3</Style>
						<Size>4</Size>
				</AtmPin>
			</List>
			<List>
			
			</List>
		</ComboList>
	</Combo1>
	
	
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
					<Value>Continue</Value>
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
		                        <BackRqd>Y</BackRqd>
		              </Data>        
    </Back>
    <!-- MBK_008 Android Self Enrollment end -->
</Android_InquireRegistrationStatusCredit>