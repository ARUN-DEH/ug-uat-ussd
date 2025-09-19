<%@ include file="CommonInclude.jsp" %>
 <!-- To Skip security questions if already answered -->
<c:set var="securityQueFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['SEC_QUE_FLAG']}" />
<mba:choose>	   
<mba:when test="${securityQueFlag eq 'Q' }">
			
<Android_AlreadyEbankSecQues>
<!-- MBK_008 Android Self Enrollment start -->
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Register for Security Questions</Name>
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

<DivDataType>
		<Type>DIVStart</Type>
		<Style>akhil_fbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
   
   <mba:forEach items="${SECURITY_QUESTIONS}" var="questions" varStatus="rowCounter" begin="0">
	

					<SECURITY_QUESTION${rowCounter.index+1}>
					<Type>CheckBox</Type>
					<Style>ar_FBRememberCheckBox_left</Style>
					<Title></Title>
					<Options>
						<Option>
							<Content>&#160;&#160;<mba:out value="${questions.questionDescription}"/></Content>
							<Value><mba:out value="${questions.questionId}"/></Value>
						</Option>
					</Options>
					</SECURITY_QUESTION${rowCounter.index+1}>
		
		
					<Answer${rowCounter.index+1}>
						<Type>Display</Type>
						<Content>Answer</Content>
						<Style>Answer_Text</Style>
					</Answer${rowCounter.index+1}>
	
					<SECURITY_ANSWER${rowCounter.index+1}>
					<Title></Title>
					<Type>Text</Type>
					<Style>Actext3_Answer</Style>
					<Value></Value>
					<Size>80</Size>
					</SECURITY_ANSWER${rowCounter.index+1}>
	</mba:forEach>
	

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
			   <SelfEnroll_AlreadyEbanking_SecQues_Skip>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Skip</Value>
					<Style>FBcancel_button</Style>
					<!--OnClick>Android_LoginRq_UserPwd.xml</OnClick>-->
				</SelfEnroll_AlreadyEbanking_SecQues_Skip>
			</List>
			<List>
				<SelfEnroll_AlreadyEbanking_SecQues_Submit>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit</Value>
					<Style>FBWrapButton</Style>
		            <!-- <OnClick>Android_SelfEnrolmentSuccess</OnClick> -->
				</SelfEnroll_AlreadyEbanking_SecQues_Submit>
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
		                        <BackRqd>N</BackRqd>
								<ToastMessage>Back disabled</ToastMessage>
		              </Data>        
    </Back>
    <!-- MBK_008 Android Self Enrollment start -->
</Android_AlreadyEbankSecQues>

</mba:when>
<mba:otherwise>
   <jsp:forward page="Android_ChannelsSuccess.jsp"></jsp:forward>
</mba:otherwise>
</mba:choose>