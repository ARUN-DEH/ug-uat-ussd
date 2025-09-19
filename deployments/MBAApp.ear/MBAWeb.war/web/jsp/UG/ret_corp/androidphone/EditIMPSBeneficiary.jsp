<%@ include file="CommonInclude.jsp" %>
<EditIMPSBeneficiary>

<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Modify Beneficiaries</Name>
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

<DivDataType>
					<Type>DIVStart</Type>
					<Style>fbSearchTransactiondiv2</Style>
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
									<Style>Display_Act</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<NICK_NAME>
									<Type>Text</Type>
									<Placeholder></Placeholder>
									<Style>Actext2</Style>
									<Size>25</Size>
									<Rqd>True</Rqd>
									<Value><mba:out value="${impsBeneficiary.benNickName}"/></Value>
								</NICK_NAME>
							</xxxx>
						</List>
					</ComboList>
				</Combo1>
<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
				

				<MMID_MOBILENO>
								<Display>
									<Type>Display</Type>
									<Content>MMID &amp; Mobile No. of Beneficiary</Content>
									<Style>FBret_disp11</Style>
								</Display>
				</MMID_MOBILENO>
				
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
					<Style>Display_Act</Style>
				</Text>
			</List>
			<List>
				<MMID>
					<Type>Number</Type>
					<Placeholder></Placeholder>
					<Style>Actext2</Style>
					<Size>7</Size>
					<Value><mba:out value="${impsBeneficiary.bnfMmid}"/></Value>
				</MMID>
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
					<Style>Display_Act</Style>
				</Text>
			</List>
			<List>
				<MOBILE_NO>
					<Type>Number</Type>
					<Placeholder></Placeholder>
					<Style>Actext2</Style>
					<Size>10</Size>
					<Value><mba:out value="${impsBeneficiary.bnfMobileNo}"/></Value>
				</MOBILE_NO>
			</List>
			
		</ComboList>
	</Combo3>
	
	
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>>
				
				
				<ACCNO_IFSC>
								<Display>
									<Type>Display</Type>
									<Content>Account No. &amp; IFSC of Beneficiary</Content>
									<Style>FBret_disp11</Style>
								</Display>
				</ACCNO_IFSC>
				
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
					<Style>Display_Act</Style>
				</Text>
			</List>
			<List>
				<CREDIT_ACCOUNT>
					<Type>Text</Type>
					<Placeholder></Placeholder>
					<Style>Actext2</Style>
					<Size>15</Size>
					<Value><mba:out value="${impsBeneficiary.bnfAcid}"/></Value>
				</CREDIT_ACCOUNT>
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
					<Style>Display_Act</Style>
				</Text>
			</List>
			<List>
				<IFSC_CODE>
					<Type>Text</Type>
					<Placeholder></Placeholder>
					<Style>Actext2</Style>
					<Value><mba:out value="${impsBeneficiary.ifscCode}"/></Value>
				</IFSC_CODE>
			</List>
			
		</ComboList>
	</Combo3>
	  <Line>
		<Type>LineBreak</Type>
	</Line>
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
	
	
	
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>	

<ButtonCombo>
									<Type>Combo</Type>
									<Style>FBRetailComboStyle</Style>
									<ComboList>
										
										<List>
											<ButtonConfirm>
								<Type>Button</Type>
								<DisplayType>Button</DisplayType>
								<Value>Cancel</Value>
								<Style>FBcancel_button</Style>
								<OnClick>Android_TransactionMenu</OnClick>
							</ButtonConfirm>
										</List>
										
										
										<List>
											<BtnEditIMPSBenfContinue>
				<Type>Button</Type>
				<DisplayType>Submit</DisplayType>
				<Value>Continue</Value>
				<Style>FB_myFBSubmit</Style>												
</BtnEditIMPSBenfContinue>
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



</EditIMPSBeneficiary>