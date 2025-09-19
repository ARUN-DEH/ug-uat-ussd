<%@ include file="CommonInclude.jsp" %>
<c:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
<Android_AlreadyEbankConfirm>
<!-- <tTabTemplates>removetTab</tTabTemplates> -->
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Welcome To Finacle Mobile Banking</Name>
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

<mba:set var="channels" value="${INDIVIDUAL_IDS}"/>	
<mba:set var="ShowSuccess" value="${SHOW_SUCCESS_PAGE}"/>	

<DivDataType>
		<Type>DIVStart</Type>		
		<Style>SelfEnroll_OtherChannel_Success_div</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

<mba:choose>
<mba:when  test="${channels.containsKey('G')}">	

	
		
		
		<Display>
			<Type>Display</Type>
			<Content>User is already registered to mobile banking channel. Please click below to login with your credentials</Content>
			<Style>SelfEnroll_OtherChannel_Success_MainLabel</Style>
			<!-- <Style>FBConfirmationMsgDisp</Style> -->
		</Display>
		
		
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


	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			
			<List>
				<mba:choose>
				<mba:when  test="${buildtype eq 'Pwd'}">	
				<SelfEnrollAlrdyEbankNoRegister>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Go to Login Page</Value>
					<Style>FBretOKbutton_Left</Style>
					<OnClick>Android_LoginTabRqUserPwd.xml</OnClick>	
				</SelfEnrollAlrdyEbankNoRegister>	
                </mba:when>
				<mba:otherwise>	
				<SelfEnrollAlrdyEbankNoRegister>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Go to Login Page</Value>
					<Style>FBretOKbutton_Left</Style>
					<OnClick>Android_LoginTabRq.xml</OnClick>	
				</SelfEnrollAlrdyEbankNoRegister>
				</mba:otherwise>
				</mba:choose>
				
			</List>
		</ComboList>
	</ButtonCombo>	
</mba:when>
<mba:otherwise>

<Display>
			<Type>Display</Type>
			<Content>You are trying to enroll for mobile banking channel. Do you want to continue?</Content>
			<Style>SelfEnroll_OtherChannel_Success_MainLabel</Style>
			<!-- <Style>FBConfirmationMsgDisp</Style> -->
		</Display>
		
		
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


	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			
			<List>
				
				<SelfEnrollAlrdyEbankRegister>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Yes</Value>
					<Style>FBretOKbutton_Left</Style>
				</SelfEnrollAlrdyEbankRegister>				
				
			</List>
			
			<List>
				<mba:choose>
				<mba:when  test="${buildtype eq 'Pwd'}">	
				<SelfEnrollAlrdyEbankNoRegister>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>No</Value>
					<Style>FBretOKbutton_Left</Style>
					<OnClick>Android_LoginTabRqUserPwd.xml</OnClick>	
				</SelfEnrollAlrdyEbankNoRegister>	
                </mba:when>
				<mba:otherwise>	
				<SelfEnrollAlrdyEbankNoRegister>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>No</Value>
					<Style>FBretOKbutton_Left</Style>
					<OnClick>Android_LoginTabRq.xml</OnClick>	
				</SelfEnrollAlrdyEbankNoRegister>
				</mba:otherwise>
				</mba:choose>	
				
			</List>
		</ComboList>
	</ButtonCombo>
</mba:otherwise>
</mba:choose>

<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	 <USER_TYPE>
		<Type>HiddenDisplay</Type>
		<Content>1</Content>
	</USER_TYPE>
	
	<Language>
		<Type>HiddenDisplay</Type>
		<Content>en</Content>
	</Language>
	
	
	<Back>
		               <Type>Custom</Type>
						<DataTypeName>CustomBack</DataTypeName>
		              <Data>
		                        <BackRqd>N</BackRqd>
								<ToastMessage>Back disabled</ToastMessage>	
		              </Data>        
    </Back>
</Android_AlreadyEbankConfirm>