<%@ include file="CommonInclude.jsp" %>
<c:set var="buildtype" value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
<ExistingEBUser>
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>			
			<List>
				<message>
					<Type>Display</Type>
					<Content>Welcome to Finacle Mobile Banking</Content>
					<Style>headerText</Style>
				</message>	
			</List>

			<mba:Help/> 
		</ComboList>
	</Combo1>

	<Header>
		<Type>Display</Type>
		<Content>Please enter your existing E-Banking Username and Password to enroll for Mobile Banking channels</Content>
		<Style>Bodytext</Style>
	</Header>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<CorpId>
		<Type>Text</Type>
		<Title>Username</Title>
		<Value></Value>
		<Style>Bodytext</Style>
	</CorpId>

	<PassWord>
		<Type>Password</Type>
		<Title>Password</Title>
		<Value></Value>
		<Style>Bodytext</Style>
	</PassWord>

	<BtnRegister>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Register</Value>
		<Style>selectButton</Style>
	</BtnRegister>

	<USER_TYPE>
		<Type>HiddenDisplay</Type>
		<Content>1</Content>
	</USER_TYPE>

	<helpPage>
		<Type>HiddenDisplay</Type>
		<Content>ExistingEBUser</Content>
	</helpPage>
	
	<c:set var="buildtype" value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
	<CancelRq>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<BtnValue>Back</BtnValue>
		<Value>Back</Value>
		<Style>selectButton</Style>
		<mba:choose>
			<mba:when test="${buildtype eq 'Pwd'}">
				<OnClick>SignOnRetRq_Pwd</OnClick>			
			</mba:when>
			<mba:otherwise>
				<OnClick>SignOnRetRq_OTP</OnClick>			
			</mba:otherwise>  
	    </mba:choose>   
 	</CancelRq>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</ExistingEBUser>
