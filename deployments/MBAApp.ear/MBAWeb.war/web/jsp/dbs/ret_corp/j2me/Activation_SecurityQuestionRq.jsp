<%@ include file="CommonInclude.jsp" %>
<Activation_SecurityQuestionRq>
				
	<%@ include file="CommonHeader.jsp" %>
	
	<!-- HEADER -->
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>

			<List>
				<__BACK__>
					<Type>Button</Type>
					<Value>Back</Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
			</List>

			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Activate</Content>
					<Style>headerText</Style>
				</Step1>
			</List>
			
			<mba:Help />
			
		</ComboList>
	</Combo1>
	<!-- HEADER! -->

	<Text>
		<Type>Display</Type>
		<Content>Enter the Security Questions</Content>
		<Style>WFMB</Style>
	</Text>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<mba:set var="userDetails" value="${ValueObject2}"></mba:set>
	<mba:forEach items="${ValueObject1}" var="securityQuestions"
		varStatus="rowCounter" begin="0">
		<Question${rowCounter.index}>
			<Type>
				<mba:out value="${securityQuestions.mFieldType}" />
			</Type>
			<Type>Text</Type>
			<Title>
				<mba:choose>
					<mba:when test="${securityQuestions.mFieldType eq 'DATE'}">
						<mba:out value="${securityQuestions.mSecurityDesc} (${userDetails.dateFormat})" />
					</mba:when>
					<mba:otherwise>
						<mba:out value="${securityQuestions.mSecurityDesc}" />
					</mba:otherwise>
				</mba:choose>
			</Title>
			<Size>25</Size>
			<Rqd>true</Rqd>
			<Style>TextInputBox</Style>
		</Question${rowCounter.index}>

		<LineBreak>
			<Type>LineBreak</Type>
		</LineBreak>
	</mba:forEach>

	<ButtonCombo>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Cancel>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Cancel</Value>
					<BtnValue>Cancel</BtnValue>
					<Style>selectButton</Style>
					<ValidationEnabled>False</ValidationEnabled>
				</Cancel>

			</List>
			<List>
				<Validate_Credentials>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Activate</Value>
					<BtnValue>Activate</BtnValue>
					<Style>selectButton</Style>
				</Validate_Credentials>
			</List>
		</ComboList>
	</ButtonCombo>

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />

</Activation_SecurityQuestionRq>