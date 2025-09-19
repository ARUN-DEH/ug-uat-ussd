<%@ include file="CommonInclude.jsp" %>
<Android_SelfEnrollmentOnlineDetails>
<!-- MBK_008 Android Self Enrollment start -->
<!-- <tTabTemplates>removetTab</tTabTemplates> -->
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Customer SelfEnrollment Details </Name>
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
   <LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
   <Combo1>
		<Type>Combo</Type>
		<Style>SelfEnrollCombo2_1026</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Title</Content>
						<Style>SelfEnrollLabel35_1026</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<Title>
					<Type>Options</Type>
					<TSize>100</TSize>
					<Rqd>True</Rqd>
					<Style>FBOptionDisplay3</Style>
					<Options>
						<Option>
							<Content>Select</Content>
							<Value>-1</Value>
							<Selected>1</Selected>
						</Option>
						<!-- <Option>
							<Content>MR</Content>
							<Value>MR</Value>
							<Selected>0</Selected>
						</Option> -->
						<mba:out name="SALUTATIONS_LIST" object="cache"/>
					</Options>
				</Title>
			</List>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content></Content>
						<Style>SelfEnrollLabel5_1026</Style>
					</Display>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>
   <Combo1>
		<Type>Combo</Type>
		<Style>SelfEnrollCombo2_1026</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>First Name</Content>
						<Style>SelfEnrollLabel35_1026</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<FirstName>
						<Type>Text</Type>
						<Value></Value>
						<Placeholder></Placeholder>
						<Size>32</Size>
						<Rqd>True</Rqd>
						<Style>SelfEnrollText60</Style>
					</FirstName>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content></Content>
						<Style>SelfEnrollLabel5_1026</Style>
					</Display>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>
    <LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
   <Combo1>
		<Type>Combo</Type>
		<Style>SelfEnrollCombo2_1026</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Middle Name</Content>
						<Style>SelfEnrollLabel35_1026</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<MiddleName>
						<Type>Text</Type>
						<Value></Value>
						<Placeholder></Placeholder>
						<Size>32</Size>
						<Style>SelfEnrollText60</Style>
					</MiddleName>
				</xxxx>
			</List>
			<!-- <List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content></Content>
						<Style>SelfEnrollLabel5_1026</Style>
					</Display>
				</xxxx>
			</List> -->
		</ComboList>
	</Combo1>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
   
<Combo1>
		<Type>Combo</Type>
		<Style>SelfEnrollCombo2_1026</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Last Name</Content>
						<Style>SelfEnrollLabel35_1026</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<LastName>
						<Type>Text</Type>
						<Value></Value>
						<Placeholder></Placeholder>
						<Size>32</Size>
						<Rqd>True</Rqd>
						<Style>SelfEnrollText60</Style>
					</LastName>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content></Content>
						<Style>SelfEnrollLabel5_1026</Style>
					</Display>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>
<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	 
   <Combo1>
		<Type>Combo</Type>
		<Style>SelfEnrollCombo2_1026</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Customer ID</Content>
						<Style>SelfEnrollLabel35_1026</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<CustomerId>
						<Type>Text</Type>
						<Value></Value>
						<Placeholder></Placeholder>
						<Size>32</Size>
						<Rqd>True</Rqd>
						<Style>SelfEnrollText60</Style>
					</CustomerId>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content></Content>
						<Style>SelfEnrollLabel5_1026</Style>
					</Display>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	  
     <Combo1>
		<Type>Combo</Type>
		<Style>SelfEnrollCombo2_1026</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Account NO.</Content>
						<Style>SelfEnrollLabel35_1026</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<AccountNumber>
						<Type>Text</Type>
						<Value></Value>
						<Placeholder></Placeholder>
						<Size>32</Size>
						<Style>SelfEnrollText60</Style>
					</AccountNumber>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content></Content>
						<Style>SelfEnrollLabel5_1026</Style>
					</Display>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
     
     <Combo1>
		<Type>Combo</Type>
		<Style>SelfEnrollCombo2_1026</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Gender</Content>
						<Style>SelfEnrollLabel35_1026</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<Gender>
					<Type>Options</Type>
					<TSize>100</TSize>
					<Rqd>True</Rqd>
					<Style>FBOptionDisplay3</Style>
					<Options>
						<Option>
							<Content>Select</Content>
							<Value>-1</Value>
							<Selected>1</Selected>
						</Option>
						<!-- <Option>
							<Content>Male</Content>
							<Value>M</Value>
							<Selected>1</Selected>
						</Option> -->
						<mba:out name="GENDER_LIST" object="cache"/>
					</Options>
				</Gender>
			</List>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content></Content>
						<Style>SelfEnrollLabel5_1026</Style>
					</Display>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>


	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
     
     <Combo1>
		<Type>Combo</Type>
		<Style>SelfEnrollCombo2_1026</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Date Of Birth</Content>
						<Style>SelfEnrollLabel35_1026</Style>
					</Display>
				</xxxx>
			</List>
			
			<List>
				<DOB>
					<Type>Date</Type>
					<PlaceHolder></PlaceHolder>
					<Value></Value>
					<Style>SelfEnrollText60</Style>
				</DOB>
			</List>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content></Content>
						<Style>SelfEnrollLabel5_1026</Style>
					</Display>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo1>
		<Type>Combo</Type>
		<Style>SelfEnrollCombo2_1026</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Mobile Number</Content>
						<Style>SelfEnrollLabel35_1026</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<MobileNumber>
						<Type>Number</Type>
						<Value></Value>
						<PlaceHolder></PlaceHolder>
						<Size>15</Size>
						<Style>SelfEnrollText60</Style>
					</MobileNumber>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content></Content>
						<Style>SelfEnrollLabel5_1026</Style>
					</Display>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo1>
		<Type>Combo</Type>
		<Style>SelfEnrollCombo2_1026</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Email ID</Content>
						<Style>SelfEnrollLabel35_1026</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<EmailId>
						<Type>Text</Type>
						<Value></Value>
						<PlaceHolder></PlaceHolder>
						<Size>32</Size>
						<Style>SelfEnrollText60</Style>
					</EmailId>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content></Content>
						<Style>SelfEnrollLabel5_1026</Style>
					</Display>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
     
	
	  <DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	  </DivDataType>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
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
</Android_SelfEnrollmentOnlineDetails>