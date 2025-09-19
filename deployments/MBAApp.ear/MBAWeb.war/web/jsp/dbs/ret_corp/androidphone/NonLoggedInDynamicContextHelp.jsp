<%@ include file="CommonInclude.jsp" %>

<NonLoggedInDynamicContextHelp>

<HeaderCustom>

		<Type>Custom</Type>

		<DataTypeName>PageHead</DataTypeName>

		<Data>

			<Style1>FBHeadingLeft</Style1>
			<Header>${dynamichelp.pagehead}</Header>
						
			<HeadIndicator>NotHead</HeadIndicator>
			<Dummy>Dummy</Dummy>
			<Dummy>Dummy</Dummy>
			<Dummy>Dummy</Dummy>
			<Dummy>Dummy</Dummy>
			<Dummy>dummy</Dummy>
			
			<Icon1>alertson_normal.png</Icon1>
	
			<Link1>NoPageLink</Link1>


			<Icon2>statistics_normal.png</Icon2>

			<Link2>NoPageLink</Link2>


			<Icon3>sale_normal.png</Icon3>

			<Link3>NoPageLink </Link3>


			<Icon4>favourite_normal.png</Icon4>

			<Link4>NoPageLink</Link4>


			<Icon5>preferences_normal.png</Icon5>

			<Link5>NoPageLink</Link5>


			<Himg1>More_icon.png</Himg1>

			<Hlink1>NoPageLink</Hlink1>
			<Endflg>EndHere</Endflg>
           		  <Flg>N</Flg>

		</Data>

	</HeaderCustom>

<DivDataType>

		<Type>DIVStart</Type>

		<Style>fbSearchTransactiondiv2</Style>

		<Value>DivDataType</Value>

</DivDataType>

 	
 		
 <DisclaimerText>

 			<Type>Display</Type>

 			<Content>${dynamichelp.pagehead}</Content>

 			<Style>FBRetailComboStyle</Style>

 		</DisclaimerText>
	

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

	<Style>FBRetailComboStyle</Style>

</DisclaimerText>

<DisclaimerText>

	<Type>Display</Type>

	<Content>${helpList.value}</Content>

	<Style>FBRetailComboStyle</Style>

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

	<Style>FBRetailComboStyle</Style>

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
					<Style>FBret_disp22</Style>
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



			<HelpOk>

					<Type>Button</Type>

					<DisplayType>Button</DisplayType>

					<Value>OK</Value>

					<Style>FBsubmit_button</Style>


				</HelpOk>



<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>

</NonLoggedInDynamicContextHelp>