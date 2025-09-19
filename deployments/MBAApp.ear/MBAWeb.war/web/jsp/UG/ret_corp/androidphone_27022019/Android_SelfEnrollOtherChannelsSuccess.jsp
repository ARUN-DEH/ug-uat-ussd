<%@ include file="CommonInclude.jsp" %>
<mba:set var="NewDeRegisteredChannels" value="${NEW_DEREG_FLAVORS}"/>
<Android_SelfEnrollOtherChannelsSuccess>
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Register For Other Channels</Name>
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

	
		

<mba:forEach var="channal" items="${resultMap}"  varStatus="counter"> 	

<Combo1>
		<Type>Combo</Type>
		<Style></Style>
		<ComboList>
		<List>
		
		</List>
		<Display>
			<Type>Display</Type>
			<Content><mba:out value="${channal.key}"/>:</Content>
			<Style>SelfEnroll_OtherChannel_Success_MainLabelBold</Style>
			<!-- <Style>FBConfirmationMsgDisp</Style> -->
		</Display>
		<List>
		<Display>
			<Type>Display</Type>
			<Content><mba:out value="${channal.value}"/></Content>
			<Style>SelfEnroll_OtherChannel_Success_MainLabel</Style>
			<!-- <Style>FBConfirmationMsgDisp</Style> -->
		</Display>
		</List>
		</ComboList>
	</Combo1>
<LineBreak1>
				<Type>LineBreak</Type>
			</LineBreak1>
		<%-- <Display>
			<Type>Display</Type>
			<Content><b><mba:out value="${channal.key}"/></b>:<mba:out value="${channal.value}"/></Content>
			<Style>SelfEnroll_OtherChannel_Confirmation_MainLabel</Style>
			<!-- <Style>FBConfirmationMsgDisp</Style> -->
		</Display> --%>
	
</mba:forEach>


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
				<Button>
				<SelfEnrollOtherChannelsSuccessOk>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Ok</Value>
					<Style>FBretOKbutton_Left</Style>
					<c:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
                    <mba:choose>
                    <mba:when test="${buildtype eq 'Pwd'}">
					    <mba:choose>
                        <mba:when test="${NewDeRegisteredChannels.contains('G')}"> 
                         <OnClick>Android_LogOut&amp;__LOGOUT__=__LOGOUT__&amp;USER_TYPE=1&amp;AndroidLPage=Android_LoginTabRqUserPwd.xml</OnClick>
                        </mba:when>
						<mba:otherwise>
                         <OnClick>Android_MorePageUserPwd</OnClick>	 
                    </mba:otherwise>
                    </mba:choose>
                    </mba:when>
                    <mba:otherwise>
					    <mba:choose>
                        <mba:when test="${NewDeRegisteredChannels.contains('G')}"> 
                         <OnClick>Android_LogOut&amp;__LOGOUT__=__LOGOUT__&amp;USER_TYPE=1&amp;AndroidLPage=Android_LoginTabRq.xml</OnClick>
                        </mba:when>
						<mba:otherwise>
                         <OnClick>Android_MorePage</OnClick>	 
                        </mba:otherwise>
                        </mba:choose>
                          
                    </mba:otherwise>
                    </mba:choose>				
				</SelfEnrollOtherChannelsSuccessOk>				
				</Button>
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
                        <BackRqd>N</BackRqd>
                        <ToastMessage>Back disabled</ToastMessage>
              </Data>        
    </Back>

</Android_SelfEnrollOtherChannelsSuccess>