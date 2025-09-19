<%@ include file="CommonInclude.jsp" %>
<Android_RegisteredBeneficiaryList>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Manage Beneficiary</Name>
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


			<Icon5>preferences_normal.png</Icon5>
			<Link5>NoPageLink</Link5>
			<mba:favorite/>
			<mba:Help/>
			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>

	
<SegmentTag>
		<Type>SegmentControl</Type>
		<Style>FBretsegment</Style>
		<PageLevel>0</PageLevel>
		<Segments>

			<Segment>
				<Title>Home / Other Banks</Title>
				<Selected>1</Selected>



<mba:set var="BenfAvailable" value="${ValueObject10}"></mba:set>
<mba:set var="dummyVal" value="TRUE"></mba:set>
	<mba:choose>
		<mba:when test="${BenfAvailable eq dummyVal}">
			<Text>
				<Type>CenterDisplay</Type>
				<Content>No Beneficiaries registered</Content>
			</Text>
		</mba:when>

		<mba:otherwise>
<Combo2>
				<Type>Combo</Type>
				<Style>combo1Style_Act</Style>
				<ComboList>
					<List>
						<NickName>
							<Type>Text</Type>
							<Title></Title>
							<PlaceHolder>Nick Name</PlaceHolder>
							<Style>Actext3_new</Style>
						</NickName>
					</List>

					<List>
						<ButtonSearch>
							<Type>Button</Type>
							<DisplayType>Image</DisplayType>
							<Target Action="Submit"></Target>
							<Value>Login</Value>
							<ImgSrc>search.png</ImgSrc>
							<DisplayStyle>IMG</DisplayStyle>
							<Style>NextButtonStyle</Style>
						</ButtonSearch>
					</List>
				</ComboList>
			</Combo2>
                  <!-- ListViews>
                        <Type>ListView</Type>
                        <Style>ListItem_style1</Style-->
                        <List>
                              <mba:forEach items="${ValueObject2}" var="benfList" varStatus="position">


                                    <ListItem2>
                                          <ListContent>
                                                <Combo1>
                                                      <Type>Combo</Type>
                                                      <Style>ListItem_style1</Style>
                                                      <ComboList>


                                                            <Combo1>
                                                                  <Type>Combo</Type>
                                                                  <Style>ListItem_style4_left_3B</Style>
                                                                  <ComboList>

                                                                        <Price>
                                                                              <Type>HyperlinkDisplay</Type>
                                                                              <Content><mba:out value="${benfList.beneficiaryNickName}" /></Content>
                                                                              <Style>ListItemTextStyle1_new</Style>
                                                                              <URL>Android_RegisteredBeneficiaryDetails&amp;menuId=MODRDT&amp;position=${position.index}</URL>
                                                                              
                                                                        </Price>

                                                                        <Price>
                                                                              <Type>HyperlinkDisplay</Type>
                                                                              <Content><mba:out value="${benfList.beneficiaryAccountNumber}" entity="ACCOUNTID" /> <mba:out value="${benfList.beneficiaryAccountCurrency}" /></Content>
                                                                              <Style>ListItemTextStyle2_new</Style>
                                                                              <URL>Android_RegisteredBeneficiaryDetails&amp;menuId=MODRDT&amp;position=${position.index}</URL>
                                                                              
                                                                        </Price>

                                                                  </ComboList>
                                                            </Combo1>
                                                            <Combo1>
                                                                  <Type>Combo</Type>
                                                                  <Style>ListItem_style4_right</Style>
                                                                  <ComboList>

                                                                        <Image1>
                                                                              <Type>ImageLink</Type>
                                                                              <ImgSrc>naarrowdown.png</ImgSrc>
                                                                              <AltText>Image</AltText>
                                                                              <DisplayStyle>IMG</DisplayStyle>
                                                                              <Style>ListItemTextStyleRight</Style>
                                                                              <URL>Android_RegisteredBeneficiaryDetails&amp;menuId=MODRDT&amp;position=${position.index}</URL>
                                                                        </Image1>

                                                                  </ComboList>
                                                            </Combo1>


                                                      </ComboList>
                                                </Combo1>
                                          </ListContent>
                                    </ListItem2>


                              </mba:forEach>
                        </List>

                  <!--/ListViews-->
                  
                    
            </mba:otherwise>
      </mba:choose>

      <Line>
            <Type>LineBreak</Type>
      </Line>
      <Line>
            <Type>LineBreak</Type>
      </Line>
	<AddBeneficiaryRq>
            <Type>Button</Type>
            <DisplayType>Submit</DisplayType>
            <Value>Add Beneficiary</Value>
            <Style>Akh_footertext4</Style>
      </AddBeneficiaryRq>
     	<menuId><Type>HiddenDisplay</Type>
			<Content>ADDCP</Content></menuId>
    
      	 </Segment>
       <mba:if test= "${isIMPSRequired eq 'Y'}">
      <Segment>
				<Title>IMPS</Title>
				<Selected>0</Selected>
				
                        <mba:choose>
                        <mba:when test="${empty(ValueObject3)}">
			<Text>
				<Type>CenterDisplay</Type>
				<Content>No IMPS Beneficiaries registered</Content>
			</Text>
		</mba:when>
		<mba:otherwise>
		<Combo>
				<Type>Combo</Type>
				<Style>combo1Style_Act</Style>
				<ComboList>
					<List>
						<NickName>
							<Type>Text</Type>
							<Title></Title>
							<PlaceHolder>Nick Name</PlaceHolder>
							<Style>Actext3_new</Style>
						</NickName>
					</List>

					<List>
						<Search>
							<Type>Button</Type>
							<DisplayType>Image</DisplayType>
							<Target Action="Submit"></Target>
							<Value>Login</Value>
							<ImgSrc>search.png</ImgSrc>
							<DisplayStyle>IMG</DisplayStyle>
							<Style>NextButtonStyle</Style>
						</Search>
					</List>
				</ComboList>
			</Combo>
			
                        <List>
                         
                               <mba:forEach items="${ValueObject3}" var="benf" varStatus="position">

                                    <ListItem2>
                                          <ListContent>
                                                <Combo1>
                                                      <Type>Combo</Type>
                                                      <Style>ListItem_style1</Style>
                                                      <ComboList>


                                                            <Combo1>
                                                                  <Type>Combo</Type>
                                                                  <Style>ListItem_style4_left_3B</Style>
                                                                  <ComboList>

                                                                        <LIST_IMPS_BENF>
                                                                              <Type>HyperlinkDisplay</Type>
                                                                              <Content><mba:out value="${benf.benNickName}" /></Content>
                                                                              <Style>ListItemTextStyle1_new</Style>
                                                                              <URL>ViewIMPSBeneficiaryDetails&amp;menuId=MODIMDT&amp;ValueObject10=${position.index}</URL>
                                                                        </LIST_IMPS_BENF>

                                                                      

                                                                  </ComboList>
                                                            </Combo1>
                                                            <Combo1>
                                                                  <Type>Combo</Type>
                                                                  <Style>ListItem_style4_right</Style>
                                                                  <ComboList>

                                                                        <Image1>
                                                                              <Type>ImageLink</Type>
                                                                              <ImgSrc>naarrowdown.png</ImgSrc>
                                                                              <AltText>Image</AltText>
                                                                              <DisplayStyle>IMG</DisplayStyle>
                                                                              <Style>ListItemTextStyleRight</Style>
                                                                              <URL>ViewIMPSBeneficiaryDetails&amp;menuId=MODIMDT&amp;ValueObject10=${position.index}</URL>
                                                                        </Image1>

                                                                  </ComboList>
                                                            </Combo1>


                                                      </ComboList>
                                                </Combo1>
                                          </ListContent>
                                    </ListItem2>


                              </mba:forEach>
                        </List>
			
      <Line>
            <Type>LineBreak</Type>
      </Line>
      <Line>
            <Type>LineBreak</Type>
      </Line>

     
      </mba:otherwise>
      </mba:choose>
       <AddIMPSBeneficiaryRq>
            <Type>Button</Type>
            <DisplayType>Submit</DisplayType>
            <Value>Add Beneficiary</Value>
            <Style>Akh_footertext4</Style>
      </AddIMPSBeneficiaryRq>
      	<menuId><Type>HiddenDisplay</Type>
			<Content>ADDCP</Content></menuId>
      	 </Segment>
      	 
      	 </mba:if>
      	 </Segments>
	</SegmentTag>

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />

	<Back>
		<Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
		<Data><BackRqd>Y</BackRqd></Data>
	</Back>
</Android_RegisteredBeneficiaryList>
