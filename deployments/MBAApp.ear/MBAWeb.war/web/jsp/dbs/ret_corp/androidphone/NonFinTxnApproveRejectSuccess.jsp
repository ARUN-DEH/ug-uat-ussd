<%@ include file="CommonInclude.jsp" %>
<NonFinTxnApproveRejectSuccess>
<HeaderCustom>

		<Type>Custom</Type>

		<DataTypeName>PageHead</DataTypeName>

		<Data>

			<Style1>FBHeadingLeft</Style1>

			<Name>Approvals</Name>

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



			<mba:Help/>
			<Endflg>EndHere</Endflg>

			<Flg>N</Flg>


		</Data>

	</HeaderCustom>


	<DivDataType>
		<Type>DIVStart</Type>
		<Style>FBConfirmationDiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<Combo1>
		<Type>Combo</Type>
		<Style>FBConfirmationCombo</Style>
		<ComboList>
			<List>
				<Display>
					<Type>Display</Type>
					<Content></Content>
					<Style>FBConfirmationMsgDisp</Style>
				</Display>
			</List>
			<List>
				<Display1>
					<Type>Display</Type>
					<Content><mba:out name="SUCCESS_MESSAGE" object="cache"/></Content>
					<Style>FBConfirmationMsgDisp_white</Style>
				</Display1>
			</List>
		</ComboList>
	</Combo1>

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
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	<lb>
		<Type>LineBreak</Type>
	</lb>
	
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<OkButton>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Ok</Value>
					<Style>FBsingleButton</Style>					
				</OkButton>		
		</ComboList>
	</ButtonCombo>	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>
<Back>
               <Type>Custom</Type>
				<DataTypeName>CustomBack</DataTypeName>
              <Data>
                        <BackRqd>N</BackRqd>
                        <ToastMessage>Back disabled</ToastMessage>
              </Data>        
    </Back>
</NonFinTxnApproveRejectSuccess>
