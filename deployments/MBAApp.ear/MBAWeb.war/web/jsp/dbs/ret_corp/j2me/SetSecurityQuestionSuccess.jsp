<%@ include file="CommonInclude.jsp" %>
<c:set var="securityQueFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['SEC_QUE_FLAG']}" />
<c:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
<SetSecurityQuestionSuccess>
	<mba:choose>
	<mba:when test="${not (securityQueFlag  eq 'Q')}">
	<jsp:include page="CommonHeader.jsp"></jsp:include>
	</mba:when>
	</mba:choose>

	<LineBreak1>
		<Type>Line</Type>
		<Style>clsLine</Style>
	</LineBreak1>

	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<__BACK__>
					<Type>Image</Type>
					<ImgSrc>backg20x20.png</ImgSrc>
					<AltText></AltText>
					<Style>backSuccessIcon</Style>
				</__BACK__>
			</List>
			
			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Set Security Questions</Content>
					<Style>headerText</Style>
				</Step1>
			</List>
			
			<List>
				<LogOut>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value>Logout</Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnLogOut</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>

			</List>

			<List>
				<__HOME__>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value>Home</Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnHome</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__HOME__>
			</List>

		</ComboList>
	</Combo1>
      
      <Line>
		<Type>LineBreak</Type>
	</Line>
	
	<Header>
		<Type>Display</Type>
		<Content>Answers of security questions set successfully.</Content>
	</Header>
	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>
	
	 <mba:choose>
	<mba:when test="${securityQueFlag eq 'Q'}">
	<Type>Combo</Type>
	<Style>buttonCombo</Style>
	<ComboList>
		<List>
			<CancelRq>
				<Type>Button</Type>
				<DisplayType>Submit</DisplayType>
				<Value>Cancel</Value>
				<Style>otpSelectButton</Style>
			</CancelRq>

		</List>

		<List>
			<Space>
				<Type>Space</Type>
				<Value>&amp;#160&amp;#160&amp;#160&amp;#160&amp;#160&amp;#160</Value>
			</Space>
		</List>

		<List>
			<mba:choose>
			<mba:when test="${buildtype eq 'Pwd'}">
			<LoginRqPwd>
				<Type>Button</Type>
				<DisplayType>Submit</DisplayType>
				<Value>Login</Value>
				<Style>otpSelectButton</Style>
			</LoginRqPwd>
			</mba:when>
			<mba:otherwise>
				<LoginRqOtp>
				<Type>Button</Type>
				<DisplayType>Submit</DisplayType>
				<Value>Login</Value>
				<Style>otpSelectButton</Style>
				</LoginRqOtp>
			</mba:otherwise>
			</mba:choose>
		</List>
	</ComboList>
	</mba:when>
	<mba:otherwise>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Value>successLinkBar</Value>
	</SampleDivStart>
	<message>
		<Type>Display</Type>
		<Content>You may like to browse other related services</Content>
	</message>
	<SampleDivEnd>
		<Type>DIVEnd</Type>
	</SampleDivEnd>
		<Type>HyperlinkDisplay</Type>
		<Content>Personalize</Content>
		<mba:url>PersonalizeMenu</mba:url>
		<Style>TabStyle</Style>
	</mba:otherwise>
	</mba:choose>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>	
	
	
</SetSecurityQuestionSuccess>