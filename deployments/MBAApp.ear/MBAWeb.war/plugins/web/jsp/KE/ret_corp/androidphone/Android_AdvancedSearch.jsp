<%@ include file="CommonInclude.jsp" %>
<Android_AdvancedSearch>
<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Location Search</Name>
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

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>

	<SegmentTag>
		<Type>SegmentControl</Type>
		<Style>FBretsegment2</Style>
		<Segments>
			<Segment>
				<Title>ZipCode</Title>
				<Selected>1</Selected>
				
				<DivDataType>
					<Type>DIVStart</Type>
					<Style>fbSearchTransactiondiv2</Style>
					<Value>DivDataType</Value>
				</DivDataType>

				<Combo2>
					<Type>Combo</Type>
					<Style>combo1Style_Act</Style>
					<ComboList>
						<List>
							<TextZip>
								<Type>Text</Type>
								<Title></Title>
								<Rqd>True</Rqd>
								<PlaceHolder>Type Zip Code</PlaceHolder>
								<Style>Actext3_locate</Style>
							</TextZip>
						</List>
					</ComboList>
				</Combo2>
				<lb>
					<Type>LineBreak</Type>
				</lb>
				<lb>
					<Type>LineBreak</Type>
				</lb>
				<ButtonZipSearch>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Search</Value>
					<Style>FbSeacrch</Style>
				</ButtonZipSearch>
				<lb>
					<Type>LineBreak</Type>
				</lb>

				<DivDataType>
					<Type>DIVEnd</Type>
					<Value>DivDataType</Value>
				</DivDataType>
				
			</Segment>

			<Segment>
				<Title>Region</Title>
				<Selected>2</Selected>
				
				<DivDataType>
					<Type>DIVStart</Type>
					<Style>fbSearchTransactiondiv2</Style>
					<Value>DivDataType</Value>
				</DivDataType>
				
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Select Country</Content>
						<Style>FBret_disp112</Style>
					</Display>
				</xxxx>
				<lb>
					<Type>LineBreak</Type>
				</lb>
				
				
				<Combo>
					<Type>Combo</Type>
					<Style>FBConfirmationCombo</Style>
					<Combolist>
						
						<List>
						<mba:choose>
						 <mba:when test="${empty(ValueObject3)}">
			              <Step1>
				               <Type>Display</Type>
				               <Content><mba:out name="DEFAULT_COUNTRY" object="cache" /></Content>
				               <Style>BodyText</Style>
			              </Step1> 
			           </mba:when> 
			           </List>
			            <mba:otherwise>
						<List>
							<DropDownCountry>
								<Type>Options</Type>
								<TSize>100</TSize>
								<Rqd>True</Rqd>
								<Style>FBOption_location</Style>
								<Options>
									<mba:forEach items="${ValueObject3}" var="CountryList" varStatus="position">
										<Option>
											<Content><mba:out value="${CountryList.MCountry}"/></Content>
											<Value><mba:out value="${CountryList.MCountry}"/></Value>											
										</Option>
										</mba:forEach>
								</Options>
							</DropDownCountry>
						</List>
						
						<List>
							<ButtonStateGo>
								<Type>Button</Type>
								<DisplayType>Submit</DisplayType>
								<Value>Submit</Value>
								<Style>FBgo_locate</Style>
							</ButtonStateGo>
						</List>
						</mba:otherwise>
			</mba:choose>
					</Combolist>
				</Combo>
				
				<lb>
					<Type>LineBreak</Type>
				</lb>

				<DivDataType>
					<Type>DIVEnd</Type>
					<Value>DivDataType</Value>
				</DivDataType>
				
			</Segment>
		</Segments>
	</SegmentTag>

	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	<Back>
               <Type>Custom</Type>
				<DataTypeName>CustomBack</DataTypeName>
              <Data>
                        <BackRqd>Y</BackRqd>
              </Data>        
    </Back>
</Android_AdvancedSearch>