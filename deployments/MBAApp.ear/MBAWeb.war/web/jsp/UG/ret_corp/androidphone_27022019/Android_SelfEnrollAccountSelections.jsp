<%@ include file="CommonInclude.jsp" %>
<Android_SelfEnrollAccountSelections>
<!-- MBK_008 Android Self Enrollment start -->
<!-- <tTabTemplates>removetTab</tTabTemplates> -->
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Account Selections</Name>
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
   
   
    <Text>
        <Type>Display</Type>
        <Content>Please select the Accounts you want to register</Content>
        <Style>SelfEnrollmentTextLabel2_1026</Style>
     </Text>  
     
     
     <Rec1>
		<Column1>
			<Combo>
				<Type>Combo</Type>
				<Style>AccSelectionTableHead</Style>
				<Comlolist>
					<List>
						<Account_Selection_Chkbox_Header>
		                <Type word-wrap="True">CheckBox</Type>
		                <DisplayStyle>C</DisplayStyle>
                        <Options>
	                       <Option>
	                       <Content></Content>
	                       <Value>all</Value>
	                       <Checked>0</Checked>
	                       </Option>
                        </Options>
                        </Account_Selection_Chkbox_Header>
					</List>
					
					<List>
						<SimpleDispCol>
						<Type>Display</Type>
							<Content>Account No.</Content>
							<Style>AccSelectionTableHeadRow</Style>
						</SimpleDispCol>
					</List>
					<List>
						<MultiLingCol>
							<Type>Display</Type>
							<Content>Account Type</Content>
							<Style>AccSelectionTableHeadRow</Style>
						</MultiLingCol>
					</List>
					<List>
						<SimpleDispCol1>
						<Type>Display</Type>
							<Content>Status</Content>
							<Style>AccSelectionTableHeadRow</Style>
						</SimpleDispCol1>
					</List>
				</Comlolist>
			</Combo>
		</Column1>
	</Rec1>
	
<!-- <ListViews>
	<Type>ListView</Type>
	<Style>MainListStyle</Style>
	<List> -->
	<mba:forEach items="${SELF_ENROLL_ACCOUNT_LIST}" var="accounts" varStatus="position">
	<mba:out value="${position.index}"/>
   <Rec1>
		<Column1>
			<Combo>
				<Type>Combo</Type>
				<Style><mba:out value="${position.index%2 == '0' ? 'SelfEnrollOfflineChannelRow2_1026' :'SelfEnrollOfflineChannelRow1_1026'}"/></Style>
				<Comlolist>
					<List>
						<Account_Selection_Chkbox_Row>
		                <Type word-wrap="True">CheckBox</Type>
		                <DisplayStyle>C</DisplayStyle>
                        <Options>
	                       <Option>
	                       <Content></Content>
	                       <Value><mba:out value="${accounts.accountNumber}"/></Value>
	                       <Checked>0</Checked>
	                       </Option>
                        </Options>
                        </Account_Selection_Chkbox_Row>
					</List>
					<List>
						<SimpleDispCol>
							<Type>Display</Type>
							<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Content>
							<Style>AccSelectionRowText</Style>
						    <Value><mba:out value="${position.index}"/></Value>
						</SimpleDispCol>
					</List>
					<List>
						<SimpleDispCol1>
							<Type>Display</Type>
							<Value><mba:out value="${position.index}"/></Value>
							<Content><mba:out value="${accounts.accountType}" /></Content>
							<Style>AccSelectionRowText</Style>
						
						</SimpleDispCol1>
					</List>

					<List>
						<SimpleDispCol1>
							<Type>Display</Type>
							<Value><mba:out value="${position.index}"/></Value>
						    <Content><mba:out value="${accounts.statusAcc}"/></Content>
							<Style>AccSelectionRowText</Style>
						</SimpleDispCol1>
					</List>
				
				</Comlolist>
			</Combo>
		</Column1>
	</Rec1>

	</mba:forEach>
<!-- 	</List>
	</ListViews> -->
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
			<c:set var="SequiryQnsnMode" value="${requestScope['UI_CACHE_MANAGER'].cache['SECURITY_QUESTION_MODE']}" />
			<mba:choose>
            <mba:when test="${SequiryQnsnMode eq 'Y'}">
             <List>
				<Skip_btn>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Skip</Value>
					<Style>FBWrapButton</Style>
					<!-- <OnClick>Android_LoginRq_UserPwd.xml</OnClick> -->
				</Skip_btn>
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
            </mba:when>
		    <mba:otherwise>
		    <List>
				<Accnt_Skip>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Skip</Value>
					<Style>FBWrapButton</Style>
					<!-- <OnClick>Android_LoginRq_UserPwd.xml</OnClick> -->
				</Accnt_Skip>
			</List>
			<List>
				<Accnt_Submit>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit</Value>
					<Style>FBWrapButton</Style>
		            <!-- <OnClick>Android_SelfEnrolmentSuccess</OnClick> -->
				</Accnt_Submit>
			</List>
		    </mba:otherwise>
		    </mba:choose>	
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
</Android_SelfEnrollAccountSelections>