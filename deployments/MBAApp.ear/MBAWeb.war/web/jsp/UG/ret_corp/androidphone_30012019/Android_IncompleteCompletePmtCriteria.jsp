<%@ include file="CommonInclude.jsp" %>
<%-- CR 33 payaway integration changes for view incomplete requests start  --%> <!-- 1024 recon -->
<c:set var="hostcall" value="${requestScope['UI_CACHE_MANAGER'].cache['HOSTCALL']}"/>
<%-- CR 33 payaway integration changes for view incomplete requests end  --%>
<Android_IncompleteCompletePmtCriteria>
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Header>View Payment Details</Header>
			<HeadIndicator>NotHead</HeadIndicator>
			<Dummy1>NA</Dummy1>
			<Dummy2>NA</Dummy2>
			<Dummy3>NA</Dummy3>
			<Dummy4>NA</Dummy4>
			<Dummy5>NA</Dummy5>

			<Icon1>alertson_normal.png</Icon1>
			<Link1>NoPageLink</Link1>

			<Icon2>statistics_normal.png</Icon2>
			<Link2>NoPageLink</Link2>

			<Icon3>sale_normal.png</Icon3>
			<Link3>NoPageLink</Link3>

			<Icon4>favourite_normal.png</Icon4>
			<Link4>NoPageLink</Link4>

			<Icon5>preferences_normal.png</Icon5>
			<Link5>NoPageLink</Link5>
			<Himg1>More_icon.png</Himg1>
			<Hlink1>NoPageLink</Hlink1>
<mba:favorite/>
			
			<mba:Help/>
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
				<Title>Incomplete</Title>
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
							<xxxx>
								<INITOR_ID>
									<Type>Custom</Type>
									<DataTypeName>
										SimpleAccordian
									</DataTypeName>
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
										<Link2>NA_DepChq</Link2>
										<Icon3>sale_normal.png</Icon3>
										<Link3>NA_DepChq</Link3>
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

										<Title>Select Account</Title>
										<Style>titleLeftDisplay_Expand12</Style>
										<DataPerRow>1</DataPerRow>

										<mba:forEach items="${ValueObject1}" var="accounts" >
										<AccountNo><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></AccountNo>
										<Style>titleLeftDisplay_Expands</Style>
										<Value><mba:out value="${accounts.accountNumber}"/>|<mba:out value="${accounts.accountType}"/>|<mba:out value="${accounts.bankCode}"/>|<mba:out value="${accounts.branchCode}"/>|<mba:out value="${accounts.currencyCode}"/>|<mba:out value="${accounts.accountNickName}"/></Value>
			             				</mba:forEach>
										
									</Data>
								</INITOR_ID>

							</xxxx>

						</List>



					</ComboList>
				</Combo1>
				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>

				<DEST_ID>
					<Type>Custom</Type>
					<DataTypeName>SimpleAccordian</DataTypeName>
					<Data>
						<Style1>FBHeadingLeft</Style1>
						<Style2>Dashboard</Style2>
						<Name>Biller Details</Name>

						<Headerinfo>Headerinfo</Headerinfo>
						<Content1>fbDateText_Layout</Content1>
						<Content2>FBheadlogout</Content2>
						<Content3>FBmainheader</Content3>
						<Content4>fbfinacleogo</Content4>

						<Icon1>alertson_normal.png</Icon1>
						<Link1>NA_DepChq</Link1>
						<Icon2>statistics_normal.png</Icon2>
						<Link2>NA_DepChq</Link2>
						<Icon3>sale_normal.png</Icon3>
						<Link3>NA_DepChq</Link3>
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
						<Header>To </Header>
						<Style>Display_Act</Style>
						<Hint></Hint>
						<Style>Actext3</Style>

						<Header>Select Biller</Header>
						<Style>titleLeftDisplay_Expand12</Style>
						<DataPerRow>1</DataPerRow>

						<mba:forEach items="${ValueObject2}" var="biller" >
						<AccountNo><mba:out value="${biller.billerNickName}"/></AccountNo>
						<Style>titleLeftDisplay_Expands</Style>
						<!--regBillerId paramter added for cr33  --><!-- 1024 recon -->
						<%-- CR 33 payaway integration changes for view incomplete requests start  --%>
						<%-- <Value><mba:out value="${biller.billerNickName}"/>|<mba:out value="${biller.subscriptionId}"/></Value> --%>
						<mba:choose>

						<mba:when test="${hostcall eq 'Y'}">
					
							<Value><mba:out value="${biller.billerNickName}"/>|<mba:out value="${biller.hostSubscriptionId}"/></Value>
					
						</mba:when>
					
						<mba:otherwise>
					
							<Value><mba:out value="${biller.billerNickName}"/>|<mba:out value="${biller.subscriptionId}"/></Value>
					
						</mba:otherwise>
					
						</mba:choose>
						<%-- CR 33 payaway integration changes for view incomplete requests end  --%>
						
						
						</mba:forEach>
						
					</Data>
				</DEST_ID>
				
				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>

				<DivDataType>
					<Type>DIVEnd</Type>
					<Value>DivDataType</Value>
				</DivDataType>

				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>

				<ButtonCombo>
					<Type>Combo</Type>
					<Style>FBRetailComboStyle</Style>
					<ComboList>


						<List>
							<CancelRq>
								<Type>Button</Type>
								<DisplayType>Button</DisplayType>
								<Value>Cancel</Value>
								<Style>FBcancel_button_grey</Style>
								<OnClick>Android_PaymentMenu</OnClick>
							</CancelRq>
						</List>
						<List>
							<IncompletePmtReq>
								<Type>Button</Type>
								<DisplayType>Submit</DisplayType>
								<Value>Go</Value>
								<Style>FBGobuttonAcc_blue</Style>								
							</IncompletePmtReq>
						</List>

					</ComboList>
				</ButtonCombo>


				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>
			</Segment> 

			    <Segment>
				<Title>Complete</Title>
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
							<xxxx>
								<INITOR_ID>
									<Type>Custom</Type>
									<DataTypeName>
										SimpleAccordian
									</DataTypeName>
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
										<Link2>NA_DepChq</Link2>
										<Icon3>sale_normal.png</Icon3>
										<Link3>NA_DepChq</Link3>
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

										<mba:forEach items="${ValueObject1}" var="accounts" >
										<AccountNo><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></AccountNo>
										<Style>titleLeftDisplay_Expands</Style>
										<Value><mba:out value="${accounts.accountNumber}"/>|<mba:out value="${accounts.accountType}"/>|<mba:out value="${accounts.bankCode}"/>|<mba:out value="${accounts.branchCode}"/>|<mba:out value="${accounts.currencyCode}"/>|<mba:out value="${accounts.accountNickName}"/></Value>
			             				</mba:forEach>

									</Data>
								</INITOR_ID>
							</xxxx>
						</List>

					</ComboList>
				</Combo1>
				
				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>

				<DEST_ID>
					<Type>Custom</Type>
					<DataTypeName>SimpleAccordian</DataTypeName>
					<Data>
						<Style1>FBHeadingLeft</Style1>
						<Style2>Dashboard</Style2>
						<Header>Biller Details</Header>

						<Headerinfo>Headerinfo</Headerinfo>
						<Content1>fbDateText_Layout</Content1>
						<Content2>FBheadlogout</Content2>
						<Content3>FBmainheader</Content3>
						<Content4>fbfinacleogo</Content4>

						<Icon1>alertson_normal.png</Icon1>
						<Link1>NA_DepChq</Link1>
						<Icon2>statistics_normal.png</Icon2>
						<Link2>NA_DepChq</Link2>
						<Icon3>sale_normal.png</Icon3>
						<Link3>NA_DepChq</Link3>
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
						<Header>To </Header>
						<Style>Display_Act</Style>
						<Hint></Hint>
						<Style>Actext3</Style>

						<Header>Select Biller</Header>
						<Style>titleLeftDisplay_Expand12</Style>
						<DataPerRow>1</DataPerRow>

						<mba:forEach items="${ValueObject2}" var="biller" >
						<AccountNo><mba:out value="${biller.billerNickName}"/></AccountNo>
						<Style>titleLeftDisplay_Expands</Style>
						<Value><mba:out value="${biller.billerNickName}"/>|<mba:out value="${biller.subscriptionId}"/></Value>
						</mba:forEach>

					</Data>
				</DEST_ID>
				
				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>


				<DivDataType>
					<Type>DIVEnd</Type>
					<Value>DivDataType</Value>
				</DivDataType>

				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>

				<ButtonCombo>
					<Type>Combo</Type>
					<Style>FBRetailComboStyle</Style>
					<ComboList>


						<List>
							<CancelRq>
								<Type>Button</Type>
								<DisplayType>Button</DisplayType>
								<Value>Cancel</Value>
								<Style>FBcancel_button_grey</Style>
								<OnClick>Android_PaymentMenu</OnClick>
							</CancelRq>
						</List>
						<List>
							<CompletePmtReq>
								<Type>Button</Type>
								<DisplayType>Submit</DisplayType>
								<Value>Go</Value>
								<Style>FBGobuttonAcc_blue</Style>								
							</CompletePmtReq>
						</List>

					</ComboList>
				</ButtonCombo>


				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>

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


</Android_IncompleteCompletePmtCriteria>