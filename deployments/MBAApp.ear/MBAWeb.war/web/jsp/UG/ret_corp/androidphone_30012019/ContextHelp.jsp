<%@ include file="CommonInclude.jsp" %>

<ContextHelp>

<HeaderCustom>

		<Type>Custom</Type>

		<DataTypeName>PageHead</DataTypeName>

		<Data>

			<Style1>FBHeadingLeft</Style1>
			<Header>${help.pagehead}</Header>
			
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
 			<Content>${help.pagehead}</Content>
 			<Style>FBRetailComboStyle</Style>
</DisclaimerText>	

<mba:forEach items="${help.questionList}" var="helpList" >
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
<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
</DivDataType>
<lb>
<Type>LineBreak</Type>
</lb>
	<!-- <ButtonDismiss>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>OK</Value>
					<Style>FBsubmit_button</Style>
					<OnClick><mba:out name="helpPage" object="cache"/></OnClick>
				</ButtonDismiss>-->
					<__BACK__>

					<Type>Button</Type>

					<DisplayType>Submit</DisplayType>

					<Value>OK</Value>

					<Style>FBsubmit_button</Style>

				</__BACK__>
				

<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</ContextHelp>