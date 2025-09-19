<%@ include file="CommonInclude.jsp" %>
<Android_BillsList>
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Bill Payments</Name>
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

			<Himg1>More_icon.png</Himg1>
			<Hlink1>NoPageLink</Hlink1>
			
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
				<Title>Pending Bills</Title>
				<Selected>1</Selected>
				<mba:set var="status" value="WTA"></mba:set>
				<mba:set var="noOfBills" value="0"></mba:set>
				<ListViews>					
								<Type>ListView</Type>
					<Style>MainListStyle</Style>
						<List>  
				<mba:forEach items="${ValueObject2}" var="bill">
				
				
				<mba:choose>
				<mba:when test="${bill.status eq status}">
				<mba:set var="noOfBills" value="${noOfBills+1}"></mba:set>
					<ListItem1>
							<ListContent>
								<Combo1>
									<Type>Combo</Type>
									<Style>ListItem_style1</Style>
									<ComboList>
										<List>
											<Image1>
												<Type>Image</Type>
												<ImgSrc>bill.png</ImgSrc>
												<AltText>Image</AltText>
												<DisplayStyle>IMG</DisplayStyle>
												<Style>ListItemImageStyle_left</Style>
											</Image1>
										</List>
										<List>
											<Combo1>
												<Type>Combo</Type>
												<Style>ListItem_style4_right</Style>
												<ComboList>
													<List>
														<Price>
															<Type>Display</Type>
															<Content><mba:out value="${bill.beneficiaryName}"/></Content>
															<Style>ListItemTextStyleLeft</Style>
														</Price>
													</List>
												</ComboList>
											</Combo1>
										</List>
										<List>
											<Combo1>
												<Type>Combo</Type>
												<Style>ListItem_style4_right</Style>
												<ComboList>
													<List>
														<Price>
															<Type>Display</Type>
															<Content><mba:out value="${bill.amount}"/></Content>
															<Style>ListItemTextStyleRight</Style>
														</Price>
													</List>
													<List>
														<Price>
															<Type>Display</Type>
															<Content>Due Date:<mba:out value="${bill.dueDate}"/></Content>
															<Style>ListItemTextStyleRight1</Style>
														</Price>
													</List>
												</ComboList>
											</Combo1>
										</List>

									
									</ComboList>
								</Combo1>
							</ListContent>
							<TargetUrl>Android_PendingBillDetailsUrlRq&amp;BillId=<mba:out value="${bill.billId}"/></TargetUrl>
						</ListItem1>
				</mba:when>
				</mba:choose>
				</mba:forEach>
		</List>
		</ListViews>
				<mba:choose>
				<mba:when test="${noOfBills eq 0}">
				<LineBreak>
				<Type>LineBreak</Type>
				</LineBreak>
				<Display>
			<Type>CenterDisplay</Type>
			<Content>No Pending Bills</Content>
		</Display>
		</mba:when>
				</mba:choose>
				
			</Segment>

			<Segment>
				<Title>Rejected Bills</Title>
				<Selected>2</Selected>
				<mba:set var="status" value="BRJ"></mba:set>
				<mba:set var="noOfBills" value="0"></mba:set>
				<ListViews><!-- 1024 recon -->
									<Type>ListView</Type>
					<Style>MainListStyle</Style>
					<List> 
				<mba:forEach items="${ValueObject2}" var="bill">
				 <mba:choose>
				<mba:when test="${bill.status eq status}">
				<mba:set var="noOfBills" value="${noOfBills+1}"></mba:set>
					<ListItem1>
							<ListContent>
								<Combo1>
									<Type>Combo</Type>
									<Style>ListItem_style1</Style>
									<ComboList>
										<List>
											<Image1>
												<Type>Image</Type>
												<ImgSrc>bill.png</ImgSrc>
												<AltText>Image</AltText>
												<DisplayStyle>IMG</DisplayStyle>
												<Style>ListItemImageStyle_left</Style>
											</Image1>
										</List>
										<List>
											<Combo1>
												<Type>Combo</Type>
												<Style>ListItem_style4_right</Style>
												<ComboList>
													<List>
														<Price>
															<Type>Display</Type>
															<Content><mba:out value="${bill.beneficiaryName}"/></Content>
															<Style>ListItemTextStyleLeft</Style>
														</Price>
													</List>
													</ComboList>
											</Combo1>
										</List>
										<List>
											<Combo1>
												<Type>Combo</Type>
												<Style>ListItem_style4_right</Style>
												<ComboList>
													<List>
														<Price>
															<Type>Display</Type>
															<Content><mba:out value="${bill.amount}"/></Content>
															<Style>ListItemTextStyleRight</Style>
														</Price>
													</List>
													<List>
														<Price>
															<Type>Display</Type>
															<Content>Due Date:<mba:out value="${bill.dueDate}"/></Content>
															<Style>ListItemTextStyleRight1</Style>
														</Price>
													</List>
												</ComboList>
											</Combo1>
										</List>

									
									</ComboList>
								</Combo1>
							</ListContent>
							<TargetUrl>Android_RejectedBillDetailsUrlRq&amp;BillId=<mba:out value="${bill.billId}"/></TargetUrl>
						</ListItem1>
				</mba:when>
				</mba:choose>
		</mba:forEach>
		</List>
		</ListViews>
				<mba:choose>
				<mba:when test="${noOfBills eq 0}">
				<LineBreak>
				<Type>LineBreak</Type>
				</LineBreak>
				<Display>
			<Type>CenterDisplay</Type>
			<Content>No Rejected Bills</Content>
		</Display>
		</mba:when>
				</mba:choose>
				<!--  Rejected Bill Segment Ends Here -->
			</Segment>

		</Segments>
	</SegmentTag>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	<Back>
               <Type>Custom</Type>
				<DataTypeName>CustomBack</DataTypeName>
              <Data>
                        <BackRqd>Y</BackRqd>
              </Data>        
    </Back>
</Android_BillsList>