<%@ taglib prefix="mba"  uri="/mba.tld"  %>
<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<%@ page buffer="128kb" %>

<Android_OprBalanceWallet>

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
			
			 <Endflg>EndHere</Endflg>
             <Flg>Y</Flg>
		</Data>
	</HeaderCustom>


	<mba:set var="index" value="${ACCOUNT_IDX}"/>
	
	<DivDataType>
            <Type>DIVStart</Type>
            <Style>Acctdetmainhead</Style>
            <Value>DivDataType</Value>
    </DivDataType>
	
	<Combo>
            <Type>Combo</Type>
            <Style>Acctdetback</Style>
            <Comlolist>
				<Combo1>
					<ImageLink1LeftMini>
						<mba:if test= "${ACCOUNT_IDX ne '0'}">
						    <Type>ImageLink</Type>
							<ImgSrc>Arrow_Left.png</ImgSrc>
							<URL>Android_OprBalance&amp;MAIN_ACCOUNT_TYPE=<mba:out name="MAIN_ACCOUNT_TYPE" object="cache"/>&amp;ACCOUNT_TYPE=<mba:out name="ACCOUNT_TYPE" object="cache"/>&amp;CURRENCY=<mba:out name="CURRENCY" object="cache"/>&amp;ACCOUNT_IDX=${index-1}</URL>
						</mba:if>
						<mba:if test= "${ACCOUNT_IDX eq '0'}">
						     <Type>Display</Type>
						     <Content></Content>
						</mba:if>
						<Style>ArrowStyleLeft_BalInq</Style>
					</ImageLink1LeftMini>
						
				</Combo1>
				
				<mba:set var="oprbalance" value="${ValueObject10}"/>
				<Combo1>
                        <Combo>
                              <Type>Combo</Type>
                              <Style>AcctdetbackMainVertical_BalInq</Style>
                              <Comlolist>
									<Column1>
										<Combo>
											<Type>Combo</Type>
											<Style>Acctdetback_BalInq</Style>
											<Combolist>
											<List>
														<Type>Display</Type>
														<Content>Account No.</Content>
														<Style>AcctdetCol1</Style>
												</List>
												<List>
														<Type>Display</Type>
														<Content><mba:out value="${oprbalance.accountId}" entity="ACCOUNTID"/></Content>
														<Style>AcctdetCol2bold</Style>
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
														<Content>Nick Name</Content>
														<Style>AcctdetCol1</Style>
												</List>
												<List>
														<Type>Display</Type>
														<Content><mba:out value="${oprbalance.accountNickName}"/></Content>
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
													<Content>Status</Content>
													<Style>AcctdetCol1</Style>
												</List>
												<List>
													<Type>Display</Type>
													<Content><mba:out value="${oprbalance.accountStatus}"/></Content>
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
														<Content>Type</Content>
														<Style>AcctdetCol1</Style>
												</List>
												<List>
														<Type>Display</Type>
														<Content><mba:out value="${oprbalance.accountType}"/></Content>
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
														<Content><mba:out value="${oprbalance.availableBalance}"/></Content>
														<Style>${oprbalance.availableBalanceType == 'Positive' ? 'AcctdetCol2green' : 'AcctdetCol2Red'}</Style>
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
														<Content><mba:out value="${oprbalance.ledgerBalance}"/></Content>
														<Style>${oprbalance.ledgerBalanceType == 'Positive' ? 'AcctdetCol2green' : 'AcctdetCol2Red'}</Style>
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
														<Content>Amount Type</Content>
														<Style>AcctdetCol1</Style>
												</List>
												<List>
														<Type>Display</Type>
														<Content><mba:out value="${oprbalance.amountType}"/></Content>
														<Style>AcctdetCol2white</Style>
												</List>
											</Combolist>
										</Combo>
									</Column1>
	
									<lb>
										<Type>LineBreak</Type> 
									</lb>
	
									
							</Comlolist>
					</Combo>
			</Combo1>
      		
      		<Combo1>  
      				<ImageLink1LeftMini>                
				   		<mba:if test= "${ACCOUNT_IDX ne ACCOUNTS_LENGTH}">
							<Type>ImageLink</Type>
							<ImgSrc>Arrow_White.png</ImgSrc>
							<URL>Android_OprBalance&amp;MAIN_ACCOUNT_TYPE=<mba:out name="MAIN_ACCOUNT_TYPE" object="cache"/>&amp;ACCOUNT_TYPE=<mba:out name="ACCOUNT_TYPE" object="cache"/>&amp;CURRENCY=<mba:out name="CURRENCY" object="cache"/>&amp;ACCOUNT_IDX=${index+1}</URL>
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
												<MiniStmt>
													<Type>Button</Type>
													<DisplayType>Submit</DisplayType>
													<Value>Mini Statement</Value>
													<Style>FB_myFBSubmit</Style>
												</MiniStmt>
								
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
				
	<lb>
		<Type>LineBreak</Type>
	</lb>
	
	<lb>
		<Type>LineBreak</Type>
	</lb>
	
	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
	
	<!-- 
		FIXME: FrameWork. If you put \n\t etc within the below tag, malformed url will result
		Fix this in framework, since white spaces in xml tag content should be ignored  
	-->
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	<Back>
               <Type>Custom</Type>
				<DataTypeName>CustomBack</DataTypeName>
              <Data>
                        <BackRqd>Y</BackRqd>
                      
              </Data>        
    </Back>	
</Android_OprBalanceWallet>
