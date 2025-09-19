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
	
	<DivDataType1>
					<Type>DIVStart</Type>
					<Style>fbCheques</Style>
					<Value>DivDataType1</Value>
				</DivDataType1>

				<Rec1>
					<Column1>
						<Combo>
							<Type>Combo</Type>
							<Style>Jan_TableHead</Style>
							<Comlolist>
								<List>
									<ChkBoxCol>
										<Type>Display</Type>
										<Content>Biller ID</Content>
										<Style>HeadColumn11_new</Style>
									</ChkBoxCol>
								</List>
								<List>
									<SimpleDispCol>
										<Type>Display</Type>
										<Content>Biller Name</Content>
										<Style>JheadColumn12</Style>
									</SimpleDispCol>
								</List>
								<List>
									<SimpleDispCol1>
										<Type>Display</Type>
										<Content>Biller Nickname</Content>
										<Style>fbCR_DR_Left</Style>
									</SimpleDispCol1>
								</List>
								<abc>
									<Type>Display</Type>
									<Content></Content>
									<Style>JColumn77</Style>

								</abc>
							
							</Comlolist>
						</Combo>
					</Column1>
				</Rec1>
				
				
				<mba:forEach items="${REGBILLTXNS}" var="txn" varStatus="position">
				<mba:if test="${txn.approvalStatus eq 'PMA'}">
				<Rec1>
					<Column1>
						<Combo>
							<Type>Combo</Type>
							<Style>FBMail_RowStyle</Style>
							<Comlolist>
								<List>
									<ChkBoxCol>
										<Type>HyperlinkDisplay</Type>
										<Content><mba:out value="${txn.subscriptionId}"/></Content>
										<Style>Column11</Style>
										<URL>RegisteredBillerDetails&amp;txnIndex=<mba:out value="${position.index}"/></URL>
									</ChkBoxCol>
								</List>
								<List>
									<SimpleDispCol>
										<Type>HyperlinkDisplay</Type>
										<Content><mba:out value="${txn.billerName}"/></Content>
										<Style>Column11</Style>
										<URL>RegisteredBillerDetails&amp;txnIndex=<mba:out value="${position.index}"/></URL>
									</SimpleDispCol>
								</List>
								<List>
									<SimpleDispCol1>
										<Type>HyperlinkDisplay</Type>
										<Content><mba:out value="${txn.billerNickname}"/></Content>
										<Style>Column11</Style>
										<URL>RegisteredBillerDetails&amp;txnIndex=<mba:out value="${position.index}"/></URL>
									</SimpleDispCol1>
								</List>
								<List>
									<abc>
										<Type>HyperlinkDisplay</Type>
										<Content>></Content>
										<Style>JColumn77</Style>
										<URL>RegisteredBillerDetails&amp;txnIndex=<mba:out value="${position.index}"/></URL>
									</abc>
								</List>
							</Comlolist>
						</Combo>
					</Column1>
				</Rec1>
				</mba:if>
				</mba:forEach>

				<DivDataType>
					<Type>DIVEnd</Type>
					<Value>DivDataType</Value>
				</DivDataType>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	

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
</ApprovalMenu>