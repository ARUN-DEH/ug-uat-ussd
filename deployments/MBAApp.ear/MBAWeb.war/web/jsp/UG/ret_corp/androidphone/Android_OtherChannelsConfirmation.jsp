<%@ include file="CommonInclude.jsp" %>
<Android_OtherChannelsConfirmation>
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
	
	<mba:if test="${NewDeRegisteredChannels.size()!='0'}">
	 <Display>
			<Type>Display</Type>
			<Content>De-Registration:</Content>
			<Style>SelfEnroll_OtherChannel_Confirmation_SubLabel1</Style>
			<!-- <Style>FBConfirmationMsgDisp</Style> -->
		</Display>
		<mba:forEach items="${CHANNAL_ARRAY}" var="channal" varStatus="counter"> 	
	 	<mba:if test="${NewDeRegisteredChannels.contains(channal.getChannal_code())}">
		<Display>
			<Type>Display</Type>
			<Content><mba:out value="${channal.getChannal_Name()}" /></Content>
			<Style>SelfEnroll_OtherChannel_Confirmation_SubLabel2</Style>
			<!-- <Style>FBConfirmationMsgDisp</Style> -->
		</Display>
		</mba:if>
	 </mba:forEach>
	
	
	<FlagForRichClientAlert>
		<Type>Custom</Type>
		<DataTypeName>MBtoClientDataPasser</DataTypeName>
		<Data>
		<mba:choose>
		<mba:when test="${NewDeRegisteredChannels.contains('G')}">
		<RichClient>Yes</RichClient>
		</mba:when>
		<mba:otherwise>
		<RichClient>No</RichClient>
		</mba:otherwise>
		</mba:choose>
		</Data>
	</FlagForRichClientAlert>
	
	<LineBreak1>
				<Type>LineBreak</Type>
			</LineBreak1>
			<%--For secondary authorization --%>
			<mba:authorization/>

	
	</mba:if>

			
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
				<SelfEnroll_OtherChannel_Confirm>  
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Proceed</Value>
					<Style>SelfEnrollSubmitButton_1026</Style>
				</SelfEnroll_OtherChannel_Confirm>
				</ButtonConfirm>
	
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

</Android_OtherChannelsConfirmation>