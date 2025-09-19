<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<TxnApprove>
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


				<DivDataType>
					<Type>DIVStart</Type>
					<Style>fbSearchTransactiondiv2</Style>
					<Value>DivDataType</Value>
				</DivDataType>

<mba:set var="selectedRule" value="${TXNRULE}"></mba:set>

				<Combo5>
					<Type>Combo</Type>
					<Style>combo1Style_Act</Style>
					<ComboList>
						<List>
							<Text>
								<Type>Display</Type>
								<Content>Applicable rule</Content>
								<Style>Display_Act</Style>
							</Text>
						</List>
						<List>
							<Text1>
								<Type>Display</Type>
								<Content><mba:out value="${selectedRule.ruleAuthority}"/></Content>
								<Style>Display_App</Style>
							</Text1>
						</List>
					</ComboList>
				</Combo5>
				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>
				
				<Combo5>
					<Type>Combo</Type>
					<Style>combo1Style_Act</Style>
					<ComboList>
						<List>
							<Text>
								<Type>Display</Type>
								<Content>Initiator/Approvers</Content>
								<Style>Display_Act</Style>
							</Text>
						</List>
						<List>
							<Text2>
								<Type>Display</Type>
								<Content><mba:out value="${selectedRule.approvalHistory}"/></Content>
								<Style>Display_App</Style>
							</Text2>
						</List>
					</ComboList>
				</Combo5>
				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>
				
				
				<mba:forEach items="${ROLE_DETAILS}" var="roleDetails" varStatus="rowCounter">
				<ROLE${rowCounter.index}>
					<Type>Custom</Type>
					<DataTypeName>SimpleAccordian</DataTypeName>
					<Data>
						<Style1>FBHeadingLeft</Style1>
						<Style2>Dashboard</Style2>
						<Name>General</Name>

						<Headerinfo>Headerinfo</Headerinfo>
						<Content1>fbDateText_Layout</Content1>
						<Content2>FBheadlogout</Content2>
						<Content3>FBmainheader</Content3>
						<Content4>fbfinacleogo</Content4>

						<Icon1>alertson_normal.png</Icon1>
						<Link1>NA_DepChq</Link1>
						<Icon2>statistics_normal.png</Icon2>
						<Link2>NA_DepChq </Link2>
						<Icon3>sale_normal.png</Icon3>
						<Link3>NA_DepChq </Link3>
						<Icon4>favourite_normal.png</Icon4>
						<Link4>NA_DepChq</Link4>
						<Icon5>preferences_normal.png</Icon5>
						<Link5>NA_DepChq</Link5>

						<Himg1>More_icon.png</Himg1>
						<Hlink1>NA_DepChq</Hlink1>

						<mba:Help/>
						<EndFlag>EndHere</EndFlag>

						<asd></asd>
						<mba:choose>
							<mba:when test="${selectedRule.followHierarchyFlag eq 'Y'}">
								<TextView><mba:out value="${roleDetails[0].roleDesc}" /></TextView>
							</mba:when>
							 <mba:otherwise>
				 				<TextView>Select User</TextView>
				 			</mba:otherwise>
						</mba:choose>
						<Style>Display_Act</Style>
						<mba:set var="index" value="${rowCounter.index}"></mba:set>
						<mba:choose>
								<mba:when test="${fn:split(selectedRule.nextApproverType,'|')[index+1]  eq 'U'}">
						<Hint><mba:out value="${fn:split(selectedRule.nextApproverId,'|')[index+1] }"/></Hint>
						</mba:when>
						<mba:otherwise>
						<Hint>Select</Hint>
						</mba:otherwise>
						</mba:choose>
						
						<Style>Actext3</Style>

						<Title>Approver List</Title>
						<Style>titleLeftDisplay_Expand12</Style>
						<DataPerRow>1</DataPerRow>
						
						<AccountNo>Select</AccountNo>
						<Style>titleLeftDisplay_Expands</Style>
						<Value>-1</Value>
						
						
						<mba:forEach items="${roleDetails}" var="role" varStatus="position">
							<mba:choose>
								<mba:when test="${selectedRule.followHierarchyFlag eq 'Y'}">
									<AccountNo><mba:out value="${role.userId}"/></AccountNo>
								</mba:when>
								 <mba:otherwise>
				 					<AccountNo><mba:out value="${role.userId}"/>|<mba:out value="${role.roleDesc}"/></AccountNo>
				 				</mba:otherwise>
							</mba:choose>

				   			<Style>titleLeftDisplay_Expands</Style>
				   			<Value><mba:out value="${role.userId}"/></Value>
						</mba:forEach>
					</Data>
					</ROLE${rowCounter.index}>

				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>
				
				 </mba:forEach>

				
				<Combo1>
					<Type>Combo</Type>
					<Style>combo1Style_Act</Style>
					<ComboList>
						<List>
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content>Remarks</Content>
									<Style>Display_Act</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<RemarksText>
									<Type>Text</Type>
									<Value></Value>
									<Style>Actext3_Last</Style>

								</RemarksText>
							</xxxx>
						</List>
					</ComboList>
				</Combo1>
				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>
				
				<mba:authorization />
			
				<LineBreak1>
					<Type>LineBreak</Type>
				</LineBreak1>

				<ButtonCombo>
					<Type>Combo</Type>
					<Style>FBRetailComboStyle</Style>
					<ComboList>
						<List>
							<ButtonCancel>
								<Type>Button</Type>
								<DisplayType>Button</DisplayType>
								<Value>Cancel</Value>
								<Style>FBcancel_button</Style>
								<OnClick>Android_DashboardPage</OnClick>
							</ButtonCancel>
						</List>
						<List>
							<ButtonConfirm>
								<Type>Button</Type>
								<DisplayType>Submit</DisplayType>
								<Value>Confirm</Value>
								<Style>FB_myFBSubmit</Style>
							</ButtonConfirm>
						</List>
					</ComboList>
				</ButtonCombo>
				<DivDataType>
					<Type>DIVEnd</Type>
					<Value>DivDataType</Value>
				</DivDataType>
				
				<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>

<MB_TXN_TYPE>
		<Type>HiddenDisplay</Type>
		<Content>
			<mba:out name="MB_TXN_TYPE" object="cache" />
		</Content>
	</MB_TXN_TYPE>
			
	<Back>
		<Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
		<Data>
			<BackRqd>Y</BackRqd>
		</Data>
	</Back>
</TxnApprove>