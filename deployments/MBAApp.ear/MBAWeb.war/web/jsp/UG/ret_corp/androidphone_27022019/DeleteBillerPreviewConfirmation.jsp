<%@ include file="CommonInclude.jsp" %>
<DeleteBillerPreviewConfirmation>
<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Delete Biller</Name>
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

	<DivDataType>
		<Type>DIVStart</Type>
		<Style>akhil_fbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo1>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			
					<Display>
						<Type>Display</Type>
						<Content>Remarks</Content>
						<Style>FBret_disp11</Style>
					</Display>
			
					<Remarks>
						<Type>Text</Type>
						<Value></Value>
						<Size>25</Size>
						<Rqd>True</Rqd>
						<Style>Akh_FBText5</Style>
					</Remarks>
				
		</ComboList>
	</Combo1>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

	
	<mba:authorization />
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<!--<Remarks>
		<Display>
				<Type>Display</Type>
						<Style>FBret_disp11_new</Style>
					</Display>
				
					<Display>
						<Type>Text</Type>
						<Value></Value>
						<Style>Actext14</Style>
					</Display>
	</Remarks>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	

	<Line>
		<Type>LineBreak</Type>
	</Line>
		<Line>
		<Type>LineBreak</Type>
	</Line>
	
	<mba:authorization/>
	
	<Line>
		<Type>LineBreak</Type>
	</Line>
		<Line>
		<Type>LineBreak</Type>
	</Line>-->
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBretbuttonCombostyle</Style>
		<ComboList>
			<List>
				<ButtonCancel>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>FBcancel_button</Style>
					<OnClick>Android_PaymentMenu</OnClick>
				</ButtonCancel>
				
				<SubmitBillerDeleteRq>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit</Value>
					<Style>FB_myFBSubmit</Style>
				</SubmitBillerDeleteRq>
			</List>
	</ComboList>
	</ButtonCombo>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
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
</DeleteBillerPreviewConfirmation>