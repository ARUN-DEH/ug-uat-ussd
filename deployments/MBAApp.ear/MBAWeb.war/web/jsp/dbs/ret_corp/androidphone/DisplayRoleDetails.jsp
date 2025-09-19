<%@ include file="CommonInclude.jsp" %>
<DisplayRoleDetails>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name><mba:out value="${HEADER}"/></Name>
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
	<mba:set var="selectedRule" value="${WFRULE[WFRULEINDEX]}"></mba:set>
	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Applicable Rule:</Content>
						<Style>FBnormalDisp_left</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<Rule>
						<Type>Display</Type>
						<Content><mba:out value="${selectedRule.ruleAuthority}"/></Content>
						<Style>FBnormalDisp_right</Style>
					</Rule>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

	<xxxx>
		<Display>
			<Type>Display</Type>
			<Content>Select Approver ID:</Content>
			<Style>page1</Style>
		</Display>
	</xxxx>
	<DivDataType>
		<Type>DIVStart</Type>
		<Style>fbSearchTransactiondiv2</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	<mba:set var="followHier" value="${selectedRule.followHierarchyFlag}"></mba:set>
	
	<mba:forEach items="${ROLE_DETAILS}" var="roleDetails" varStatus="rowCounter">
	
	<ROLEDETAIL_ARRAY${rowCounter.index}>
		<Type>Custom</Type>
		<DataTypeName>SimpleAccordian</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Style2>Dashboard</Style2>
			
			
			<mba:choose>
				<mba:when test="${selectedRule.followHierarchyFlag eq 'Y'}">					
					<Name><mba:out value="${roleDetails[0].roleDesc}" /></Name>
				</mba:when>
				 <mba:otherwise>
				 	<Name>Select User</Name>
				 </mba:otherwise>
			</mba:choose>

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
			<Hint></Hint>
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
			</ROLEDETAIL_ARRAY${rowCounter.index}>

			<LineBreak>
				<Type>LineBreak</Type>
			</LineBreak>


			</mba:forEach>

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
							<OnClick>Android_TransactionMenuUrlRqs</OnClick>
						</ButtonCancel>
					</List>
					<List>
						<ButtonConfirm>
								<Type>Button</Type>
								<DisplayType>Submit</DisplayType>
								<Value>Continue</Value>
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
			<Back>
				<Type>Custom</Type>
				<DataTypeName>CustomBack</DataTypeName>
				<Data>
					<BackRqd>Y</BackRqd>
				</Data>
			</Back>

</DisplayRoleDetails>