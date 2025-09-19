<%@include file="CommonInclude.jsp" %>
<Android_ChannalSelectionPostLogin>
<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Channel Selection</Name>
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
			<Flg>Y</Flg>
		</Data>
	</HeaderCustom>
	


	 <Text>
        <Type>Display</Type>
        <Content>Please select the channels for enrollment</Content>
        <Style>SelfEnrollmentMobileNumberLabel_1026</Style>
     </Text>  
		<Line>
		<Type>Line</Type>
		<Style>SelfEnrollLine_1026</Style>
	</Line>
	<DivDataType>
		<Type>DIVStart</Type>
		<Style>SelfEnrollDivType</Style>
		<Value>DivDataType</Value>
	</DivDataType> 
		<Combo2>
		<Type>Combo</Type>
		<Style></Style>
		<ComboList>
			<List>
	<Display>
		<Type>Display</Type>
		<Content></Content>
		<!-- <Style>SelfEnrollmentOfflineChannalselection_1026</Style> -->
  </Display>
   </List>
   <List>
   <Display>
		<Type>Display</Type>
		<Content>Channal Name</Content>
		<Style>SelfEnrollmentOfflineChannalselection_1026</Style>
  </Display>
   </List>
   </ComboList>
   </Combo2>
   
  <mba:forEach items="${CHANNAL_ARRAY}" var="channal" varStatus="counter"> 
									
		<Combo2>
		<Type>Combo</Type>
	<Style><mba:out value="${counter.index%2 == '0' ? 'SelfEnrollOfflineChannelRow1_1026' : 'SelfEnrollOfflineChannelRow2_1026'}"/></Style>
	<!-- 	<Style>SelfEnrollOfflineChannelRow1_1026</Style> -->
		<ComboList>
			<List>
			<MyData>	
	<%-- <<mba:out value="${channal.getChannal_Name()}" />> --%>
		<Type word-wrap="True">CheckBox</Type>
		<DisplayStyle>C</DisplayStyle>
        <Options>
	        <Option>
	        <Content></Content>
	        <Value><mba:out value="${channal.getChannal_code()}" /></Value>
	        <Checked><mba:out value="${channal.getChannal_Selection_Status()}" /></Checked>
	        </Option>
        </Options>
        </MyData>
  <%--  </<mba:out value="${channal.getChannal_Name()}" />> --%>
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
	
			<lb>
				<Type>LineBreak</Type>
			</lb>
		
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>SelfEnrollButtonCombo_1026</Style>
		<ComboList>
			
			<List>
				<Button>
				<SelfEnroll_Channel_Cancel>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>SelfEnrollCancelButton_1026</Style>	
					<c:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
                    <mba:choose>
                    <mba:when test="${buildtype eq 'Pwd'}">
                    <OnClick>Android_MorePageUserPwd</OnClick>	 
                    </mba:when>
                    <mba:otherwise>
                    <OnClick>Android_MorePage</OnClick>	 
                    </mba:otherwise>
                    </mba:choose>	
				</SelfEnroll_Channel_Cancel>				
				</Button>
			</List>
			<List>
				<ButtonConfirm>
				<SelfEnroll_Channel_Submit>  
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit</Value>
					<Style>SelfEnrollSubmitButton_1026</Style>
				</SelfEnroll_Channel_Submit>
				</ButtonConfirm>
	
			</List>
		</ComboList>
	</ButtonCombo>	
	

	
	<DivDataType>
				<Type>DIVEnd</Type>
				<Value>DivDataType</Value>
			</DivDataType>
	<lb>
		<Type>LineBreak</Type>
	</lb>

	<lb>
		<Type>LineBreak</Type>
	</lb>
		
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	
	<Back>
		<Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
		<Data>
			<BackRqd>Y</BackRqd>
		</Data>
	</Back>

</Android_ChannalSelectionPostLogin>