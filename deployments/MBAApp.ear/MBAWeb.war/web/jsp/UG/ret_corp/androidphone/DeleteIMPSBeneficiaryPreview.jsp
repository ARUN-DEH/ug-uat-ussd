<%@ include file="CommonInclude.jsp" %>
<DeleteIMPSBeneficiaryPreview>
<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			
			<Name>Delete Beneficiary</Name>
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
			
			<Himg1>More_icon.png</Himg1>
			<Hlink1>NoPageLink</Hlink1>
			
			<mba:Help/>
			
			<Endflg>EndHere</Endflg>
           	<Flg>Y</Flg>
		</Data>
	</HeaderCustom>	

	<Display>
					<Type>Display</Type>
					<Content>Delete IMPS Beneficiary</Content> 
					<Style>FBJAmount</Style> 
				</Display>
	
	<DivDataType>
		<Type>DIVStart</Type>
		<Style>akhil_fbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	<LineBreak1>
        <Type>LineBreak</Type> 
	</LineBreak1>
		
	
	
	
	
	<Combo3>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Remarks</Content>
					<Style>Display_Act</Style>
				</Text>
			</List>
			<List>
								<REMARKS>
									<Type>Text</Type>
									<Placeholder></Placeholder>
									<Style>Actext2</Style>
									<Rqd></Rqd>
									<Size>25</Size>
								</REMARKS>
			</List>
			
		</ComboList>
	</Combo3>
	
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	<mba:authorization/>
	
	<LineBreak1>
        <Type>LineBreak</Type> 
	</LineBreak1>

	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBretbuttonCombostyle</Style>
		<ComboList>
			
			<List>
				
				<Cancel>
				<Type>Button</Type>
				<DisplayType>Button</DisplayType>
				<Value>Cancel</Value>
				<Style>FBcancel_button</Style>
				<OnClick>Android_TransactionMenu</OnClick>
				</Cancel>
			</List>
			
			<List>
				<BtnDelImpsBenfConfirm>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit</Value>
					<Style>FB_myFBSubmit</Style>
				</BtnDelImpsBenfConfirm>
	
			</List>	
		</ComboList>
	</ButtonCombo>	
	
	
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
<mba:mbparam/>
	<Back>
		<Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
		<Data>
			<BackRqd>Y</BackRqd>
		</Data>
	</Back>
</DeleteIMPSBeneficiaryPreview>
