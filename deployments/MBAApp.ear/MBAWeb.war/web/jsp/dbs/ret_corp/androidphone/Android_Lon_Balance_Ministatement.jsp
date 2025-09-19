<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<Android_Lon_Balance_Ministatement>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			
			<Name>Account Details</Name>
			<HeadIndicator>NotHead</HeadIndicator>
			<Head_Image>xxx xxx 7590 INR</Head_Image>
			<Head_Content1>Steve</Head_Content1>
			<Head_Content2>27th June 2012 |15:45:54</Head_Content2>
			<Head_Content3>xxx xxx 7590 INR</Head_Content3>
			<dummy>dummy</dummy>
			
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
			<!--<Himg3>faq_btn.png</Himg3>
			<Hlink3>NoPageLink</Hlink3>-->
			
			 <Endflg>EndHere</Endflg>
             <Flg>Y</Flg>
		</Data>
	</HeaderCustom>

	<DivDataType>
		<Type>DIVStart</Type>
		<Style>Acctdetmainhead</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	
	<mba:set var="index" value="${ACCOUNT_IDX}"/>
	
	
	<Combo>
            <Type>Combo</Type>
            <Style>Acctdetback</Style>
            <Comlolist>
				<Combo1>
					<ImageLink1LeftMini>
						<mba:if test= "${ACCOUNT_IDX ne '0'}">
						    <Type>ImageLink</Type>
							<ImgSrc>Arrow_Left.png</ImgSrc>
							<URL>Android_Lon_Balance_Ministatement&amp;MAIN_ACCOUNT_TYPE=<mba:out name="MAIN_ACCOUNT_TYPE" object="cache"/>&amp;ACCOUNT_TYPE=<mba:out name="ACCOUNT_TYPE" object="cache"/>&amp;CURRENCY=<mba:out name="CURRENCY" object="cache"/>&amp;ACCOUNT_IDX=${index-1}</URL>
						</mba:if>
						<mba:if test= "${ACCOUNT_IDX eq '0'}">
						     <Type>Display</Type>
						     <Content></Content>
						</mba:if>
						<Style>ArrowStyleLeft_BalInq</Style>
					</ImageLink1LeftMini>
						
				</Combo1>
	
				<Combo1>
                        <Combo>
                              <Type>Combo</Type>
                              <Style>AcctdetbackMainVertical_BalInq</Style>
                              <Comlolist>

								<Column1>
									<Combo>
										<Type>Combo</Type>
										<Style>Acctdetback_BalInq</Style>
										<Comlolist>
											<List>
													<Type>Display</Type>
													<Content>Account No.</Content>
													<Style>AcctdetCol1</Style>
											</List>
											<List>
													<Type>Display</Type>
													<Content><mba:out name="ACCOUNT_ID" object="cache" entity="ACCOUNTID"/></Content>
													<Style>AcctdetCol2bold</Style>
											</List>
							
										</Comlolist>
									</Combo>
								</Column1>
								
								<!-- nickname -->
								<Column1>
									<Combo>
										<Type>Combo</Type>
										<Style>Acctdetback_BalInq</Style>
										<Comlolist>
											<List>
												<Type>Display</Type>
												<Content>Nick Name</Content>
												<Style>AcctdetCol1</Style>
											</List>
											<List>
												<Type>Display</Type>
												<Content>
													<mba:out name="ACCOUNT_NICKNAME" object="cache" />
												</Content>
												<Style>AcctdetCol2white</Style>
											</List>
										</Comlolist>
									</Combo>
								</Column1>
								<!-- nickname. -->
								
								<Column1>
									<Combo>
										<Type>Combo</Type>
										<Style>Acctdetback_BalInq</Style>
										<Comlolist>
											<List>
													<Type>Display</Type>
													<Content>Status</Content>
													<Style>AcctdetCol1</Style>
											</List>
											<List>
													<Type>Display</Type>
													<Content><mba:out name="ACCOUNT_STATUS" object="cache"/></Content>
													<Style>AcctdetCol2white</Style>
											</List>
										</Comlolist>
									</Combo>
								</Column1>
								
								<Column1>
									<Combo>
										<Type>Combo</Type>
										<Style>Acctdetback_BalInq</Style>
										<Comlolist>
											<List>
													<Type>Display</Type>
													<Content>Type</Content>
													<Style>AcctdetCol1</Style>
											</List>
											<List>
													<Type>Display</Type>
													<Content><mba:out name="ACCOUNT_TYPE_DESCRIPTION" object="cache"/></Content>
													<Style>AcctdetCol2white</Style>
											</List>
										</Comlolist>
									</Combo>
								</Column1>
								
								<Column1>
									<Combo>
										<Type>Combo</Type>
										<Style>Acctdetback_BalInq</Style>
										<Combolist>
											<List>
													<Type>Display</Type>
													<Content>Amount Type</Content>
													<Style>AcctdetCol1</Style>
											</List>
											<List>
													<Type>Display</Type>
													<Content><mba:out name="AMOUNT_TYPE" object="cache"/></Content>
													<Style>AcctdetCol2white</Style>
											</List>
										</Combolist>
									</Combo>
								</Column1>
								
								<Column1>
									<Combo>
										<Type>Combo</Type>
										<Style>Acctdetback_BalInq</Style>
										<Combolist>
											<List>
													<Type>Display</Type>
													<Content>Available Balance</Content>
													<Style>AcctdetCol1</Style>
											</List>
											<List>
													<Type>Display</Type>
													<Content><mba:out name="AVAILABLE_BAL" object="cache"/></Content>
													<Style>${AVAILABLE_BAL_TYPE == 'Positive' ? 'AcctdetCol2green' : 'AcctdetCol2Red'}</Style>
											</List>
										</Combolist>
									</Combo>
								</Column1>
								
								<Column1>
									<Combo>
										<Type>Combo</Type>
										<Style>Acctdetback_BalInq</Style>
										<Combolist>
											<List>
													<Type>Display</Type>
													<Content>Ledger Balance</Content>
													<Style>AcctdetCol1</Style>
											</List>
											<List>
													<Type>Display</Type>
													<Content><mba:out name="LEDGER_BAL" object="cache"/></Content>
													<Style>${LEDGER_BAL_TYPE == 'Positive' ? 'AcctdetCol2green' : 'AcctdetCol2Red'}</Style>
											</List>
										</Combolist>
									</Combo>
								</Column1>
								
								
								<Column1>
									<Combo>
										<Type>Combo</Type>
										<Style>Acctdetback_BalInq</Style>
										<Combolist>
											<List>
													<Type>Display</Type>
													<Content>Loan Sanctioned Date</Content>
													<Style>AcctdetCol1</Style>
											</List>
											<List>
													<Type>Display</Type>
													<Content><mba:out name="SANCTION_DATE" object="cache"/></Content>
													<Style>AcctdetCol2white</Style>
											</List>
										</Combolist>
									</Combo>
								</Column1>
								
								<Column1>
									<Combo>
										<Type>Combo</Type>
										<Style>Acctdetback_BalInq</Style>
										<Combolist>
											<List>
													<Type>Display</Type>
													<Content>Sanctioned Amount</Content>
													<Style>AcctdetCol1</Style>
											</List>
											<List>
													<Type>Display</Type>
													<Content><mba:out name="SANCTION_AMT" object="cache"/></Content>
													<Style>AcctdetCol2white</Style>
											</List>
										</Combolist>
									</Combo>
								</Column1>
								
								<Column1>
									<Combo>
										<Type>Combo</Type>
										<Style>Acctdetback_BalInq</Style>
										<Combolist>
											<List>
													<Type>Display</Type>
													<Content>Disbursed Amount</Content>
													<Style>AcctdetCol1</Style>
											</List>
											<List>
													<Type>Display</Type>
													<Content><mba:out name="DISBURSE_AMT" object="cache"/></Content>
													<Style>AcctdetCol2white</Style>
											</List>
										</Combolist>
									</Combo>
								</Column1>
								
									
								<Column1>
									<Combo>
										<Type>Combo</Type>
										<Style>Acctdetback_BalInq</Style>
										<Comlolist>
											<List>
													<Type>Display</Type>
													<Content>Loan Period</Content>
													<Style>AcctdetCol1</Style>
											</List>
											<List>
													<Type>Display</Type>
													<Content><mba:out name="LOAN_PERIOD_MONTHS" object="cache"/> Months <mba:out name="LOAN_PERIOD_DAYS" object="cache"/> Days</Content>
													<Style>AcctdetCol2white</Style>
											</List>
										</Comlolist>
									</Combo>
								</Column1>
								
								<Column1>
									<Combo>
										<Type>Combo</Type>
										<Style>Acctdetback_BalInq</Style>
										<Comlolist>
											<List>
													<Type>Display</Type>
													<Content>EMI Amount</Content>
													<Style>AcctdetCol1</Style>
											</List>
											<List>
													<Type>Display</Type>
													<Content><mba:out name="INSTALLMENT_AMT" object="cache"/></Content>
													<Style>AcctdetCol2white</Style>
											</List>
										</Comlolist>
									</Combo>
								</Column1>
								
								
								<Column1>
									<Combo>
										<Type>Combo</Type>
										<Style>Acctdetback_BalInq</Style>
										<Comlolist>
											<List>
													<Type>Display</Type>
													<Content>Next Installment Date</Content>
													<Style>AcctdetCol1</Style>
											</List>
											<List>
													<Type>Display</Type>
													<Content><mba:out name="NEXT_INSTALLMENT_DATE" object="cache"/></Content>
													<Style>AcctdetCol2white</Style>
											</List>
										</Comlolist>
									</Combo>
								</Column1>
								
								<Column1>
									<Combo>
										<Type>Combo</Type>
										<Style>Acctdetback_BalInq</Style>
										<Comlolist>
											<List>
													<Type>Display</Type>
													<Content>Interest Rate</Content>
													<Style>AcctdetCol1</Style>
											</List>
											<List>
													<Type>Display</Type>
													<Content><mba:out name="INTEREST_RATE" object="cache"/></Content>
													<Style>AcctdetCol2white</Style>
											</List>
										</Comlolist>
									</Combo>
								</Column1>
								
								<Column1>
									<Combo>
										<Type>Combo</Type>
										<Style>Acctdetback_BalInq</Style>
										<Comlolist>
											<List>
													<Type>Display</Type>
													<Content>Overdue Amount</Content>
													<Style>AcctdetCol1</Style>
											</List>
											<List>
													<Type>Display</Type>
													<Content><mba:out name="OVERDUE_AMT" object="cache"/></Content>
													<Style>AcctdetCol2white</Style>
											</List>
										</Comlolist>
									</Combo>
								</Column1>
								
							</Comlolist>
					</Combo>
			</Combo1>
      		
      		<Combo1>  
      				<ImageLink1LeftMini>                
				   		<mba:if test= "${ACCOUNT_IDX ne ACCOUNTS_LENGTH}">
							<Type>ImageLink</Type>
							<ImgSrc>Arrow_White.png</ImgSrc>
							<URL>Android_Lon_Balance_Ministatement&amp;MAIN_ACCOUNT_TYPE=<mba:out name="MAIN_ACCOUNT_TYPE" object="cache"/>&amp;ACCOUNT_TYPE=<mba:out name="ACCOUNT_TYPE" object="cache"/>&amp;CURRENCY=<mba:out name="CURRENCY" object="cache"/>&amp;ACCOUNT_IDX=${index+1}</URL>
						</mba:if>	
						<mba:if test= "${ACCOUNT_IDX eq ACCOUNTS_LENGTH}">
						     <Type>Display</Type>
						     <Content></Content>
						</mba:if>
						<Style>ArrowStyleRight_BalInq</Style>
					</ImageLink1LeftMini>
					
			</Combo1>
	  </Comlolist>
    </Combo>
	
	<!-- buttons for mini and search transactions  -->
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<Display_MiniStatement>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Mini Statement</Value>
					<Style>FB_myFBSubmit</Style>
				</Display_MiniStatement>

			</List>
			<List>
				<Search_Transactions>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Transaction History</Value>
					<Style>FB_myFBSubmit</Style>
				</Search_Transactions>
			</List>
		</ComboList>
	</ButtonCombo>
	
	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
	<!--  Recent Transaction intended for next release for Loan Accounts


	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<DivDataType1>
		<Type>DIVStart</Type>
		<Style>fbCheques</Style>
		<Value>DivDataType1</Value>
	</DivDataType1>

	<Column1>
		<Combo>
			<Type>Combo</Type>
			<Style>FB_TableHead</Style>
			<Combolist>
				<List>
					<ChkBoxCol>
						<Type>Display</Type>
						<Content>Recent Transactions</Content>
						<Style>litegray</Style>
					</ChkBoxCol>
				</List>
			</Combolist>
		</Combo>
	</Column1>
	
	<Rec1>
		<Column1>
			<Combo>
				<Type>Combo</Type>
				<Style>Jan_TableHead</Style>
				<Combolist>
					<List>
						<ChkBoxCol>
							<Type>Display</Type>
							<Content>Date</Content>
							<Style>H1111111111111Column11</Style>
						</ChkBoxCol>
					</List>
					<List>
						<SimpleDispCol>
							<Type>Display</Type>
							<Content>Description</Content>
							<Style>H1111111111111Column11</Style>
						</SimpleDispCol>
					</List>
					<List>
						<MultiLingCol>
							<Type>Display</Type>
							<Content>Cr/Dr</Content>
							<Style>CD_HColumn13</Style>

						</MultiLingCol>
					</List>
					<List>
						<SimpleDispCol1>
							<Type>Display</Type>
							<Content>Balance</Content>
							<Style>HColumn15</Style>
						</SimpleDispCol1>
					</List>

				</Combolist>
			</Combo>
		</Column1>
	</Rec1>

	
    <DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
	-->
	<lb>
		<Type>LineBreak</Type>
	</lb>
	
	<lb>
		<Type>LineBreak</Type>
	</lb>
	
	<!-- 
		FIXME: FrameWork. If you put \n\t etc within the below tag, malformed url will result
		Fix this in framework, since white spaces in xml tag content should be ignored  
	-->
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</Android_Lon_Balance_Ministatement>
