<%@ include file="CommonInclude.jsp" %>
<% pageContext.setAttribute("help",cm.get("HELP_OBJECT"));%>
<ContextHelp>

<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<Display>
					<Type>Display</Type>
					<Content>${help.pagehead}</Content>
					<Style>headerText</Style>
				</Display>
			</List>
			<List>
				<LogOut>
					<Type>Button</Type>
					<Value></Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnLogOut</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>
			</List>
		</ComboList>
	</Combo1>


<mba:forEach items="${help.questionList}" var="helpList" >
<lb>

 		<Type>LineBreak</Type>

 		</lb>

 		<lb>

 		<Type>LineBreak</Type>

 		</lb>



<DisclaimerText>

	<Type>Display</Type>

	<Content>${helpList.name}</Content>

	<Style>Bodytext</Style>

</DisclaimerText>
<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

<DisclaimerText>

	<Type>Display</Type>

	<Content>${helpList.value}</Content>

	<Style>Bodytext</Style>

</DisclaimerText>


</mba:forEach>

<DivDataType>

		<Type>DIVEnd</Type>

		<Value>DivDataType</Value>

</DivDataType>

<lb>

<Type>LineBreak</Type>

</lb>

				<__BACK__>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<BtnValue>Ok</BtnValue>
					<Value>Ok</Value>
					<Style>Centrealignedbtn</Style>	
				</__BACK__>
				
				

<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>

</ContextHelp>