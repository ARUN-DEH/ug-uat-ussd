<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<Android_CCSearchTxn>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
				<Style1>FBHeadingLeft</Style1>             
             <Name>Search Transactions</Name>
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
							<Content>Credit Cards</Content>
							<Style>Display_Act</Style>
						</Display>
					</xxxx>
				</List>
				
				<!--  <mba:set var="cc" value='<mba:out name="cc1" object="cache"/>'/>	
					<Display>
						<Type>Display</Type>
						<Content><mba:out value="${cc}"/></Content>
					</Display>
				-->
				<List>							
					<CREDIT_ACCOUNT>
						<Type>Options</Type>
						<Style>FBOptionDisplay4</Style>
						<Options>
							
						<mba:forEach items="${ValueObject4}" var="ccSummary" varStatus="position">
							<Option>
								<Content><mba:out value="${ccSummary.cardNo}" entity="CREDITCARDNO"/></Content>
								<Value>${position.index}</Value>
								<mba:if test= "${ccSummary.cardNo eq CREDIT_CARD_NO}">
								<Selected>1</Selected>
								</mba:if>
							</Option>				
						</mba:forEach>
				
						</Options>
					</CREDIT_ACCOUNT>
				</List>
			</ComboList>
		</Combo1>
		<LineBreak>
			<Type>LineBreak</Type>
		</LineBreak>
	
		
		<Combo>
			<Type>Combo</Type>
			<Style>combo1Style_Act</Style>
		<ComboList>
                  <List>
                      
                              <Display>
                                    <Type>Display</Type>
                                    <Content>Date  </Content>
                                    <Style>Display_Act</Style>
                              </Display>
                        
                  </List>
                  <List>
           
                                                <TXN_FROM_DATE>
                                                      <Type>Date</Type>
                                                      <PlaceHolder></PlaceHolder>
                                                      <Style>ActextSmall2</Style>
                                                      <ValidationEnabled>False</ValidationEnabled>
                                                </TXN_FROM_DATE>
                                          
                                    </List>
                                    

                                    <List>
                                          
                                                <TXN_TO_DATE>
                                                      <Type>Date</Type>
                                                      <PlaceHolder></PlaceHolder>
                                                      <Size>35</Size>
							<ValidationEnabled>False</ValidationEnabled>
                                                      <Style>ActextSmall2</Style>
                                                </TXN_TO_DATE>
                                          
                                    </List>
<!--<List>

      <Type>Display</Type>
      <Content></Content>
      <Style>Display_Act</Style>
    
</List>
                   
            --></ComboList>
      </Combo>
		
		
		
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
			
			<List>
				<ButtonCancel>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>FBcancel_button_grey</Style>
					<OnClick>Android_AccountsUrlRqs</OnClick>
				</ButtonCancel>
			</List>
			<List>
				<Android_SubmitCCRq>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Go</Value>
					<Style>FBGobuttonAcc_blue</Style>
				</Android_SubmitCCRq>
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
</Android_CCSearchTxn>