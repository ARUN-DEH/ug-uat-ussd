<%@ include file="CommonInclude.jsp" %>
<Android_ViewMMID_Menu>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Header>Register/View MMID</Header>
			<HeadIndicator>Transfers</HeadIndicator>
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
<mba:favorite/>

			<mba:Help/>

			<!--<Himg3>faq_btn.png</Himg3>
			<Hlink3>NoPageLink</Hlink3>-->

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>

	<SegmentTag>
		<Type>SegmentControl</Type>
		<Style>FBretsegment</Style>
		<PageLevel>0</PageLevel>
		<Segments>
			<Segment>
				<Title>Register</Title>
				<Selected>1</Selected>


				<DivDataType>
					<Type>DIVStart</Type>
					<Style>fbSearchTransactiondiv2</Style>
					<Value>DivDataType</Value>
				</DivDataType>
				<Combo1>
					<Type>Combo</Type>
					<Style>combo1Style_Act</Style>
					<ComboList>

						<List>
				
							<account1>
								<Type>Custom</Type>
								<DataTypeName>SimpleAccordian</DataTypeName>
								<Data>
									<Style1>FBHeadingLeft</Style1>
									<Style2>Dashboard</Style2>
									<Header>Account Details</Header>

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
									
									<Himg3>faq_btn.png</Himg3>
									<Hlink3>NA_DepChq</Hlink3>
									<EndFlag>EndHere</EndFlag>

									<asd></asd>
									<Header>From </Header>
									<Style>Display_Act</Style>
									<Hint></Hint>
									<Style>Actext3</Style>

									<Header>Select Account</Header>
									<Style>titleLeftDisplay_Expand12</Style>
									<DataPerRow>1</DataPerRow>
									<mba:forEach items="${ValueObject1}" var="accountsFilteredIMPS" >
									<account><mba:out value="${accountsFilteredIMPS.accountNumber}" entity="ACCOUNTID"/></account>
									<Style>titleLeftDisplay_Expands</Style>
									<account><mba:out value="${accountsFilteredIMPS.accountNumber}"/>|<mba:out value="${accountsFilteredIMPS.accountType}"/>|<mba:out value="${accountsFilteredIMPS.bankCode}"/>|<mba:out value="${accountsFilteredIMPS.branchCode}"/>|<mba:out value="${accountsFilteredIMPS.currencyCode}"/></account>
									</mba:forEach>
								</Data>
							</account1>
							</List>
							</ComboList>
				</Combo1>
				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>

				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>

				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>

				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>

				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>

				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>

				<DivDataType>
					<Type>DIVEnd</Type>
					<Value>DivDataType</Value>
				</DivDataType>
				<ButtonCombo>
					<Type>Combo</Type>
					<Style>FBRetailComboStyle</Style>
					<ComboList>
						
							<CancelRq>
								<Type>Button</Type>
								<DisplayType>Button</DisplayType>
								<Value>Cancel</Value>
								<Style>FBcancel_button</Style>
								<ValidationEnabled>False</ValidationEnabled>
								<OnClick>Android_TransactionMenu</OnClick>
							</CancelRq>
						
							<ContinueButton>
								<Type>Button</Type>
								<DisplayType>Submit</DisplayType>
								<Value>Continue</Value>
								<Style>FB_myFBSubmit</Style>
							</ContinueButton>
					</ComboList>
				</ButtonCombo>
<DivDataType>
					<Type>DIVEnd</Type>
					<Value>DivDataType</Value>
				</DivDataType>

			</Segment>


			<Segment>
				<Title>View</Title>
				<Selected>2</Selected>


				<DivDataType>
					<Type>DIVStart</Type>
					<Style>fbSearchTransactiondiv2</Style>
					<Value>DivDataType</Value>
				</DivDataType>
				<Combo1>
					<Type>Combo</Type>
					<Style>combo1Style_Act</Style>
					<ComboList>

						<List>
					<account2>
								<Type>Custom</Type>
								<DataTypeName>SimpleAccordian</DataTypeName>
								<Data>
									<Style1>FBHeadingLeft</Style1>
									<Style2>Dashboard</Style2>
									<Name>Account Details</Name>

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
									
									<Himg3>faq_btn.png</Himg3>
									<Hlink3>NA_DepChq</Hlink3>
									<EndFlag>EndHere</EndFlag>

									<asd></asd>
									<Header>From </Header>
									<Style>Display_Act</Style>
									<Hint></Hint>
									<Style>Actext3</Style>

									<Header>IMPS Registered Accounts</Header>
									<Style>titleLeftDisplay_Expand12</Style>
									<DataPerRow>1</DataPerRow>
									<mba:forEach items="${ValueObject2}" var="registeredIMPSAccounts" >
									<account><mba:out value="${registeredIMPSAccounts.acctId}" entity="ACCOUNTID"/></account>
									<Style>titleLeftDisplay_Expands</Style>
									<account><mba:out value="${registeredIMPSAccounts.acctId}"/>|<mba:out value="${registeredIMPSAccounts.acctId}"/>|<mba:out value="${registeredIMPSAccounts.bankId}"/>|<mba:out value="${registeredIMPSAccounts.branchId}"/></account>
									</mba:forEach>
								</Data>
							</account2>
					</List>
							</ComboList>
				</Combo1>
				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>

				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>

				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>

				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>

				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>

				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>

				<DivDataType>
					<Type>DIVEnd</Type>
					<Value>DivDataType</Value>
				</DivDataType>
				<ButtonCombo>
					<Type>Combo</Type>
					<Style>FBRetailComboStyle</Style>
					<ComboList>
						
							<DeregisterButton>
								<Type>Button</Type>
								<DisplayType>Submit</DisplayType>
								<Value>Deregister</Value>
								<Style>FB_myFBSubmit</Style>
							</DeregisterButton>
						
							<SubmitRq>
								<Type>Button</Type>
								<DisplayType>Submit</DisplayType>
								<Value>Continue</Value>
								<Style>FB_myFBSubmit</Style>
							</SubmitRq>
					</ComboList>
				</ButtonCombo>
				<DivDataType>
					<Type>DIVEnd</Type>
					<Value>DivDataType</Value>
				</DivDataType>



			</Segment>

		</Segments>
	</SegmentTag>	

<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

<mba:mbparam/>
	<Back>
		<Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
		<Data>
			<BackRqd>Y</BackRqd>
		</Data>
	</Back>
</Android_ViewMMID_Menu>