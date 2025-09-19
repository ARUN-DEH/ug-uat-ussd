<%@ include file="CommonInclude.jsp" %>
<Android_AlreadyEbankChanConfirm>
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Channel Selection Confirmation</Name>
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
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>
<mba:set var="NewRegisteredChannels" value="${NEW_REG_FLAVORS}"/>
<mba:set var="NewDeRegisteredChannels" value="${NEW_DEREG_FLAVORS}"/>
					
<DivDataType>
		<Type>DIVStart</Type>
		<Style>SelfEnrollDivType</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	
		
		<Display>
			<Type>Display</Type>
			<Content>Please Confirm the selection,</Content>
			<Style>SelfEnroll_OtherChannel_Confirmation_MainLabel</Style>
			<!-- <Style>FBConfirmationMsgDisp</Style> -->
		</Display>

	
	<mba:if test="${NewRegisteredChannels.size()!='0'}">
	
	<Display>
			<Type>Display</Type>
			<Content>Registration:</Content>
			<Style>SelfEnroll_OtherChannel_Confirmation_SubLabel1</Style>
			<!-- <Style>SelfEnroll_OtherChannel_Confirmation_SubLabel1</Style> -->
		</Display>
	 <mba:forEach items="${CHANNAL_ARRAY}" var="channal" varStatus="counter"> 	
	 	<mba:if test="${NewRegisteredChannels.contains(channal.getChannal_code())}">
		<Display>
			<Type>Display</Type>
			<Content><mba:out value="${channal.getChannal_Name()}" /></Content>
			<Style>SelfEnroll_OtherChannel_Confirmation_SubLabel2</Style>
			<!-- <Style>FBConfirmationMsgDisp</Style> -->
		</Display>
		</mba:if>
	 </mba:forEach>
	</mba:if>
	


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
		<Style>SelfEnrollButtonCombo_1026</Style>
		<ComboList>			
			<List>
<c:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />			
				<mba:choose>
<mba:when test="${buildtype eq 'Pwd'}">
<SelfEnroll_Channel_Cancel_AlreadyEbank>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>SelfEnrollCancelButton_1026</Style>	
					<OnClick>Android_LoginTabRqUserPwd.xml</OnClick>
				</SelfEnroll_Channel_Cancel_AlreadyEbank>
</mba:when>
<mba:otherwise>
<SelfEnroll_Channel_Cancel_AlreadyEbank>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>SelfEnrollCancelButton_1026</Style>	
					<OnClick>Android_LoginTabRq.xml</OnClick>
				</SelfEnroll_Channel_Cancel_AlreadyEbank>
</mba:otherwise>
</mba:choose>
						
				
			</List>
			<List>
				
				<SelfEnroll_OtherChannel_Confirm_AlreadyEbank>  
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Proceed</Value>
					<Style>SelfEnrollSubmitButton_1026</Style>
				</SelfEnroll_OtherChannel_Confirm_AlreadyEbank>
					
			</List>
		</ComboList>
	</ButtonCombo>


			
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	<Back>
               <Type>Custom</Type>
				<DataTypeName>CustomBack</DataTypeName>
              <Data>
                        <BackRqd>Y</BackRqd>                      
              </Data>        
    </Back>

</Android_AlreadyEbankChanConfirm>