<%@ include file="CommonInclude.jsp" %>
<Android_Cheque_SearchCriteria>
	<HeaderCustom>
                                <Type>Custom</Type>
                                <DataTypeName>PageHead</DataTypeName>
                                <Data>
                                                <Style1>FBHeadingLeft</Style1>             
                                                <Header>Cheques Inquiry</Header>
                                                <HeadIndicator>Cheques Inquiry</HeadIndicator>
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
                                                
                                                <!--<Himg2>search.png</Himg2>
                                               <Hlink2>OpTxnHistory</Hlink2>
                                                
                                                <Himg3>faq_btn.png</Himg3>
                                                <Hlink3>NoPageLink</Hlink3>-->
                                                
                                                <mba:Help/>

                                              <Endflg>EndHere</Endflg>
                                              <Flg>Y</Flg>

                                </Data>
                </HeaderCustom>
 

	<DivDataType>
		<Type>DIVStart</Type>
		<Style>myfbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType> 

<%-- <Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Account No</Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
			<List>			
				<OPERATIVEACCOUNTID>
					<Type>Options</Type>
					<TSize>100</TSize>
					<Rqd>True</Rqd>
					<Style>FBOptionDisplay3</Style>
					<Options>
						<Option>
							<Content>Select</Content>
							<Value>Select</Value>
							<Selected>1</Selected>
						</Option>
					
                        <mba:forEach items="${ValueObject1}" var="account" >
					        <Option>
						<Content><mba:out value="${account.accountNumber}"/></Content>
						<Value><mba:out value="${account.accountNumber}"/></Value>
						<Selected>1</Selected>
						</Option>
						</mba:forEach>

					</Options>							
				</OPERATIVEACCOUNTID>			
			</List>
		</ComboList>
	</Combo1> --%>
	<%-- <Arrow>
                  <Type>Custom</Type>
                  <DataTypeName>SimpleAccordian</DataTypeName>
                  <Data>
                        <Style1>FBHeadingLeft</Style1>
                        <Style2>Dashboard</Style2>
                        <Name>Account Transfer</Name>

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
                        <Himg2>search.png</Himg2>
                        <Hlink2>Search_Transactions</Hlink2>
                        <Himg3>faq_btn.png</Himg3>
                        <Hlink3>NA_DepChq</Hlink3>
                        <EndFlag>EndHere</EndFlag>

                        <asd></asd>
                        <Content>From</Content>
                        <Style>Display_Act</Style>
                        <Hint>Select Account</Hint>
                        <Style>Actext3</Style>
                        <Title>Operative Accounts</Title>
                        <Style>titleLeftDisplay_Expand12</Style>
                        <DatePerRow>1</DatePerRow>

                    
                        <mba:forEach items="${ValueObject1}" var="account" >
                        <OPERATIVEACCOUNTID><mba:out value="${account.accountNumber}"/></OPERATIVEACCOUNTID>
                        <Style>titleLeftDisplay_Expands</Style>
                        <URL>FBAcctDet</URL>
                        
                        <Style>titleLeftDisplay_ExpandGreen</Style>
                        <URL>FBAcctDet</URL>
                        </mba:forEach>
                  </Data>
            </Arrow>
	 --%>
	       <ACCOUNT_ID>
            <Type>Custom</Type>
            <DataTypeName>SimpleAccordian</DataTypeName>
            <Data>
                  <Style1>FBHeadingLeft</Style1>
                  <Style2>Dashboard</Style2>
                  <Header>Account Transfer</Header>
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
                  <Style>Display_Act</Style>
                  <Hint></Hint>
                  <Style>Actext3</Style>
                  <Header>Operative Accounts</Header>
                  
                  <Style>titleLeftDisplay_Expand12</Style>
                  <DataPerRow>1</DataPerRow>
                  <mba:forEach items="${ValueObject1}" var="accounts">
                  <ACCOUNT_ID><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></ACCOUNT_ID>
                  <Style>titleLeftDisplay_Expands</Style>
                  <Value><mba:out value="${accounts.accountNumber}"/></Value>
                  </mba:forEach>
                
            </Data>
      </ACCOUNT_ID>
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
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<Combo1>
					<Type>Combo</Type>
					<Style>Display_Act_Date</Style>
					<ComboList>
						

							<Start_DateImage>
								<FROM_DATE>
									<Type>Date</Type>
									<PlaceHolder></PlaceHolder>
									<ValidationEnabled>False</ValidationEnabled>
									<Style>ActextSmall</Style>
								</FROM_DATE>
							</Start_DateImage>
				
						

						<List>
							<End_DateImage>
								<TO_DATE>
									<Type>Date</Type>
									<PlaceHolder></PlaceHolder>
									<Size>35</Size>
									<ValidationEnabled>False</ValidationEnabled>
									<Style>ActextSmall</Style>
								</TO_DATE>
							</End_DateImage>
						</List>

					</ComboList>
				</Combo1>
			</List>
		</ComboList>
	</Combo1>


	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
		
				<ChequeInq>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Inquire</Value>
					<Style>ar_myFBSubmit</Style>
				 	 
				</ChequeInq>			
	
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
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
<mba:mbparam/>
	
<Back>
               <Type>Custom</Type>
				<DataTypeName>CustomBack</DataTypeName>
              <Data>
                        <BackRqd>Y</BackRqd>
              </Data>        
    </Back>
</Android_Cheque_SearchCriteria>