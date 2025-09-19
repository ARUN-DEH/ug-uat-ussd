<%@ include file="CommonInclude.jsp" %>
<DDBranchLookupresult>
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Branch Look Up</Name>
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
							<Content>Branch Code</Content>
							<Style>HeadColumn11</Style>
						</ChkBoxCol>
					</List>
					<List>
						<SimpleDispCol>
							<Type>Display</Type>
							<Content>Branch Name</Content>
							<Style>JheadColumn12</Style>
						</SimpleDispCol>
					</List>
					<List>
						<SimpleDispCol1>
							<Type>Display</Type>
							<Content>City</Content>
							<Style>fbCR_DR</Style>
						</SimpleDispCol1>
					</List>

				</Comlolist>
			</Combo>
		</Column1>
	</Rec1>

	<mba:forEach items="${ValueObject7}" var="records">

	<Rec1>
		<Column1>
			<Combo>
				<Type>Combo</Type>
				<Style>FBMail_RowStyle</Style>
				<Comlolist>
					<List>
						<ChkBoxCol>
							<Type>HyperlinkDisplay</Type>
							<Content><mba:out value="${records.branchId}"/></Content>
							<Style>DColumn11</Style>
							<mba:url>DemandDraft&amp;BRANCH_NAME=${records.branchName}&amp;BRANCH_ID=${records.branchId}&amp;Lookuppage=Update</mba:url>
						</ChkBoxCol>
					</List>
					<List>
						<SimpleDispCol>
							<Type>HyperlinkDisplay</Type>
							<Content><mba:out value="${records.branchName}"/></Content>
							<Style>DColumn11</Style>
							<mba:url>DemandDraft&amp;BRANCH_NAME=${records.branchName}&amp;BRANCH_ID=${records.branchId}&amp;Lookuppage=Update</mba:url>
						</SimpleDispCol>
					</List>
					<List>
						<SimpleDispCol1>
							<Type>HyperlinkDisplay</Type>
							<Content><mba:out value="${records.city}"/></Content>
							<Style>GrayColumn151</Style>
							<mba:url>DemandDraft&amp;BRANCH_NAME=${records.branchName}&amp;BRANCH_ID=${records.branchId}&amp;Lookuppage=Update</mba:url>
						</SimpleDispCol1>
					</List>
					<List>
						<abc>
							<Type>HyperlinkDisplay</Type>
							<Content>></Content>
							<Style>JColumn77</Style>
							<mba:url>DemandDraft&amp;BRANCH_NAME=${records.branchName}&amp;BRANCH_ID=${records.branchId}</mba:url>
						</abc>
					</List>

				</Comlolist>
			</Combo>
		</Column1>
	</Rec1>

	</mba:forEach>


	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>

	<lb>
		<Type>LineBreak</Type>
	</lb>

	<lb>
		<Type>LineBreak</Type>
	</lb>
	
	<Back>
		               <Type>Custom</Type>
						<DataTypeName>CustomBack</DataTypeName>
		              <Data>
		                        <BackRqd>Y</BackRqd>
		              </Data>        
    </Back>
<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	
<mba:mbparam/>

</DDBranchLookupresult>
