<%@ include file="CommonInclude.jsp"%>
<Android_TransactionHistory_Criteria>

      <HeaderCustom>
            <Type>Custom</Type>
            <DataTypeName>PageHead</DataTypeName>
            <Data>
                  <Style1>FBHeadingLeft</Style1>

                  <Header>Search Transactions</Header>
                  <HeadIndicator>NotHead</HeadIndicator>
                  <Dummy>Dummy</Dummy>
                  <Dummy>Dummy</Dummy>
                  <Dummy>Dummy</Dummy>
                  <Dummy>Dummy</Dummy>
                  <Dummy>Dummy</Dummy>
                  <Icon1>alertson_normal.png</Icon1>
                  <Link1>NoPageLink</Link1>

                  <Icon2>statistics_normal.png</Icon2>
                  <Link2>NoPageLink</Link2>

                  <Icon3> sale_normal.png</Icon3>
                  <Link3>NoPageLink</Link3>
                  <Icon4>favourite_normal.png</Icon4>
                  <Link4>NoPageLink</Link4>
                  <Icon5>preferences_normal.png</Icon5>
                  <Link5>NoPageLink</Link5>
					<mba:favorite/>
					<mba:Help/>
                  <Himg1>More_icon.png</Himg1>
                  <Hlink1>NoPageLink</Hlink1>

                  <Himg3>faq_btn.png</Himg3>
                  <Hlink3>NoPageLink</Hlink3>
                  <Endflg>EndHere</Endflg>
                  <Flg>Y</Flg>
            </Data>
      </HeaderCustom>

      <DivDataType>
            <Type>DIVStart</Type>
            <Style>fbSearchTransactiondiv</Style>
            <Value>DivDataType</Value>
      </DivDataType>
     
      <Arrow>
            <Type>Custom</Type>
            <DataTypeName>MultiAccordian</DataTypeName>
            <Data>
                  <Style1>FBHeadingLeft</Style1>
                  <Style2>Dashboard</Style2>
                  <Header>Accounts</Header>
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
                  <Himg2>search.png</Himg2>
                  <Hlink2>Search_Transactions</Hlink2>
                  <Himg3>faq_btn.png</Himg3>
                  <Hlink3>NA_DepChq</Hlink3>
                  <EndFlag>EndHere</EndFlag>



               
                  <asd></asd>
                  <Header>Account No.</Header>
                  <Style>Display_ActDisplays1</Style>
          <%if(cm.get("ACCOUNT_ID")== null){ %>
                   <Hint>Select</Hint>        
                  <%}else{ %>
                  <Hint><mba:out name="ACCOUNT_ID" object="cache" entity="ACCOUNTID"/></Hint>                              
                  <%} %>
                  <Style>Actext4_Custom</Style>
                     <%if(cm.get("ACCOUNT_ID")== null){ %>                  
                   <Value>null|null|ACCOUNT_IDX=-1</Value>                
                  <%}else{ %>                
                  <Value><mba:out name="MAIN_ACCOUNT_TYPE" object="cache" />|<mba:out name="ACCOUNT_TYPE" object="cache" />|ACCOUNT_IDX=<mba:out name="ACCOUNT_IDX" object="cache" /></Value>               
                  <%} %>
                  <Header>Operative Accounts</Header>
                  <Style>titleLeftDisplay_Expand12</Style>
                  <mba:forEach items="${ValueObject1}" var="accounts"  varStatus="position">
                        <ACCOUNT_ID><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></ACCOUNT_ID>
                        <Style>titleLeftDisplay_Expands</Style>
                        <Header>Available Balance:</Header>
						<Style>titleLeftDisplay_ExpandGreen2</Style>
                        <Amount><mba:out value="${accounts.accountBalance}"/></Amount>
                        <Style>titleLeftDisplay_ExpandGreen</Style>
                        <Header>Account Type:</Header>
						<Style>titleLeftDisplay_ExpandGreen2</Style>
                        <AccountType><mba:out value="${accounts.subAccountTypeToDescription}"/></AccountType>
                        <Style>titleLeftDisplay_ExpandGreen</Style>
                        <Value><mba:out value="${accounts.mainAccountType}"/>|<mba:out value="${accounts.accountType}" />|ACCOUNT_IDX=<mba:out value="${position.index}" /></Value>
                  </mba:forEach>

                  <Header>Deposit Accounts</Header>
                  <Style>titleLeftDisplay_Expand12</Style>
                  <mba:forEach items="${ValueObject2}" var="accounts"  varStatus="position">
                        <ACCOUNT_ID><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></ACCOUNT_ID>
                        <Style>titleLeftDisplay_Expands</Style>
                        <Header>Available Balance:</Header>
						<Style>titleLeftDisplay_ExpandGreen2</Style>
                        <Amount><mba:out value="${accounts.accountBalance}" /></Amount>
                        <Style>titleLeftDisplay_ExpandGreen</Style>
                        <Header>Account Type: </Header>
						<Style>titleLeftDisplay_ExpandGreen2</Style>
                        <AccountType><mba:out value="${accounts.subAccountTypeToDescription}" /></AccountType>
                        <Style>titleLeftDisplay_ExpandGreen</Style>
                        <Value><mba:out value="${accounts.mainAccountType}" />|<mba:out value="${accounts.accountType}" />|ACCOUNT_IDX=<mba:out value="${position.index}" /></Value>
                  </mba:forEach>

                  <Header>Loan Accounts</Header>
                  <Style>titleLeftDisplay_Expand12</Style>
                  <mba:forEach items="${ValueObject3}" var="accounts"  varStatus="position">
						<ACCOUNT_ID><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></ACCOUNT_ID>
                        <Style>titleLeftDisplay_Expands</Style>
                        <Header>Available Balance:</Header>
						<Style>titleLeftDisplay_ExpandGreen2</Style>
                        <Amount><mba:out value="${accounts.accountBalance}"/></Amount>
                        <Style>titleLeftDisplay_ExpandGreen</Style>
                        <Header>Account Type: </Header>
						<Style>titleLeftDisplay_ExpandGreen2</Style>
                        <AccountType><mba:out value="${accounts.subAccountTypeToDescription}" /></AccountType>
                        <Style>titleLeftDisplay_ExpandGreen</Style>
                        <Value><mba:out value="${accounts.mainAccountType}" />|<mba:out value="${accounts.accountType}" />|ACCOUNT_IDX=<mba:out value="${position.index}" /></Value>
                  </mba:forEach>
            </Data>
      </Arrow>

      <LineBreak>
            <Type>LineBreak</Type>
      </LineBreak>
        <ComboTxn>
      <Type>Combo</Type>
					<Style>combo1Style_Act</Style>
					<ComboList>
					<List>
					<xxxx>
								<Display>
									<Type>Display</Type>
									<Content>Apply Filter</Content>
									<Style>Display_ActDisplays1</Style>
								</Display>
							</xxxx>
					</List>
					<List>
      <ApplyFilter>
								<Type>RadioButton</Type>
								<DisplayStyle>C</DisplayStyle>
								<Style>TxnHistRadio</Style>
								<Options>
									
									<Option>
									<Content>Last N Txns.</Content>
									<Value>lastntxn</Value>	
									<Checked>1</Checked>
									</Option>
										<Option>
									<Content>Date Range</Content>
									<Value>daterange</Value>	
				
									</Option>
								</Options>
							</ApplyFilter>
							</List>
							</ComboList>
					</ComboTxn>
<Combo1>
					<Type>Combo</Type>
					<Style>combo1Style_Act</Style>
					<ComboList>
						<List>
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content>Last N Txns.</Content>
									<Style>Display_ActDisplays1</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<txnSrcLatestNoOfTxns>
									<Type>Number</Type>
									<Value></Value>
									<Placeholder></Placeholder>
									<Size>2</Size>
									<Style>Actext4_Custom</Style>
								</txnSrcLatestNoOfTxns>
							</xxxx>
						</List>
					</ComboList>
				</Combo1>
				<LineBreak>
            <Type>LineBreak</Type>
      </LineBreak>
	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Date</Content>
						<Style>Display_ActDisplays1</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<Start_DateImage>
						<txnSrcFromDate>
							<Type>Date</Type>
							<PlaceHolder></PlaceHolder>
							<Style>ActextSmall2</Style>
							<ValidationEnabled>False</ValidationEnabled>
						</txnSrcFromDate>
					</Start_DateImage>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<End_DateImage>
						<txnSrcToDate>
							<Type>Date</Type>
							<PlaceHolder></PlaceHolder>
							<Size>35</Size>
							<Style>ActextSmall2</Style>
							<ValidationEnabled>False</ValidationEnabled>
						</txnSrcToDate>
					</End_DateImage>
				</xxxx>
			</List>
		</ComboList>
</Combo1>

      <LineBreak>
            <Type>LineBreak</Type>
      </LineBreak>
      <Combo1>
            <Type>Combo</Type>
            <Style>combo1Style_Act</Style>
            <ComboList>
                  <List>
                        <xxxx>
                              <Display>
                                    <Type>Display</Type>
                                    <Content>Amount</Content>
                                    <Style>Display_ActDisplays1</Style>
                              </Display>
                        </xxxx>
                  </List>
                  <List>
					<xxxx>
						<txnSrcMinAmt>
							<Type>Number</Type>
							<PlaceHolder>From</PlaceHolder>
							<Style>ActextSmall2</Style>
						</txnSrcMinAmt>
					</xxxx>
				</List>
                <List>
					<xxxx>  
                         <txnSrcMaxAmt>
                            <Type>Number</Type>
                            <PlaceHolder>To</PlaceHolder>
                            <Style>ActextSmall2</Style>
                       	</txnSrcMaxAmt>
                  	</xxxx>
				</List>
            </ComboList>
      </Combo1>
<LineBreak>
            <Type>LineBreak</Type>
      </LineBreak>
      <Combo1>
            <Type>Combo</Type>
            <Style>combo1Style_Act</Style>
            <ComboList>
                  <List>
                        <xxxx>
                              <Display>
                                    <Type>Display</Type>
                                    <Content>Cheque No</Content>
                                    <Style>Display_ActDisplays1</Style>
                              </Display>
                        </xxxx>
                  </List>
                  <List>
					<xxxx>
						<txnSrchBeginChkNo>
							<Type>Number</Type>
							<PlaceHolder>From</PlaceHolder>
							<Style>ActextSmall2</Style>
						</txnSrchBeginChkNo>
					</xxxx>
				</List>
                <List>
					<xxxx>  
                         <txnSrchEndChkNo>
                            <Type>Number</Type>
                            <PlaceHolder>To</PlaceHolder>
                            <Style>ActextSmall2_last</Style>
                       	</txnSrchEndChkNo>
                  	</xxxx>
				</List>
                 </ComboList>
      </Combo1>
      <Combo1>
            <Type>Combo</Type>
            <Style>combo1Style_Act</Style>
            <ComboList>
                  <List>
                        <xxxx>
                              <Display>
                                    <Type>Display</Type>
                                    <Content>Txn Type</Content>
                                    <Style>Display_ActDisplays1</Style>
                              </Display>
                        </xxxx>
                  </List>
                  <List>
                      <!--   <Combo1>
                              <Type>Combo</Type>
                              <Style>combo1Styleforchkbox</Style>
                              <ComboList>
                                    <List>
                                          <xxxx> -->
                                                <TxnType>
                                                      <Type>CheckBox</Type>
                                                      <DisplayStyle>C</DisplayStyle>
                                                      <Rqd>True</Rqd>
                                                      <Style>CheckBoxStyleSearch</Style>

                                                      <Options>
                                                            <Option>
                                                                  <Content>Debit</Content>
                                                                  <Value>05</Value>
                                                                  <Checked>1</Checked>
                                                            </Option>
                                                            <Option>
                                                                  <Content>Credit</Content>
                                                                  <Value>04</Value>
                                                                  <Checked>1</Checked>
                                                            </Option>
                                                      </Options>

                                                </TxnType>
                                          <!-- </xxxx>
                                    </List>
                              </ComboList>
                        </Combo1> -->
                  </List>
            </ComboList>
      </Combo1>

      <ButtonCombo>
            <Type>Combo</Type>
            <Style>FBRetailComboStyle</Style>
            <ComboList>
             	<List>
                        <CancelButton>
                              <Type>Button</Type>
                              <DisplayType>Button</DisplayType>
                              <Value>Cancel</Value>
                              <Style>FBcancel_button_grey</Style>
                              <OnClick>Android_AccountHome</OnClick>	
                        </CancelButton>
                  </List>
                  <List>
                        <FullStmtInqRq>
                              <Type>Button</Type>
                              <DisplayType>Submit</DisplayType>
                              <Value>Go</Value>
                              <Style>FBGobuttonAcc_blue</Style>
                        </FullStmtInqRq>
                  </List>
                 
            </ComboList>
      </ButtonCombo>
      <DivDataType>
            <Type>DIVEnd</Type>
            <Value>DivDataType</Value>
      </DivDataType>
      
      <mba:mbparam />
      <SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
      	<Back>
      		<Type>Custom</Type>
      		<DataTypeName>CustomBack</DataTypeName>
      		<Data>
      			<BackRqd>Y</BackRqd>
      		</Data>
	</Back>
</Android_TransactionHistory_Criteria>
