<%@ include file="CommonInclude.jsp" %>
<ApplyCreditCard>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Apply New Credit Card</Name>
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
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>

	<DivDataType>
		<Type>DIVStart</Type>
		<Style>fbSearchTransactiondiv2</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	
	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
					<Display>
						<Type>Display</Type>
						<Content>Name</Content>
						<Style>Display_ActDisplays1</Style>
					</Display>
			</List>



			<List>
					<NAME>
						<Type>Text</Type>
						<PlaceHolder></PlaceHolder>
						<Title></Title>
						<Size><mba:out name="NAME_SIZE" object="cache" /></Size>
						<Rqd>True</Rqd>
						<Value><mba:out name="USER_NAME" object="cache" /></Value>
						<Style>Actext3</Style>
					</NAME>
			</List>


		</ComboList>
	</Combo1>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo2>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
					<Display>
						<Type>Display</Type>
						<Content>Mailing Address</Content>
						<Style>Display_ActDisplays1</Style>
					</Display>
			</List>



			<List>
				<MADDR>
					<Type>TextArea</Type>
					<Style>FBTextAreaSR</Style>
					<TRows>5</TRows>
					<TCols>80</TCols>
					<Size>120</Size>
					<Rqd>True</Rqd>
				</MADDR>
			</List>


		</ComboList>
	</Combo2>
	
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo3>
				<Type>Combo</Type>		
				<Style>combo1Style_Act</Style>
				<ComboList>
					<List>
						<Text>
							<Type>Display</Type>
							<Content>Date of Birth</Content>
							<Style>Display_ActDisplays1</Style>
						</Text>
					</List>
					<List>
						<DOB>
							<Type>Date</Type>
							<Placeholder></Placeholder>
							<Value></Value>
							<Style>Actext3</Style>
						</DOB>
					</List>				
					</ComboList>
	</Combo3>


	

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<Combo4>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Income Per Month</Content>
						<Style>Display_ActDisplays1</Style>
					</Display>
				</xxxx>
			</List>

			<List>
				<INCOME>
					<Style>FBOptionDisplay3</Style>
					<Type>Options</Type>
						<Title></Title>
						<Rqd></Rqd>
							
							<Options>
								<mba:forEach items="${ValueObject5}" var="income">
									<Option>
									<Content><mba:out value="${income.description}" /></Content> 
									<Value><mba:out value="${income.description}" />|<mba:out value="${income.code}" /></Value>
									</Option>
								</mba:forEach>
							</Options>
				</INCOME>
			</List>
		</ComboList>
	</Combo4>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<Combo5>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Occupation</Content>
						<Style>Display_ActDisplays1</Style>
					</Display>
				</xxxx>
			</List>

			<List>
				<OCCUPATION>
					<Style>FBOptionDisplay3</Style>
					<Type>Options</Type>
						<Title></Title>
						<Style>BodyText</Style>
						<Rqd></Rqd>
						<Options>
								<mba:forEach items="${ValueObject6}" var="occup">
									<Option>
									<Content><mba:out value="${occup.description}" /></Content> 
									<Value><mba:out value="${occup.description}" />|<mba:out value="${occup.code}" /></Value>
									</Option>
								</mba:forEach>
						</Options>
				</OCCUPATION>
			</List>
		</ComboList>
	</Combo5>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<Combo6>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Type Of Card</Content>
						<Style>Display_ActDisplays1</Style>
					</Display>
				</xxxx>
			</List>

			<List>
				<CARDTYPE>
					<Style>FBOptionDisplay3</Style>
					<Type>Options</Type>
						<Title></Title>
						<Style>BodyText</Style>
						<Rqd></Rqd>
						<Options>
								<mba:forEach items="${ValueObject7}" var="ctype">
									<Option>
									<Content><mba:out value="${ctype.description}" /></Content> 
									<Value><mba:out value="${ctype.description}" />| <mba:out value="${ctype.code}" /></Value>
									</Option>
								</mba:forEach>
						</Options>
				</CARDTYPE>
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
				<Confirm>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<BtnValue>Confirm</BtnValue>
					<Value>Continue</Value>
					<Style>FB_myFBSubmit</Style>
				</Confirm>
			</List>
		</ComboList>
	</ButtonCombo>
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
	
	<Back>
		               <Type>Custom</Type>
						<DataTypeName>CustomBack</DataTypeName>
		              <Data>
		                        <BackRqd>Y</BackRqd>
		              </Data>        
    </Back>
    
    <SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	
<mba:mbparam/>
    
</ApplyCreditCard>