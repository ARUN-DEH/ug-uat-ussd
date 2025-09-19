<%@ include file="CommonInclude.jsp" %>

<mba:cget var="devices" name="DEVICE_LIST" />
<mba:cget var="R_ACTIVATION" name="R_ACTIVATION" />
<mba:cget var="cdeviceIDX" name="cdeviceIDX" />

<ManageDevices>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Manage Activated Devices</Name>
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
			<mba:if test="${R_ACTIVATION != 'Y'}">
				<mba:favorite/>
			</mba:if>

			<mba:Help />

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>



	<SegmentTag>
		<Type>SegmentControl</Type>
		<Style>FBretsegment</Style>
		<PageLevel>0</PageLevel>
		<Segments>

			<c:choose>
				<c:when test="${R_ACTIVATION != 'Y' }">
					<Segment>
						<Title>Edit</Title>
						<Selected>1</Selected>
						
						<DivDataType>
							<Type>DIVStart</Type>
							<Style>fbSearchTransactiondiv2</Style>
							<Value>DivDataType</Value>
						</DivDataType>
						
						<Combo1>
							<Type>Combo</Type>
							<Style>Jan_TableHead</Style>
							<ComboList>
								<List>
									<xxxx>
										<Display>
											<Type>Image</Type>
											<ImgSrc>invisible_device.png</ImgSrc> 
										</Display>
									</xxxx>
								</List>
								<List>
									<xxxx>
										<Display>
											<Type>Display</Type>
											<Content>Device Name</Content>
											<Style>fbCR_DR</Style>
										</Display>
									</xxxx>
								</List>
								<List>
									<xxxx>
										<Display>
											<Type>Display</Type>
											<Content>Device ID</Content>
											<Style>fbCR_DR</Style>
										</Display>
									</xxxx>
								</List>
								
							</ComboList>
						</Combo1>
<!-- 
						<LineBreak1>
							<Type>LineBreak</Type>
						</LineBreak1>
 -->
						<mba:forEach items="${DEVICE_LIST}" var="device"
							varStatus="position">
							<Combo1>
								<Type>Combo</Type>
								<!-- <Style>combo1Style_Act</Style> -->
								<!-- <Style>FBMail_RowStyle</Style> -->
								<Style>${position.index % 2 == 0 ? 'FBRetailLocateWhite' : 'FBRetailLocateGreydisp_last'}</Style>
								
								<ComboList>

									<List>
										<xxxx>
												<Type>ImageLink</Type>
												<c:choose>
												<c:when test="${cdeviceIDX == position.index}">
													<ImgSrc>highlight_device.png</ImgSrc> 
												</c:when>
												<c:otherwise>
													<ImgSrc>shade_device.png</ImgSrc> 
												</c:otherwise>
												</c:choose>
												<AltText>Image</AltText>
												<DisplayStyle>IMG</DisplayStyle>
												<!-- <Style>Actext11_MD</Style> -->
												<URL>
													EditDevice&amp;deviceIDX=<mba:out value="${position.index}" />
												</URL>
										</xxxx>
									</List>
													
									<List>
										<xxxx>
											<Type>HyperlinkDisplay</Type>
											<Content>
												<mba:out value="${device[1]}" />
											</Content>
											<Style>fbCR_DR</Style>
											<!-- <Style>Actext11_MD</Style> -->
											<URL>
												EditDevice&amp;deviceIDX=<mba:out value="${position.index}" />
											</URL>
										</xxxx>
									</List>

									<List>
										<xxxx>
											<Type>HyperlinkDisplay</Type>
											<Content>
													<mba:out value="${device[2]}" />
											</Content>
											<Style>fbCR_DR</Style>
											<!-- <Style>Actext11_MD</Style> -->
											<URL>
												EditDevice&amp;deviceIDX=<mba:out value="${position.index}" />
											</URL>
										</xxxx>
									</List>
									
									
								</ComboList>
							</Combo1>
						</mba:forEach>

						<DivDataType>
							<Type>DIVEnd</Type>
							<Value>DivDataType</Value>
						</DivDataType>

					</Segment>
				</c:when>
			</c:choose>

			<Segment>
				<Title>Deactivate</Title>
				<Selected>
					<c:choose>
						<c:when test="${R_ACTIVATION != 'Y' }">
							<mba:out value="2" />
						</c:when>
						<c:otherwise>
							<mba:out value="1" />
						</c:otherwise>
					</c:choose>
				</Selected>

				<DivDataType>
					<Type>DIVStart</Type>
					<Style>fbSearchTransactiondiv2</Style>
					<Value>DivDataType</Value>
				</DivDataType>


				<Combo1>
					<Type>Combo</Type>
					<Style>Jan_TableHead</Style>
					<ComboList>
						<List>
							<xxxx>
								<Display>
									<Type>Image</Type>
									<ImgSrc>invisible_device.png</ImgSrc> 
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content>Device Name</Content>
									<Style>fbCR_DR</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content>Device ID</Content>
									<Style>fbCR_DR</Style>
								</Display>
							</xxxx>
						</List>
						
					</ComboList>
				</Combo1>
<!-- 
				<LineBreak1>
					<Type>LineBreak</Type>
				</LineBreak1>
 -->
				<mba:forEach items="${DEVICE_LIST}" var="device"
					varStatus="position">
					
					<Combo1>
						<Type>Combo</Type>
						<!-- <Style>combo1Style_Act</Style> -->
						<!-- <Style>FBMail_RowStyle</Style> -->
						<Style>${position.index % 2 == 0 ? 'FBRetailLocateWhite' : 'FBRetailLocateGreydisp_last'}</Style>
						<ComboList>
							<List>
								<xxxx>
									<Type>ImageLink</Type>
									<c:choose>
									<c:when test="${cdeviceIDX == position.index}">
										<ImgSrc>highlight_device.png</ImgSrc> 
									</c:when>
									<c:otherwise>
										<ImgSrc>shade_device.png</ImgSrc> 
									</c:otherwise>
									</c:choose>
									<AltText>Image</AltText>
									<DisplayStyle>IMG</DisplayStyle>
									<!-- <Style>Actext11_MD</Style> -->
									<URL>
										DeactivateDevice&amp;deviceIDX=<mba:out value="${position.index}" />
									</URL>
								</xxxx>
							</List>
							
							<List>
								<xxxx>
									<Type>HyperlinkDisplay</Type>
									<Content>
										<mba:out value="${device[1]}" />
									</Content>
									<Style>fbCR_DR</Style>
									<URL>DeactivateDevice&amp;deviceIDX=<mba:out value="${position.index}" />
									</URL>
								</xxxx>
							</List>
							<List>
								<xxxx>
									<Type>HyperlinkDisplay</Type>
									<Content>
										<mba:out value="${device[2]}" />
									</Content>
									<Style>fbCR_DR</Style>
									<URL>DeactivateDevice&amp;deviceIDX=<mba:out value="${position.index}" />
									</URL>
								</xxxx>
							</List>
							
						</ComboList>
					</Combo1>
					
				</mba:forEach>

				<DivDataType>
					<Type>DIVEnd</Type>
					<Value>DivDataType</Value>
				</DivDataType>

			</Segment>

		</Segments>
	</SegmentTag>

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>

	<mba:mbparam />
	<Back>
		<Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
		<Data>
			<BackRqd>Y</BackRqd>
		</Data>
	</Back>
</ManageDevices>
