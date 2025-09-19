<%@ include file="CommonInclude.jsp" %>
<LoadDebitAccountPwd>
<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Transaction Page</Name>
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
			 <Flg>N</Flg>

		</Data>
	</HeaderCustom>

	<DivDataType>
		<Type>DIVStart</Type>
		<Style>FBActiDiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
   
             		
	
<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>
				
				<Combo1>
					<Type>Combo</Type>
					<Style>
						combo1Style_Act_222</Style>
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
					<INITOR_ID>	
						<Type>Options</Type>
						<Style>FBOptionDisplay22</Style>
						<Rqd>True</Rqd>
						<Options>
						<Option>
				        <Content>Select</Content>
				        <Value>-1</Value>
			            </Option>
						<mba:forEach items="${ValueObject1}" var="accounts" >
							<Option>
								<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Content>
								<Value><mba:out value="${accounts.accountNumber}|${accounts.accountType}||${accounts.accountBankCode}|${accounts.accountBranchCode}|${accounts.currencyCode}"/></Value>
							</Option>				
						</mba:forEach>
						</Options>
		     		</INITOR_ID>
						</List>
					</ComboList>
				</Combo1>

				
               <LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>
				<Combo1>
					<Type>Combo</Type>
					<Style>combo1Style_Act_222</Style>
					<ComboList>
						<List>
							<mba:authorization/>
						</List>
					</ComboList>
					</Combo1>
	
<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>
				<Combo1>
					<Type>Combo</Type> 
					<Style>combo1Style_Act_222</Style>
					<ComboList>
						<List>
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content>Remarks :</Content>
									<Style>Display_Act</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<REMARKS>
									<Type>Text</Type>
									<Value></Value>
									<PlaceHolder></PlaceHolder>
									<Style>Actext1</Style>

								</REMARKS>
							</xxxx>
						</List>
					</ComboList>
				</Combo1>
				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>
		
		
		<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBretbuttonCombostyle</Style>
		<ComboList>
			<List>
				<SUBMIT_TRANSACTION>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit</Value>
					<Style>FBGobuttonAcc</Style>
				</SUBMIT_TRANSACTION>
			</List>
		</ComboList>
	</ButtonCombo>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		
	<mba:mbparam/>
		
	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
		<Back>
			<Type>Custom</Type>
			<DataTypeName>CustomBack</DataTypeName>
			<Data>
				<BackRqd>N</BackRqd>
				<ToastMessage>Back disabled</ToastMessage>
	
			</Data>
		</Back>


</LoadDebitAccountPwd>
