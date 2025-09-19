<%@ include file="CommonInclude.jsp" %>

<mba:cget var="devices" name="DEVICE_LIST" />
<mba:cget var="R_ACTIVATION" name="R_ACTIVATION" />
<mba:cget var="cdeviceIDX" name="cdeviceIDX" />

<ManageDevices>

	<%@ include file="CommonHeader.jsp" %>

	<!-- HEADER -->
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>

			<List>
				<__BACK__>
					<Type>Button</Type>
					<Value>Back</Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
			</List>

			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Manage Activated Devices</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<List>
				<LogOut>
					<Type>Button</Type>
					<Value>Logout</Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style></Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>
			</List>

			<List>
				<__HOME__>
					<Type>Button</Type>
					<Value>Home</Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style></Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__HOME__>
			</List>
			 <mba:if test="${R_ACTIVATION != 'Y'}">
							<mba:favorite/>
			</mba:if>
			<mba:Help />

		</ComboList>
	</Combo1>
	<!-- HEADER! -->

	<lb>
		<Type>LineBreak</Type>
	</lb>
	
				
	<ManageDevicesTable cellspacing='0' cellpadding='3px'>
		<Type>Table</Type>
		<Style>AccountsDisplayTableStyle</Style>
		<MDHD>
			<Type>THeader</Type>
			<Column1>
				<rowdata11>
					<Type>Display</Type>
					<Content></Content>
					<Style></Style>
				</rowdata11>
			</Column1>
			<Column1>
				<rowdata11>
					<Type>Display</Type>
					<Content>Device Name</Content>
					<Style>tableAmount</Style>
				</rowdata11>
			</Column1>
			<Column1>
				<rowdata11>
					<Type>Display</Type>
					<Content>ID</Content>
					<Style>tableAmount</Style>
				</rowdata11>
			</Column1>
			
			<c:choose>
				<c:when test="${R_ACTIVATION != 'Y' }">
					<ColumnE>
						<rowdata11>
							<Type>Display</Type>
							<Content>Edit</Content>
							<Style>tableAmount</Style>
						</rowdata11>
					</ColumnE>
				</c:when>
			</c:choose>
			
			<ColumnD>
				<rowdata11>
					<Type>Display</Type>
					<Content>Deactivate</Content>
					<Style>tableAmount</Style>
				</rowdata11>
			</ColumnD>
		</MDHD>

		<!-- <LineBreak1> <Type>LineBreak</Type> </LineBreak1> -->
		<mba:forEach items="${DEVICE_LIST}" var="device"
			varStatus="position">
			<MDRow>
				<Style>${position.index % 2 == 0 ? '': 'displayAlt'}</Style>
				<Column1>
					<rowdata1>
						<Type>Image</Type>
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
					</rowdata1>
				</Column1>
				<Column2>
					<rowdata1>
						<Type>Display</Type>
						<Content>
							<mba:out value="${device[1]}" />
						</Content>
						<Style>tableAmount</Style>
					</rowdata1>
				</Column2>
				<Column3>
					<rowdata1>
						<Type>Display</Type>
						<Content>
							<mba:out value="${device[2]}" />
						</Content>
						<Style>tableAmount</Style>
					</rowdata1>
				</Column3>
				<!-- links -->
				<c:choose>
					<c:when test="${R_ACTIVATION != 'Y' }">
					
						<Column4>
							<rowdataE>
								<Type>HyperlinkDisplay</Type>
								<Content>
									Edit
								</Content>
								<Style>tableAmount</Style>
								<URL>
									EditDevice&amp;deviceIDX=<mba:out value="${position.index}" />
								</URL>
							</rowdataE>
						</Column4>
						
					</c:when>
				</c:choose>
				
				<Column5>
					<rowdata1>
						<Type>HyperlinkDisplay</Type>
						<Content>
							Deactivate
						</Content>
						<Style>tableAmount</Style>
						<URL>
							DeactivateDevice&amp;deviceIDX=<mba:out value="${position.index}" />
						</URL>
					</rowdata1>
				</Column5>
				<!-- links! -->
			</MDRow>
		</mba:forEach>
	</ManageDevicesTable>
<helpPage>
	      <Type>HiddenDisplay</Type>
	      <Content>ManageDevices</Content>
	     </helpPage>
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />

</ManageDevices>
