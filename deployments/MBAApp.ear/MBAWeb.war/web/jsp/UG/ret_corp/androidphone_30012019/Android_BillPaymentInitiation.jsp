<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<Android_BillPaymentInitiation>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Header>Bill Payment</Header>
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

			<!--<Himg3>faq_btn.png</Himg3>
			<Hlink3>NoPageLink</Hlink3>-->
			
			<mba:Help/>

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>

	<DivDataType>
		<Type>DIVStart</Type>
		<Style>fbSearchTransactiondiv2</Style>
		<Value>DivDataType</Value>
	</DivDataType>
<mba:set var="ACCIDX" value="${cm.cache['ACC_IDX']}"/>	
	<mba:if test="${empty ACC_IDX}">
	
		<mba:set var="ACCIDX" value="0" />
	</mba:if>
	
	<mba:if test="${empty ACC_IDX_TYPE }">
		<mba:set var="ACCIDX_From" value="0" />
		<mba:set var="ACCIDX_To" value="0" />
	</mba:if>

	<mba:if test="${empty TO_INDEX }">
		<%cm.put("TO_INDEX","1"); %>
		<%//system.out.println("TO_INDEX-->"+cm.get("TO_INDEX")); %>
	</mba:if>
	
	
	<mba:if test="${empty FROM_INDEX }">
		<%cm.put("FROM_INDEX","1"); %>
		<%//system.out.println("FROM_INDEX-->"+cm.get("TO_INDEX")); %>
	</mba:if>
	

	<mba:if test="${cfn:contains(ACC_IDX_TYPE, 'From')}">
		<mba:set var="ACCIDX_From" value="${cm.cache['ACC_IDX']}" />
		<%cm.put("FROM_INDEX",cm.get("ACC_IDX")); %>
		<mba:set var="ACCIDX_To" value="${cm.cache['TO_INDEX']}" />
	</mba:if>
	
	<mba:if test="${cfn:contains(ACC_IDX_TYPE, 'To')}">
	<mba:set var="ACCIDX_From" value="${cm.cache['FROM_INDEX']}" />
		<mba:set var="ACCIDX_To" value="${cm.cache['ACC_IDX']}" />
		<%cm.put("TO_INDEX",cm.get("ACC_IDX")); %>
	</mba:if>
	
	
	<INITOR_ACCOUNT>
		<Type>Custom</Type>
		<DataTypeName>SimpleAccordian</DataTypeName>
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
			<Link2>NA_DepChq </Link2>
			<Icon3>sale_normal.png</Icon3>
			<Link3>NA_DepChq </Link3>
			<Icon4>favourite_normal.png</Icon4>
			<Link4>NA_DepChq</Link4>
			<Icon5>preferences_normal.png</Icon5>
			<Link5>NA_DepChq</Link5>

			<Himg1>More_icon.png</Himg1>
			<Hlink1>NA_DepChq</Hlink1>

			<Himg3>faq_btn.png</Himg3>
			<Hlink3>NA_DepChq</Hlink3>
			<EndFlag>EndHere</EndFlag>

			<mba:forEach items="${ValueObject1}" var="AccDetails" varStatus="rowCount">
			<mba:if test="${ACCIDX_From eq rowCount.index}">
			<Content><mba:out value="${rowCount.index}"/></Content>	
			</mba:if>
			</mba:forEach>
			<Header>From</Header>
			<Style>Display_Act</Style>
			<Hint></Hint>
			<Style>Actext3</Style>

			<Header>Select Account</Header>
			<Style>titleLeftDisplay_Expand12</Style>
			<DataPerRow>1</DataPerRow>

			<mba:forEach items="${ValueObject1}" var="account">
				<AccountNo>
					<mba:out value="${account.accountNumber}" entity="ACCOUNTID"/>
				</AccountNo>
				<Style>titleLeftDisplay_Expands</Style>
				<Value><mba:out value="${account.accountNumber}" />|<mba:out value="${account.accountType}" />|<mba:out value="${account.bankCode}" />|<mba:out value="${account.branchCode}" />|<mba:out value="${account.currencyCode}" />|<mba:out value="${account.accountNickName}" /></Value>
			</mba:forEach>

		</Data>
	</INITOR_ACCOUNT>
<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>


		<Combo1>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Account Balance :</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>					
					<mba:forEach items="${ValueObject1}" var="AccDetails" varStatus="RowCount">
					<mba:if test="${ACCIDX_From eq RowCount.index + 1}">
					<Content><mba:out value="${AccDetails.accountBalance}"/></Content>	
					</mba:if>	
					<mba:if test="${ACCIDX_From eq 0}">
					<Content><mba:out value="${AccDetails.accountBalance}"/></Content>	
					</mba:if>						
					</mba:forEach>					
					<Style>FBret_disp22</Style>
				</Text>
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
						<Content>Currency</Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<TXN_CRN>
					<Type>Options</Type>
					<TSize>100</TSize>
					<Style>FBOptionDisplay2</Style>
					<Options>
						<mba:forEach items="${ValueObject3}" var="cocd">
							<Option>
								<Content>
									<mba:out value="${cocd.description}" />
								</Content>
								<Value><mba:out value="${cocd.code}" /></Value>
							</Option>
						</mba:forEach>
					</Options>
				</TXN_CRN>
			</List>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content></Content>
						<Style>Display_Act</Style>
					</Display>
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
					<DisplayTo>
						<Type>Display</Type>
						<Content>To</Content>
						<Style>Display_Act</Style>
					</DisplayTo>
				</xxxx>
			</List>
			<List>
				<xxxx>

					<DisplayTo>
						<Type>Display</Type>
						<Content>
							<mba:out name="BILLER_NICK_NAME" object="cache" />
						</Content>
						<Style>Actext3text</Style>
					</DisplayTo>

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
					<DisplayAmount>
						<Type>Display</Type>
						<Content>Amount</Content>
						<Style>Display_Act</Style>
					</DisplayAmount>
				</xxxx>
			</List>
			<List>
				<xxxx>

					<DisplayAmount>
						<Type>Display</Type>
						<Content>
							<mba:out name="BilAmtRq" object="cache" />
						</Content>
						<Style>Actext3text</Style>
					</DisplayAmount>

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
					<DisplayDate>
						<Type>Display</Type>
						<Content>Due Date</Content>
						<Style>Display_Act</Style>
					</DisplayDate>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<DisplayDate>
						<Type>Display</Type>
						<Content>
							<mba:out name="DUE_DATE" object="cache" />
						</Content>
						<Style>Actext3text</Style>
					</DisplayDate>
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
						<Content>Txn. Date</Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<TXN_DATE>
						
							<Type>Date</Type>
								<Placeholder></Placeholder>
							<Style>Actext2</Style>
						
					</TXN_DATE>
				</xxxx>
			</List>
						<List>
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content></Content>
									<Style>Display_Act</Style>
								</Display>
							</xxxx>
						</List>
		</ComboList>
</Combo1>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<Combo6>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<TextRemarks>
					<Type>Display</Type>
					<Content>Remarks</Content>
					<Style>Display_Act</Style>
				</TextRemarks>
			</List>
			<List>
				<TextRemarks>
					<Type>Text</Type>
					<Value></Value>
					<Placeholder></Placeholder>
					<Size>25</Size>
					<Style>Actext3</Style>
				</TextRemarks>
			</List>
		</ComboList>
	</Combo6>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<ButtonCancel>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>FBcancel_button</Style>
					<OnClick>Android_PaymentsUrlRq</OnClick>
				</ButtonCancel>
			</List>
			<List>
				<ButtonContinue>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Continue</Value>
					<Style>FB_myFBSubmit</Style>
				</ButtonContinue>
			</List>
		</ComboList>
	</ButtonCombo>
	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />
	<Back>
               <Type>Custom</Type>
				<DataTypeName>CustomBack</DataTypeName>
              <Data>
                        <BackRqd>Y</BackRqd>
              </Data>        
    </Back>
</Android_BillPaymentInitiation>