<%@ include file="CommonInclude.jsp" %>
<ViewIMPSBeneficiaryDetails>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Manage Beneficiary</Name>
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

			<Endflg>EndHere</Endflg>
			<Flg>N</Flg>

		</Data>
	</HeaderCustom>

<DivDataType>
		<Type>DIVStart</Type>
		<Style>akhil_fbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
				

<mba:set var="selectedBenfIndex" value="${ValueObject10}"></mba:set>
<mba:forEach items="${ValueObject3}" var="impsBeneficiary" varStatus="position">
<mba:set var="currentIndex" value="${position.index}"></mba:set>
<mba:choose>
<mba:when test="${selectedBenfIndex eq currentIndex}">
				
				<Combo1>
					<Type>Combo</Type>
					<Style>combo1Style_Act</Style>
					<ComboList>
						<List>
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content>Nick Name</Content>
									<Style>FBret_disp11</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<Arrow>
									<Type>Display</Type>
									<Content><mba:out value="${impsBeneficiary.benNickName}" /></Content>
									<Style>FBret_disp22</Style>
								</Arrow>
							</xxxx>
						</List>
					</ComboList>
				</Combo1>
<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

<mba:choose>
	<mba:when test="${not empty(impsBeneficiary.bnfMmid)}">
				<MMID_MOBILENO_DISP>
								<Display>
									<Type>Display</Type>
									<Content>MMID &amp; Mobile No. of Beneficiary</Content>
									<Style>FBret_disp11</Style>
								</Display>
				</MMID_MOBILENO_DISP>
				
				<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
				
	<Combo3>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>MMID</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${impsBeneficiary.bnfMmid}" /></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
			
		</ComboList>
	</Combo3>
<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	<Combo3>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Mobile No.</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${impsBeneficiary.bnfMobileNo}" /></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
			
		</ComboList>
	</Combo3>
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
			</mba:when>
</mba:choose>
			<mba:choose>
<mba:when test="${not empty(impsBeneficiary.bnfAcid)}">	
				<ACCNO_IFSC_DISP>
								<Display>
									<Type>Display</Type>
									<Content>Account No. &amp; IFSC of Beneficiary</Content>
									<Style>FBret_disp11</Style>
								</Display>
				</ACCNO_IFSC_DISP>
				
				<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
				
				
	<Combo3>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Account No.</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${impsBeneficiary.bnfAcid}" entity="ACCOUNTID"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
			
		</ComboList>
	</Combo3>
	
<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	<Combo3>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>IFSC</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out value="${impsBeneficiary.ifscCode}"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
			
		</ComboList>
	</Combo3>
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	</mba:when>
</mba:choose>
<NICK_NAME>
		<Type>HiddenDisplay</Type>
		<Content><mba:out value="${impsBeneficiary.benNickName}"/></Content>
	</NICK_NAME>
		<BENF_ID>
		<Type>HiddenDisplay</Type>
		<Content>${impsBeneficiary.bnfid}</Content>
	</BENF_ID>
	<DB_TS>
		<Type>HiddenDisplay</Type>
		<Content>${impsBeneficiary.dbTs}</Content>
	</DB_TS>
	</mba:when>
	</mba:choose>
	</mba:forEach>
	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>	
				

					<ButtonCombo>
									<Type>Combo</Type>
									<Style>FBRetailComboStyle</Style>
									<ComboList>
										
										<List>
											<BtnEditIMPSBenf>
												<Type>Button</Type>
												<DisplayType>Submit</DisplayType>
												<Value>Edit</Value>
												<Style>FB_myFBSubmit</Style>												
											</BtnEditIMPSBenf>
										</List>
										
										
										<List>
											<BtnDeleteIMPSBenf>
												<Type>Button</Type>
												<DisplayType>Submit</DisplayType>
												<Value>Delete</Value>
												<Style>FB_myFBSubmit</Style>												
											</BtnDeleteIMPSBenf>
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
</ViewIMPSBeneficiaryDetails>