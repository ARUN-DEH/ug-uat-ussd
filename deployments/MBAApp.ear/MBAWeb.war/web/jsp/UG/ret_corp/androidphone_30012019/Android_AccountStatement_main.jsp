<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<Android_AccountStatement_main>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Header>Account Statement</Header>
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
			<mba:favorite/>
			<mba:Help/>
			<Endflg>EndHere</Endflg>
			<Flg>N</Flg>

		</Data>
	</HeaderCustom>



	<DivDataType>
		<Type>DIVStart</Type>
		<Style>fbSearchTransactiondiv2</Style>
		<Value>DivDataType</Value>
	</DivDataType>

<AccountID>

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
						<Himg2>search.png</Himg2>
						<Hlink2>Search_Transactions</Hlink2>
						<Himg3>faq_btn.png</Himg3>
						<Hlink3>NA_DepChq</Hlink3>
						<EndFlag>EndHere</EndFlag>

						<asd></asd>
						<Header>From</Header>
						<Style>Display_Act</Style>
						<Header></Header>
						<Style>Actext3</Style>

						<Header>Select Account</Header>
						<Style>titleLeftDisplay_Expand12</Style>
						<DataPerRow>1</DataPerRow>

						<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
				       	    <AccountNo><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></AccountNo>
							<Style>titleLeftDisplay_Expands</Style>
							<Value><mba:out value="${position.index}"/></Value>
						</mba:forEach>
					</Data>
				</AccountID>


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
						<Content>Frequency:</Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>

			<List>
				<StatementFreq>
					<Type>Options</Type>
					<TSize>100</TSize>
					<Rqd></Rqd>
					<Style>FBOptionDisplay3</Style>
					<Options>
						<mba:out name="statementfrequency" object="cache"/>
					</Options>
				</StatementFreq>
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
									<Content>Statement Date:</Content>
									<Style>Display_Act</Style>
								</Display>
							</xxxx>
						</List>
						<List>

							
								<TXN_DATE>
									<Type>Date</Type>
									<PlaceHolder></PlaceHolder>
									<Style>Actext2</Style>									
								</TXN_DATE>
							
						</List>

						<List>
							<xxxx>
								<End_DateImage>

									<Type>Display</Type>
									<PlaceHolder></PlaceHolder>
									<Size></Size>
									<Style>Actext2txt</Style>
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
						<Content>Dispatch Mode:</Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>

			<List>
				<Dispatch>
					<Type>Options</Type>
					<TSize>100</TSize>
					<Rqd></Rqd>
					<Style>FBOptionDisplay3</Style>
					<Options>
						<mba:out name="dispatchmode" object="cache"/>
					</Options>
				</Dispatch>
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
						<Content>Email:</Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
			<List>

				<Combo1>
					<Type>Combo</Type>
					<Style>Display_Act_Date</Style>
					<ComboList>
						<List>
							<Email>
								
									<Type>Text</Type>
									<PlaceHolder></PlaceHolder>
									<Style>Actext2</Style>
								
							</Email>
						</List>
						
						
					</ComboList>
				</Combo1>
			</List>

		</ComboList>
	</Combo1>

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
						<Style>FBcancel_button</Style>
						<OnClick>Android_ServiceRqs</OnClick>	
						</ButtonCancel>
				</List>
				<List>
					<SubmitOnlineRq>
						<Type>Button</Type>
						<DisplayType>Submit</DisplayType>
						<Value>Continue</Value>
						<Style>FB_myFBSubmit</Style>
					</SubmitOnlineRq>

				</List>
			</ComboList>
		</ButtonCombo>
	
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
			<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		<mba:mbparam/>

</Android_AccountStatement_main>