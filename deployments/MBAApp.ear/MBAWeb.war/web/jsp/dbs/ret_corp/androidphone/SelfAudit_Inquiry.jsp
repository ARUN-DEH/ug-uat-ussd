<%@ include file="CommonInclude.jsp" %>
<SelfAudit_Inquiry>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			 <Style1>FBHeadingLeft</Style1>             
             <Name>Self Audit</Name>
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
			
			<mba:Help/>
			
			<mba:favorite/>
			
			<Endflg>EndHere</Endflg>
            <Flg>Y</Flg>
			
		</Data>
	</HeaderCustom>	

	<DivDataType>
		<Type>DIVStart</Type>
		<Style>fbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	
	<Combo>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
        	<List>
            	<Display>
                	<Type>Display</Type>
                    <Content>Date </Content>
                    <Style>Display_Act</Style>
                </Display>
            </List>
            <List>
            	<ActInqFromDate>
                	<Type>Date</Type>
                    <PlaceHolder></PlaceHolder>
                    <Style>ActextSmall_date</Style>
                    <ValidationEnabled>False</ValidationEnabled>
                </ActInqFromDate>
            </List>
            <List>
            	<ActInqToDate>
            		<Type>Date</Type>
                    <PlaceHolder></PlaceHolder>
                    <ValidationEnabled>False</ValidationEnabled>
                    <Style>ActextSmall_date</Style>
                </ActInqToDate>
            </List>
		</ComboList>
      </Combo><!--

	  <LineBreak>
			<Type>LineBreak</Type>
	  </LineBreak>
	  
	  <Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<CHANNEL_DISPLAY>					
						<Type>Display</Type>
						<Content>Channel </Content>
						<Style>Display_Loan</Style>					
				</CHANNEL_DISPLAY>
			</List>

			<List>
				<CHANNEL_ID>
					<Type>Options</Type>
					<TSize>100</TSize>

					<Style>SRLoan_DropDown</Style>
					<Options>
						<Option>
							<Content>All</Content>
							<Value>All</Value>
						</Option>
					</Options>
					<Options>
					<mba:forEach items="${ValueObject5}" var="channelId">
					<Option>
					<Content><mba:out value="${channelId.description}" /></Content>
					<Value><mba:out value="${channelId.description}" />|<mba:out value="${channelId.code}"/></Value>
					</Option>
					</mba:forEach>
					</Options>
				</CHANNEL_ID>
			</List>
		</ComboList>
	</Combo1>
	
	--><DivDataType>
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
					<mba:choose>
						<mba:when test="${BUILD_TYPE eq 'OTP'}">
            		 	<OnClick>Android_MorePage</OnClick>
           	 			</mba:when>
            			<mba:otherwise>
            		 	<OnClick>Android_MorePageUserPwd</OnClick>
            			</mba:otherwise>
           	 		</mba:choose>
				</ButtonCancel>
			</List>
			<List>
				<SelfAuditInquiry>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit</Value>
					<Style>FBGobuttonAcc_blue</Style>
				</SelfAuditInquiry>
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
</SelfAudit_Inquiry>