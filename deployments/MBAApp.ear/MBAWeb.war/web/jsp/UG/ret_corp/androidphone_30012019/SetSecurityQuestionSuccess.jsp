<%@ include file="CommonInclude.jsp" %>
<c:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
<c:set var="securityQueFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['SEC_QUE_FLAG']}" />
<SetSecurityQuestionSuccess>

<HeaderCustom>

		<Type>Custom</Type>

		<DataTypeName>PageHead</DataTypeName>

		<Data>

			<Style1>FBHeadingLeft</Style1>

			<Name>Set Security Questions</Name>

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


			<Himg3>faq_btn.png</Himg3>
			<Hlink3>NoPageLink</Hlink3>
			<Himg1>More_icon.png</Himg1>

			<Hlink1>NoPageLink</Hlink1>




			<Endflg>EndHere</Endflg>

			<Flg>N</Flg>


		</Data>

	</HeaderCustom>


	

	<DivDataType>
		<Type>DIVStart</Type>
		<Style>FBConfirmationDiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>


	<Combo1>
		<Type>Combo</Type>
		<Style>Act_MessageDisplay</Style>
		<ComboList>
		</ComboList>
	</Combo1>
	
	<List>
		<Display>
			<Type>CenterDisplay</Type>
			<Content>Answers of security questions set successfully.</Content>
			<Style>FBretDisp1_new</Style>
			<!-- <Style>FBConfirmationMsgDisp</Style> -->
		</Display>
	</List>


	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
	<lb>
		<Type>LineBreak</Type>
	</lb>
	<mba:choose>
	<mba:when test="${securityQueFlag eq 'Q'}">
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
			<mba:choose>
			<mba:when test="${buildtype eq 'Pwd'}">
				<LoginButtonPwd>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>OK</Value>
					<Style>FBWrapButton</Style>
				</LoginButtonPwd>
			</mba:when>
			<mba:otherwise>
				<LoginButton>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>OK</Value>
					<Style>FBWrapButton</Style>
				</LoginButton>
			</mba:otherwise>
			</mba:choose>
			</List>
			
		</ComboList>
	</ButtonCombo>
	</mba:when>	
	<mba:otherwise>
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<Ok_button>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Ok</Value>
					<Style>FBsingleButton</Style>
					<mba:choose>
					<mba:when test="${buildtype eq 'Pwd'}">
					<OnClick>Android_MorePageUserPwd</OnClick>
					</mba:when>
					<mba:otherwise>
					<OnClick>Android_MorePage</OnClick>
					</mba:otherwise>
					</mba:choose>
					
				</Ok_button>
	
			</List>
			
		</ComboList>
	</ButtonCombo>	 
	</mba:otherwise>
	</mba:choose>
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
</SetSecurityQuestionSuccess>

