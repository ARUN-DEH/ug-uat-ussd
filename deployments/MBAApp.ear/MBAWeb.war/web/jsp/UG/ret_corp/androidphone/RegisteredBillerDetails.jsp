<%@ include file="CommonInclude.jsp" %>
<RegisteredBillerDetails>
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
					<Style>AppButton_2</Style>
					<OnClick>TxnApprovalMenu</OnClick>
				</Button1>
			</List>
			<List>
				<Button2>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Registered Biller(<mba:out name="approvalsCountR" object="cache" scope="session"/>)</Value>
					<Style>AppButton_Selected</Style>
					<OnClick>BillerApproval</OnClick>
				</Button2>
			</List>
			<List>
				<Button3>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Counterparty(<mba:out name="approvalsCountC" object="cache" scope="session"/>)</Value>
					<Style>AppButton_3</Style>
					<OnClick>CptyApproval</OnClick>
				</Button3>
			</List>
		</ComboList>
	</ButtonCombo>
	
	<LineBreak1>
					<Type>LineBreak</Type>
				</LineBreak1>

	<DivDataType>
		<Type>DIVStart</Type>
		<Style>akhil_fbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>

<mba:set var="selectedTxn" value="${REGBILLTXNS[txnIndex]}"></mba:set>

	<Combo3>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Biller ID</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text1>
					<Type>Display</Type>
					<Content><mba:out value="${selectedTxn.subscriptionId}"/></Content>
					<Style>FBret_disp22</Style>
				</Text1>
			</List>
		</ComboList>
	</Combo3>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

	<Combo4>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Biller Name</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text2>
					<Type>Display</Type>
					<Content><mba:out value="${selectedTxn.billerName}"/></Content>
					<Style>FBret_disp22</Style>
				</Text2>
			</List>
		</ComboList>
	</Combo4>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

	<Combo5>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Biller Nickname</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text3>
					<Type>Display</Type>
					<Content><mba:out value="${selectedTxn.billerNickname}"/></Content>
					<Style>FBret_disp22</Style>
				</Text3>
			</List>
		</ComboList>
	</Combo5>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

	<Combo6>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Request Type</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text4>
					<Type>Display</Type>
					<Content><mba:out value="${selectedTxn.requestType}"/></Content>
					<Style>FBret_disp22</Style>
				</Text4>
			</List>
		</ComboList>
	</Combo6>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

	<Combo6>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Requested By</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text5>
					<Type>Display</Type>
					<Content><mba:out value="${selectedTxn.actionBy}"/></Content>
					<Style>FBret_disp22</Style>
				</Text5>
			</List>
		</ComboList>
	</Combo6>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>


	<Combo9>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Requested Date</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Account>
					<Type>Display</Type>
					<Content><mba:out value="${selectedTxn.requestDate}"/></Content>
					<Style>FBret_disp22</Style>
				</Account>
			</List>
		</ComboList>
	</Combo9>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>



	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<ContinueRejectRq>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Reject</Value>
					<Style>FBcancel_button</Style>					
				</ContinueRejectRq>

			</List>
			<List>
				<ContinueApproveRq>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Approve</Value>
					<Style>FB_myFBSubmit</Style>					
				</ContinueApproveRq>
			</List>
		</ComboList>
	</ButtonCombo>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
	

	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
				
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>
				
	<Back>
		<Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
		<Data>
			<BackRqd>Y</BackRqd>
		</Data>
	</Back>
</RegisteredBillerDetails>