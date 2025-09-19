<%@ include file="CommonInclude.jsp" %>
<Android_Demat_TransactionStatusInputRq>
<HeaderCustom>
                                <Type>Custom</Type>
                                <DataTypeName>PageHead</DataTypeName>
                                <Data>
                                                <Style1>FBHeadingLeft</Style1>             
                                                <Name>Transaction Status</Name>
                                                <HeadIndicator>Search Transactions</HeadIndicator>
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
                                                
                                                <!--<Himg3>faq_btn.png</Himg3>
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
						<Content>Instruction  Type:</Content>
						<Style>Display_ActDisplays1</Style>
					</Display>
				</xxxx>
			</List>
			<List>			
				<InstType>
					<Type>Options</Type>					
					<Rqd>True</Rqd>
					<Style>FBOptionDisplay5</Style>
					<Options>
						<mba:forEach items="${ValueObject1}" var="instType" >
						<Option>
							<Content><mba:out value="${instType.description}"/></Content>
							<Value><mba:out value="${instType.code}"/></Value>
						</Option>
						</mba:forEach>
					</Options>							
				</InstType>			
			</List>
		</ComboList>
	</Combo1>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>	

	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style1</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Date Range:</Content>
						<Style>Display_ActDisplays1</Style>
					</Display>
				</xxxx>
			</List>
			<List>
					<FROMDATE>
						<Type>Date</Type>
						<Rqd>True</Rqd>
						<PlaceHolder></PlaceHolder>
						<Style>ActextSmall2</Style>
					</FROMDATE>
			</List>

			<List>
				  <TODATE>
						<Type>Date</Type>
						<Rqd>True</Rqd>
						<PlaceHolder></PlaceHolder>
						<Style>ActextSmall2</Style>
					</TODATE>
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
				<Cancel>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>FBcancel_button</Style>	
					<OnClick>Android_AccountHome</OnClick>				
				</Cancel>
			</List>
			<List>
				<getStatus>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Get Status</Value>
					<Style>FB_myFBSubmit</Style>
				</getStatus>
			</List>
		</ComboList>
	</ButtonCombo>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
<mba:mbparam/>
<Back>
               <Type>Custom</Type>
				<DataTypeName>CustomBack</DataTypeName>
              <Data>
                  <BackRqd>Y</BackRqd>
              </Data>        
    </Back>	
</Android_Demat_TransactionStatusInputRq>