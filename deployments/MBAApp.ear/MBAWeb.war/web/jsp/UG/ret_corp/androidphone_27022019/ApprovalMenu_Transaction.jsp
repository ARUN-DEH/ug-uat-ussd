<%@ include file="CommonInclude.jsp" %>
<ApprovalMenu>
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
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>


	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>			
			<List>
				<Button1>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Transaction(<mba:out name="approvalsCountT" object="cache" scope="session"/>)</Value>
					<Style>AppButton_Selected</Style>
					<OnClick>TxnApprovalMenu</OnClick>
				</Button1>
			</List>
			<List>
				<Button2>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Registered Biller(<mba:out name="approvalsCountR" object="cache" scope="session"/>)</Value>
					<Style>AppButton_2</Style>
					<OnClick>BillerApproval</OnClick>
				</Button2>
			</List>
			<List>
				<Button3>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Beneficiary(<mba:out name="approvalsCountC" object="cache" scope="session"/>)</Value>
					<Style>AppButton_3</Style>
					<OnClick>CptyApproval</OnClick>
				</Button3>
			</List>
		</ComboList>
	</ButtonCombo>
	

				<LineBreak1>
					<Type>LineBreak</Type>
				</LineBreak1>
				
				

				<Arrow1>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Funds Transfer(<mba:out name="approvalsCountXFR" object="cache" scope="session"/>)</Value>
					<Style>footertext2</Style>
					<OnClick>FTApproval</OnClick>
				</Arrow1>

				<Arrow2>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Payment(<mba:out name="approvalsCountPMT" object="cache" scope="session"/>)</Value>
					<Style>footertext2</Style>
					<OnClick>PmtApproval</OnClick>
				</Arrow2>
				
				<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>
				
	<Back>
		<Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
		<Data>
			<BackRqd>Y</BackRqd>
		</Data>
	</Back>
</ApprovalMenu>