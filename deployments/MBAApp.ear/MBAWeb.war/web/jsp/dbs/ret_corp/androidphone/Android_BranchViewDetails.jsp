<%@ include file="CommonInclude.jsp" %>
<!-- Added for Locator Services -->
<Android_BranchViewDetails>
<HeaderCustom>

		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Branch View Details</Name>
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

			<Himg2>search.png</Himg2>
			<Hlink2>AndroidAdvancedSearchURL</Hlink2>

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>
	
	<Combo1>
		<Type>Combo</Type>
		<Style>ListItem_style4_left_3B</Style>
		<ComboList>
			<List>
				<Price>
					<Type>Display</Type>
					<Content>Branch Name : </Content>
					<Style>locateUs_left</Style>
				</Price>
			</List>

			<List>
				<Price>
					<Type>Display</Type>
					<Content><mba:out value="${ValueObject8.MBranchName}"/></Content>
					<Style>locateUs_right1</Style>
				</Price>
			</List>
			
			<List>
				<Price>
					<Type>Display</Type>
					<Content>Branch Code :  </Content>
					<Style>locateUs_left</Style>
				</Price>
			</List>

			<List>
				<Price>
					<Type>Display</Type>
					<Content><mba:out value="${ValueObject8.MBranchCode}"/></Content>
					<Style>locateUs_right1</Style>
				</Price>
			</List>
			
			<List>
				<Price>
					<Type>Display</Type>
					<Content>Postal Address : </Content>
					<Style>locateUs_left</Style>
				</Price>
			</List>

			<List>
				<Price>
					<Type>Display</Type>
					<Content><mba:out value="${ValueObject8.MPostalAddress}"/></Content>
					<Style>locateUs_right1</Style>
				</Price>
			</List>
			
			<List>
				<Price>
					<Type>Display</Type>
					<Content>Operating  Time   </Content>
					<Style>locateUs_left</Style>
				</Price>
			</List>			
		</ComboList>
</Combo1>

<OperatingTime border="1">
                  <Type>Table1</Type>
                  <Style>AccountsDisplayTableStyle</Style>
                  <OperatingTimeHeader>
                        <Type>THeader</Type>
                        <Column1>
                              <acc1>
                                    <Type>Display</Type>
                                    <Content>Days  </Content>
                                    <Style>locateUs_left</Style>
                              </acc1>
                        </Column1>
                        <Column2>
                              <acc2>
                                    <Type>Display</Type>
                                    <Content>Lobby Hours</Content>
                                    <Style>locateUs_right1</Style>
                              </acc2>
                        </Column2>
                  </OperatingTimeHeader>
            
                        <OperatingTimeList>
                              <Column1>
                                    <acc1>
                                          <Type>Display</Type>
                                          <Content>Monday :</Content>
                                          <Style>locateUs_left</Style>
                                    </acc1>
                              </Column1>
                              <Column2>
                                    <acc2>
                                          <Type>Display</Type>
                                          <Content><mba:out value="${ValueObject8.MMonOT}"/></Content>
                                          <Style>locateUs_right1</Style>
                                    </acc2>
                              </Column2>
                        </OperatingTimeList>
                              <OperatingTimeList>
                              <Column1>
                                    <acc1>
                                          <Type>Display</Type>
                                          <Content>Tuesday :</Content>
                                          <Style>locateUs_left</Style>
                                    </acc1>
                              </Column1>
                              <Column2>
                                    <acc2>
                                          <Type>Display</Type>
                                          <Content><mba:out value="${ValueObject8.MTueOT}"/></Content>
                                          <Style>locateUs_right1</Style>
                                    </acc2>
                              </Column2>
                        </OperatingTimeList>
                              <OperatingTimeList>
                              <Column1>
                                    <acc1>
                                          <Type>Display</Type>
                                          <Content>Wednesday :</Content>
                                          <Style>locateUs_left</Style>
                                    </acc1>
                              </Column1>
                              <Column2>
                                    <acc2>
                                          <Type>Display</Type>
                                          <Content><mba:out value="${ValueObject8.MWedOT}"/></Content>
                                          <Style>locateUs_right1</Style>
                                    </acc2>
                              </Column2>
                        </OperatingTimeList>
                              <OperatingTimeList>
                              <Column1>
                                    <acc1>
                                          <Type>Display</Type>
                                          <Content>Thursday :</Content>
                                          <Style>locateUs_left</Style>
                                    </acc1>
                              </Column1>
                              <Column2>
                                    <acc2>
                                          <Type>Display</Type>
                                          <Content><mba:out value="${ValueObject8.MThuOT}"/></Content>
                                          <Style>locateUs_right1</Style>
                                    </acc2>
                              </Column2>
                        </OperatingTimeList>
                              <OperatingTimeList>
                              <Column1>
                                    <acc1>
                                          <Type>Display</Type>
                                          <Content>Friday :</Content>
                                          <Style>locateUs_left</Style>
                                    </acc1>
                              </Column1>
                              <Column2>
                                    <acc2>
                                          <Type>Display</Type>
                                          <Content><mba:out value="${ValueObject8.MFriOT}"/></Content>
                                          <Style>locateUs_right1</Style>
                                    </acc2>
                              </Column2>
                        </OperatingTimeList>
                              <OperatingTimeList>
                              <Column1>
                                    <acc1>
                                          <Type>Display</Type>
                                          <Content>Saturday :</Content>
                                          <Style>locateUs_left</Style>
                                    </acc1>
                              </Column1>
                              <Column2>
                                    <acc2>
                                          <Type>Display</Type>
                                          <Content><mba:out value="${ValueObject8.MSatOT}"/></Content>
                                          <Style>locateUs_right1</Style>
                                    </acc2>
                              </Column2>
                        </OperatingTimeList>
                              <OperatingTimeList>
                              <Column1>
                                    <acc1>
                                          <Type>Display</Type>
                                          <Content>Sunday :</Content>
                                          <Style>locateUs_left</Style>
                                    </acc1>
                              </Column1>
                              <Column2>
                                    <acc2>
                                          <Type>Display</Type>
                                          <Content><mba:out value="${ValueObject8.MSunOT}"/></Content>
                                          <Style>locateUs_right1</Style>
                                    </acc2>
                              </Column2>
                        </OperatingTimeList>
            
            </OperatingTime>
            
<Combo1>
		<Type>Combo</Type>
		<Style>ListItem_style4_left_3B</Style>
		<ComboList>
		
		<List>
				<Price>
					<Type>Display</Type>
					<Content>Service Offered : </Content>
					<Style>locateUs_left</Style>
				</Price>
			</List>

			<List>
				<Price>
					<Type>Display</Type>
					<Content><mba:out value="${ValueObject8.MServicesOffered}"/></Content>
					<Style>locateUs_right1</Style>
				</Price>
			</List>
			
			<List>
				<Price>
					<Type>Display</Type>
					<Content><mba:out value="${ValueObject8.MAtmDisclaimerText}"/></Content>
					<Style>locateUs_left</Style>
				</Price>
			</List>
			
            
            </ComboList>
</Combo1>
<Combo1>
		<Type>Combo</Type>
		<Style>ListItem_style4_left_3B</Style>
		<ComboList>
	<List>
		<ViewBranchMap>
			<Type>HyperlinkDisplay</Type>
			<Content>View Map</Content>
			<Style>Column11</Style>
			<URL>AndroidMapViewURL&amp;type=B&amp;position=<mba:out name="branch_map_position" object="cache" /></URL>
		</ViewBranchMap>
	</List>
            </ComboList>
</Combo1>
            
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>

	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
		<Back>
			<Type>Custom</Type>
			<DataTypeName>CustomBack</DataTypeName>
			<Data>
				<BackRqd>Y</BackRqd>
			</Data>
	</Back>
</Android_BranchViewDetails>