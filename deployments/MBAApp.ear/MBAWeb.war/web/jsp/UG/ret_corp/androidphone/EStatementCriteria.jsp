<%@ include file="CommonInclude.jsp"%>
<EStatementCriteria>

      <HeaderCustom>
            <Type>Custom</Type>
            <DataTypeName>PageHead</DataTypeName>
            <Data>
                  <Style1>FBHeadingLeft</Style1>

                  <Header>EStatements</Header>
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
     
      <Combo1>
					<Type>Combo</Type>
					<Style>combo1Style_Act</Style>
					<ComboList>
						<List>
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content>Stmt Type</Content>
									<Style>Display_Act</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<STMT_TYPE>
								<Type>Options</Type>
								<TSize>100</TSize>
								<Style>FBOptionDisplay_new</Style>
								<Options>
								<mba:forEach items="${STMT_TYPE_VO}" var="stmtType" >
								<Option>
								<Content><mba:out value="${stmtType.description}"/></Content>
								<Value><mba:out value="${stmtType.code}"/></Value>
								</Option>
								</mba:forEach>
								</Options>
							</STMT_TYPE>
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
									<Content>Account Number</Content>
									<Style>Display_Act</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<DEBIT_ACCOUNT>
								<Type>Options</Type>
								<TSize>100</TSize>
								<Style>FBOptionDisplay3</Style>
								<Options>
<Option>
<Content>Select</Content>
<Value>-1</Value>
</Option>
<Option>
	<Content>ALL</Content>
	<Value>ALL</Value>
	</Option><mba:out name="ESTMT_ACCOUNT_ID" object="cache" /></Options>
							</DEBIT_ACCOUNT>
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
				<xxxx>DEFAULT_DATE_DAY
					<Start_DateImage>
						<txnSrcFromDate>
							<Type>Date</Type>
							<PlaceHolder></PlaceHolder>
							<DefDay><mba:out name="DEFAULT_DATE_DAY" object="cache" /></DefDay>
                            <DefMonth><mba:out name="DEFAULT_DATE_MONTH" object="cache" /></DefMonth>
                            <DefYear><mba:out name="DEFAULT_DATE_YEAR" object="cache" /></DefYear>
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
						<DefDay><mba:out name="DEFAULT_DATE_DAY" object="cache" /></DefDay>
                            <DefMonth><mba:out name="DEFAULT_DATE_MONTH" object="cache" /></DefMonth>
                            <DefYear><mba:out name="DEFAULT_DATE_YEAR" object="cache" /></DefYear>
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
    
<LineBreak>
            <Type>LineBreak</Type>
      </LineBreak>
      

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
                        <eStatementSubmitRq>
                              <Type>Button</Type>
                              <DisplayType>Submit</DisplayType>
                              <Value>Go</Value>
                              <Style>FBGobuttonAcc_blue</Style>
                        </eStatementSubmitRq>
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
</EStatementCriteria>
