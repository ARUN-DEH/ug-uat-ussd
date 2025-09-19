<%@ include file="CommonInclude.jsp" %>
<ContextDynamicHelp>


	<Combo1>

		<Type>Combo</Type>

		<Style>headerBarText</Style>

		<ComboList>

			<List>
				<Display>
					<Type>Display</Type>
					<Content>${dynamichelp.pagehead}</Content>
					<Style>headerText</Style>
				</Display>
			</List>
			<List>
				<LogOut>
					<Type>Button</Type>
					<Value>Logout</Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnLogOut</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>
			</List>
		</ComboList>

	</Combo1>
	

<mba:forEach items="${dynamichelp.questionList}" var="helpList" >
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



<lb>

 		<Type>LineBreak</Type>

 		</lb>
 		
 		<lb>

 		<Type>LineBreak</Type>

 		</lb>

 <DisclaimerText>

 			<Type>Display</Type>

 			<Content>For Password, following rules have to be followed.</Content>

 			<Style>BodytextCol1</Style>

 		</DisclaimerText>
 		
 		<lb>

 		<Type>LineBreak</Type>

 		</lb>
<mba:forEach items="${dynamichelp.paramList}" var="paramList1" >
<lb>

 		<Type>LineBreak</Type>

 		</lb>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	
	<Combo3>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
		
			<List>
				<Text>
					<Type>Display</Type>
					<Content>${paramList1.value}</Content>
					<Style>BodytextCol2</Style>
				</Text>
			</List>
				<List>
			<mba:choose>
				<mba:when test="${paramList1.name eq 'L'}">
				
				<Text>
					<Type>Display</Type>
					<Content>LOWER</Content>
					<Style>BodytextCol2</Style>
				</Text>
			
				</mba:when>
				<mba:when test="${paramList1.name eq 'U'}">
				
				<Text>
					<Type>Display</Type>
					<Content>UPPER</Content>
					<Style>BodytextCol2</Style>
				</Text>
			
				</mba:when>
			<mba:otherwise>
				
				<Text>
					<Type>Display</Type>
					<Content>${paramList1.name}</Content>
					<Style>BodytextCol2</Style>
				</Text>
			
			</mba:otherwise>
			</mba:choose>
			
			</List>
		</ComboList>
	</Combo3>
	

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

</ContextDynamicHelp>