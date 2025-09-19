<%@ include file="CommonInclude.jsp" %>
<ExistingEBSetSecurityQuestions>
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Set Security Questions</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<mba:Help/>
		</ComboList>
	</Combo1>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<c:set var="securityQueFlag" value="${requestScope['UI_CACHE_MANAGER'].cache['SEC_QUE_FLAG']}" />
	<mba:choose>	   
		<mba:when test="${securityQueFlag eq 'Q' }">
			<mba:forEach items="${SECURITY_QUESTIONS}" var="questions" varStatus="rowCounter" begin="0">
				<SECURITY_QUESTION${rowCounter.index+1}>
					<Type>CheckBox</Type>
					<Title></Title>
					<BlockStyle>questionText</BlockStyle>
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
					<Style>answerDisplay</Style>
				</Answer${rowCounter.index+1}>
			
				<SECURITY_ANSWER${rowCounter.index+1}>
					<Title></Title>
					<Type>Text</Type>
					<BlockStyle>answerText</BlockStyle>
					<Value></Value>
					<Size>80</Size>
				</SECURITY_ANSWER${rowCounter.index+1}>
			</mba:forEach>
			
			<LineBreak>
				<Type>LineBreak</Type>
			</LineBreak>
		
			<BtnContinue>
				<Type>Button</Type>
				<DisplayType>Submit</DisplayType>
				<Value>Submit</Value>
				<Style>selectButton</Style>
			</BtnContinue>
		
			<BtnSkip>
				<Type>Button</Type>
				<DisplayType>Submit</DisplayType>
				<Value>Skip</Value>
				<Style>selectButton</Style>
			</BtnSkip>
		</mba:when>
	
		<mba:otherwise>
		   <jsp:forward page="ExistingEBSuccess.jsp"></jsp:forward>
		</mba:otherwise>
	</mba:choose>
	
	<helpPage>
      <Type>HiddenDisplay</Type>
      <Content>ExistingEBSetSecurityQuestions</Content>
    </helpPage>

	<SessKey>
		<mba:out name="SESSION_KEY" object="cache"/>
	</SessKey>
	
	<mba:mbparam/>	

</ExistingEBSetSecurityQuestions>
