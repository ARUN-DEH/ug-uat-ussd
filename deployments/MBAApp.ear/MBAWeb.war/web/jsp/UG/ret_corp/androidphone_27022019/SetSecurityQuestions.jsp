<%@ include file="CommonInclude.jsp" %>
<SetSecurityQuestions>
<HeaderCustom>

		<Type>Custom</Type>

		<DataTypeName>PageHead</DataTypeName>

		<Data>

			<Style1>FBHeadingLeft</Style1>

			<Name>Set Security Questions</Name>

			<HeadIndicator>NotHead</HeadIndicator>

			<Dummy1>NA</Dummy1>

			<Dummy2>NA</Dummy2>

			<Dummy3>NA</Dummy3>

			<Dummy4>NA</Dummy4>

			<Dummy5>NA</Dummy5>


			<Icon1>alertson_normal.png</Icon1>

			<Link1>NoPageLink</Link1>


			<Icon2>statistics_normal.png</Icon2>

			<Link2>NoPageLink </Link2>


			<Icon3>sale_normal.png</Icon3>

			<Link3>NoPageLink </Link3>


			<Icon4>favourite_normal.png</Icon4>

			<Link4>NoPageLink</Link4>


			<Icon5>preferences_normal.png</Icon5>

			<Link5>NoPageLink</Link5>

<mba:favorite/>

			<mba:Help/>
			
			<Himg1>More_icon.png</Himg1>

			<Hlink1>NoPageLink</Hlink1>




			<Endflg>EndHere</Endflg>

			<Flg>Y</Flg>


		</Data>

	</HeaderCustom>


	<DivDataType>
		<Type>DIVStart</Type>
		<Style>FBActiDivAnswer</Style>
		<Value>DivDataType</Value>
	</DivDataType>

	

	<mba:forEach items="${SECURITY_QUESTIONS}" var="questions" varStatus="rowCounter" begin="0">
	

					<SECURITY_QUESTION${rowCounter.index+1}>
					<Type>CheckBox</Type>
					<Style>ar_FBRememberCheckBox_left</Style>
					<Title></Title>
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
						<Style>Answer_Text</Style>
					</Answer${rowCounter.index+1}>
					
	
					<SECURITY_ANSWER${rowCounter.index+1}>
					<Title></Title>
					<Type>Text</Type>
					<Style>Actext3_Answer</Style>
					<Value></Value>
					<Size>80</Size>
					</SECURITY_ANSWER${rowCounter.index+1}>
	</mba:forEach>

	<lb>
		<Type>LineBreak</Type>
	</lb>

	<lb>
		<Type>LineBreak</Type>
	</lb>	
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<ConfirmRq>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit</Value>
					<Style>FBsingleButton</Style>
					<OnClick></OnClick>
				</ConfirmRq>
	
			</List>
			
		</ComboList>
	</ButtonCombo>	 

	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>
	
		<Back>
		<Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
		<Data>
			<BackRqd>Y</BackRqd>
		</Data>
	</Back>
</SetSecurityQuestions>
