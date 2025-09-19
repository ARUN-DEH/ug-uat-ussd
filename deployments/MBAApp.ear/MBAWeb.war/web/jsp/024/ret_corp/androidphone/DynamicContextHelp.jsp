<%@ include file="CommonInclude.jsp" %>
<% pageContext.setAttribute("help", cm.get("DYNAMIC_HELP_DATA"));%>
<Android_faq>

<Line1>

		<Type>Line</Type>

		<Style>iWealth_redLine1</Style>

	</Line1>


	<Combo1>

		<Type>Combo</Type>

		<Style>icici_headercombo</Style>

		<ComboList>

	

		<Display>

		<Type>Display</Type>

		<Content>Help</Content>

		<Style>icici_headerleftisplay</Style>

		</Display>

		

		

					

		</ComboList>

	</Combo1>
	<Line1>

		<Type>Line</Type>

		<Style>iWealth_redLine1</Style>

	</Line1>

<DivDataType>

		<Type>DIVStart</Type>

		<Style>icici_actDiv</Style>

		<Value>DivDataType</Value>

</DivDataType>

 	
 		
 <DisclaimerText>

 			<Type>Display</Type>

 			<Content>${help.pagehead}</Content>

 			<Style>icici_helpItalic</Style>

 		</DisclaimerText>
	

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

	<Style>icici_locatedispbold</Style>

</DisclaimerText>

<DisclaimerText>

	<Type>Display</Type>

	<Content>${helpList.value}</Content>

	<Style>icici_helpItalic</Style>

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

 			<Style>icici_helpItalic</Style>

 		</DisclaimerText>
 		
 		<lb>

 		<Type>LineBreak</Type>

 		</lb>
<mba:forEach items="${help.paramList}" var="paramList1" >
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
					<Style>FBret_disp22</Style>
				</Text>
			</List>
				<List>
				<Text>
					<Type>Display</Type>
					<Content>${paramList1.name}</Content>
					<Style>FBret_disp11</Style>
				</Text>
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



	<ButtonDismiss>

					<Type>Button</Type>

					<DisplayType>Button</DisplayType>

					<Value>OK</Value>

					<Style>icici_submitbutton</Style>

					<OnClick><mba:out name="helpPage" object="cache"/></OnClick>

				</ButtonDismiss>



<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>

</Android_faq>