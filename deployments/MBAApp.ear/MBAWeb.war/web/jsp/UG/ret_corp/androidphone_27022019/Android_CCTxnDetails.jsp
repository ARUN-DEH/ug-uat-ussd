<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<Android_CCTxnDetails>

<abc>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
                        <Style1>FBHeadingLeft</Style1>
                        <Style2>Transaction History</Style2>
			   <HeadIndicator>NotHead</HeadIndicator>
             <Dummy1>NA</Dummy1>
             <Dummy2>NA</Dummy2>
             <Dummy3>NA</Dummy3>
             <Dummy4>NA</Dummy4>
             <Dummy5>NA</Dummy5>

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
			<Himg2>search.png</Himg2>
			<mba:url>Android_CCTxnHistRq</mba:url>
			<Himg3>faq_btn.png</Himg3>
			<Hlink3>NA_DepChq</Hlink3>
			<Endflg>EndHere</Endflg>
			
	 </Data>
</abc>


<DivDataType>
	<Type>DIVStart</Type>
	<Style>Acctdetmainhead</Style>
	<Value>DivDataType</Value>
</DivDataType>

<mba:set var="index" value="${CREDIT_ACCOUNT}"/>

<Column1>
      <Combo>
            <Type>Combo</Type>
            <Style>Acctdetback</Style>
            <Comlolist>
                  <Combo1>
                  		  <ImageLink1LeftMini>
		                  <mba:if test= "${CREDIT_ACCOUNT ne '0'}">
							<Type>ImageLink</Type>
							<ImgSrc>Arrow_Left.png</ImgSrc>
							<URL>Android_CCSearchTxn&amp;CREDIT_ACCOUNT=${index-1}</URL>
						  </mba:if>
						<mba:if test= "${CREDIT_ACCOUNT eq '0'}">
						     <Type>Display</Type>
						     <Content></Content>
						</mba:if>
						<Style>ArrowStyleLeft_BalInq</Style>
						</ImageLink1LeftMini>
				  </Combo1>
                  <Combo1>
                        <Combo>
                              <Type>Combo</Type>
                              <Style>AcctdetbackMainVertical</Style>
                              <Comlolist>
                                    <List>
                                          <ChkBoxCol>
                                                <Type>Display</Type>
                                                <Content>Credit Card No.</Content>
                                                <Style>AcctdetCol1Mini</Style>
                                          </ChkBoxCol>
                                    </List>
                                    <List>
                                          <ChkBoxCol>
                                                <Type>Display</Type>
                                                <Content></Content>
                                                <Style>AcctdetCol1Mini</Style>
                                          </ChkBoxCol>
                                    </List>
                               </Comlolist>
                        </Combo>

                  </Combo1>
                  <Combo1>
                        <Combo>
                              <Type>Combo</Type>
                              <Style>AcctdetbackMainVertical</Style>
                              <Comlolist>
                                    <List>
                                          <ChkBoxCol>
                                                <Type>Display</Type>
                                                <Content><mba:out name="CREDIT_CARD_NO" object="cache" entity="CREDITCARDNO"/></Content>
                                                <Style>AcctdetCol2boldMini</Style>
                                          </ChkBoxCol>
                                    </List>
                                    <List>
                                          <ChkBoxCol>
                                                <Type>Display</Type>
                                                <Content></Content>
                                                <Style>AcctdetCol2boldMini_green</Style>
                                          </ChkBoxCol>
                                    </List>
                                    
                              
                              </Comlolist>
                        </Combo>

                  </Combo1>

                  <Combo1>
                  	<ImageLink1RightMini>
                  	<mba:if test= "${CREDIT_ACCOUNT ne ACCOUNTS_LENGTH}">
					
						<Type>ImageLink</Type>
						<ImgSrc>Arrow_White.png</ImgSrc>
						<URL>Android_CCSearchTxn&amp;CREDIT_ACCOUNT=${index+1}</URL>
					</mba:if>
					<mba:if test= "${CREDIT_ACCOUNT eq ACCOUNTS_LENGTH}">
						     <Type>Display</Type>
						     <Content></Content>
						</mba:if>
					<Style>ArrowStyleRight_BalInq</Style>
					</ImageLink1RightMini>
				</Combo1>
            </Comlolist>
   </Combo>
</Column1>
	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>	
	 
	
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
					<Comlolist>
						<List>
							<ChkBoxCol>
								<Type>Display</Type>
								<Content>Recent Transactions</Content>
								<Style>litegray</Style>
							</ChkBoxCol>
						</List>						
					</Comlolist>
				</Combo>
			</Column1>
	<RecHeader>
		<Column1>
			<Combo>
				<Type>Combo</Type>
				<Style>Jan_TableHead</Style>
				<Comlolist>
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
							<Content>Type</Content>
							<Style>fbCR_DR</Style>

						</MultiLingCol>
					</List>
					<List>
						<SimpleDispCol1>
							<Type>Display</Type>
							<Content>Amount</Content>
							<Style>HColumn15</Style>
						</SimpleDispCol1>
					</List>
				
				</Comlolist>
			</Combo>
		</Column1>

	</RecHeader>
  <mba:set var="noOfrecs" value="${fn:length(ValueObject6)}"></mba:set>
  <mba:out value ="No of records ${noOfrecs}"/>
  
  <ListViews>
	  <Type>ListView</Type>
	  <Style>MainListStyle</Style>
	  <List> 
      <mba:forEach items="${ValueObject6}" var="ccTxnDetails" varStatus="loop">
   <ListItem1>
    <ListContent>
			<Combo>
				<Type>Combo</Type>
				<Style>${loop.index % 2 == 0 ? 'FBRetailLocateWhite' : 'FBRetailLocateGreydisp_last'}</Style>
				<Comlolist>
					<List>
						<ChkBoxCol>
							<Type>Display</Type>
							<Content><mba:out value="${ccTxnDetails.txnDate}"/></Content>
							<Style>Column11</Style>
						</ChkBoxCol>
					</List>
					<List>
						<SimpleDispCol>
							<Type>Display</Type>
							<Content><mba:out value="${ccTxnDetails.txnNo}"/></Content>
							<Style>Column11</Style>
						</SimpleDispCol>
					</List>
					
					<List>
						<MultiLingCol>
							<Type>Display</Type>
							<Content><mba:out value="${ccTxnDetails.txnTypeDesc}"/></Content>
							<Style>${ccTxnDetails.txnTypeDesc == 'DR' ? 'CD_JHColumnG1' : 'CD_GreenColumn151'}</Style>

						</MultiLingCol>
					</List>
					<List>
						<SimpleDispCol1>
							<Type>Display</Type>
							<Content><mba:out value="${ccTxnDetails.originalAmt}"/></Content>
							<Style>${ccTxnDetails.txnTypeDesc == 'DR' ? 'JHColumnG1' : 'GreenColumn151'}</Style>
						</SimpleDispCol1>
					</List>
						
				</Comlolist>
			</Combo>
      </ListContent>
      <TargetUrl>Android_CCTxnDetail_List&amp;noOfrecs=<mba:out value="${noOfrecs}"/>&amp;SELECT_ID=<mba:out value="${loop.index}"/></TargetUrl>
     </ListItem1>
	
  </mba:forEach>
  </List>
  </ListViews>

<lb>
<Type>LineBreak</Type>
</lb>
<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<ButtonOK>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>OK</Value>
					<Style>FBcancel_button</Style>
					<OnClick>Android_AccountsUrlRqs</OnClick>
				</ButtonOK>
			</List>
		</ComboList>
	</ButtonCombo>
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

<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

<mba:mbparam/>
</Android_CCTxnDetails>