<%@ include file="CommonInclude.jsp" %>
<c:set var="securityQueFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['SEC_QUE_FLAG']}" />
<SetSecurityQuestions>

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
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value></Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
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
					<Value></Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnLogOut</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>

			</List>
			<mba:favorite/>
			<mba:Help/> 
			
			<mba:choose>
			<mba:when test="${not (securityQueFlag  eq 'Q')}">
			<List>
				<__HOME__>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value></Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnHome</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__HOME__>
			</List>
			</mba:when>
			</mba:choose>
		</ComboList>
	</Combo1>
      
        <Line>
		<Type>LineBreak</Type>
	</Line>


	
	<mba:forEach items="${SECURITY_QUESTIONS}" var="questions" varStatus="rowCounter" begin="0">
					<SECURITY_QUESTION${rowCounter.index+1}>
					<Type>CheckBox</Type>
					<Title></Title>
					<BlockStyle>questionText</BlockStyle>
					<Options>
						<Option>
							<Content>&#160;&#160;<mba:out value="${questions.questionDescription}"/></Content>
							<Value><mba:out value="${questions.questionId}"/></Value>
							<Style></Style>
						</Option>
					</Options>
					
					</SECURITY_QUESTION${rowCounter.index+1}>
					
					
					<Line1>
					<Type>LineBreak</Type>
					</Line1>
					
					<AnswerDisplay>
					<Type>Display</Type>
					<Content>Answer</Content>
					<Style>answerDisplay</Style>
					</AnswerDisplay>	
	
					<SECURITY_ANSWER${rowCounter.index+1}>
					<Title></Title>
					<Type>Text</Type>
					<BlockStyle>answerText</BlockStyle>
					<Value></Value>
					<Size>80</Size>
					</SECURITY_ANSWER${rowCounter.index+1}>
					
					<Line1>
					<Type>LineBreak</Type>
					</Line1>
							
	</mba:forEach>
	
	<Line1>
		<Type>LineBreak</Type>
	</Line1>
	
	<ConfirmRq>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Submit</Value>
		<Style>selectButton</Style>
	</ConfirmRq>

<helpPage>
      <Type>HiddenDisplay</Type>
      <Content>SetSecurityQuestions</Content>
     </helpPage>
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>	
		
	
</SetSecurityQuestions>