<%@ include file="CommonInclude.jsp" %>

<mba:cget var="devices" name="DEVICE_LIST" />
<mba:cget var="R_ACTIVATION" name="R_ACTIVATION" />
<mba:cget var="cdeviceIDX" name="cdeviceIDX" />

<ManageDevices>

	<NavigationHeader>
		<Type>Navigation</Type>
		<Title></Title>
		<ImgSrc>Finacle_Logo.png</ImgSrc>
		<Style></Style>
	</NavigationHeader>

	<LogoutButton>
		<Type>Button</Type>
		<DisplayType>NavigationButton</DisplayType>
		<Alignment>Right</Alignment>
		<Title>Logout</Title>
		<ImgSrc>logout_plain.png</ImgSrc>
		<Target Action="Logout">iPhone_LoginTabRq.xml</Target>
		<Style>10.2.1_LogoutButtonStyle</Style>
	</LogoutButton>

	<BackButton>
		<Type>Button</Type>
		<DisplayType>NavigationButton</DisplayType>
		<Alignment>Left</Alignment>
		<Title>Back</Title>
		<ImgSrc>back.png</ImgSrc>
		<Target Action="Cancel"></Target>
		<Style>10.2.1_LogoutButtonStyle_Back</Style>
	</BackButton>


	<DashBoard_MainHeader>
		<Type>Image</Type>
		<ImgSrc>tobbar_bg.png</ImgSrc>
		<AltText></AltText>
		<Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
	</DashBoard_MainHeader>
    <mba:if test="${R_ACTIVATION != 'Y'}">
   				<mba:favorite/>
			</mba:if>

	<DashBoard_MainHeaderDisplay>
		<Type>Display</Type>
		<Content>Manage Activated Devices</Content>
		<Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
	</DashBoard_MainHeaderDisplay>

	<!--<DashBoard_HelpButton>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value></Value>
		<Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
		<ImgSrc>faq_btn.png</ImgSrc>
		<Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
	</DashBoard_HelpButton>-->
	<mba:Help/>
	<DashBoard_SearchButton>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value></Value>
		<Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
		<ImgSrc>More_icon.png</ImgSrc>
		<Target Action="Submit"></Target>
	</DashBoard_SearchButton>
	
	<ManageDevicesSegment>
		<Type>SegmentControl</Type>
		<SegmentFrame X="10" Y="55" Width="300" Height="35" />
		<TargetFrame X="0" Y="75" Width="320" Height="285" />
		<Style>FMB_10.2.1_TransferSegment</Style>
		<Segments>

			<c:choose>
				<c:when test="${R_ACTIVATION != 'Y' }">

					<Segment>

						<Title>Edit</Title>
						<Selected>1</Selected>

						<SuccessPageForm_GenericView border="0">
							<Type>Table</Type>
							<Style></Style>
							<Mode View="GenericView" X="2" Y="25" Width="400" height="30" />
							<Canvas>
								<Frame X="5" Y="25" Width="390" Height="60" Style="" />
								<Column1>

									<GenericViewBackgroundImage>
										<Type>Image</Type>
										<ImgSrc>invisible_device.png</ImgSrc>
										<AltText>Secure Lock</AltText>
										<Frame X="0" Y="0" Width="310" Height="40" />
										<Style>LockImageStyle</Style>
									</GenericViewBackgroundImage>

									<Device_Name_display>
										<Type>Display</Type>
										<Content>Device Name</Content>
										<Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGrayOne
										</Style>
										<Frame X="55" Y="5" Width="100" Height="27" />
									</Device_Name_display>

									<Device_ID_display>
										<Type>Display</Type>
										<Content>Device ID</Content>
										<Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGrayOne
										</Style>
										<Frame X="175" Y="5" Width="100" Height="27" />
									</Device_ID_display>

								</Column1>
							</Canvas>
						</SuccessPageForm_GenericView>

						<TransactionList_MainTable border="0.1">
							<Type>Table</Type>
							<Style></Style>
							<Mode View="GenericViewInTable" X="6" Y="63" Width="310"
								Height="150" />

							<mba:forEach items="${DEVICE_LIST}" var="device"
								varStatus="position">
								<Rec1>
									<Frame X="0" Y="0" Width="312" Height="38"
										Style="${loop.index % 2 == 0 ? 'FMB_10.2.1_Accounts_TransactionList_TableRowLightGray' : 'FMB_10.2.1_Accounts_TransactionList_TableRowDarkGray'}"
										TargetURL="EditDevice&amp;deviceIDX=${position.index}" />
									<Column1>

										<GenericViewBackgroundImage>
											<Type>Image</Type>
											<c:choose>
												<c:when test="${cdeviceIDX == position.index}">
													<ImgSrc>highlight_device.png</ImgSrc>
												</c:when>
												<c:otherwise>
													<ImgSrc>shade_device.png</ImgSrc>
												</c:otherwise>
											</c:choose>
											<AltText>Secure Lock</AltText>
											<Frame X="10" Y="7" Width="24" Height="24" />
											<Style>LockImageStyle</Style>
										</GenericViewBackgroundImage>

										<Device_Name_display1>
											<Type>Display</Type>
											<Content>
												<mba:out value="${device[1]}" />
											</Content>
											<Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGrayTwo
											</Style>
											<Frame X="55" Y="5" Width="100" Height="27" />
										</Device_Name_display1>

										<Device_ID_display1>
											<Type>Display</Type>
											<Content>
												<mba:out value="${device[2]}" />
											</Content>
											<Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGrayTwo
											</Style>
											<Frame X="175" Y="5" Width="100" Height="27" />
										</Device_ID_display1>

									</Column1>
								</Rec1>
							</mba:forEach>

						</TransactionList_MainTable>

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
				
				<SuccessPageForm_GenericView border="0">
					<Type>Table</Type>
					<Style></Style>
					<Mode View="GenericView" X="2" Y="25" Width="400" height="30" />
					<Canvas>
						<Frame X="5" Y="25" Width="390" Height="60" Style="" />
						<Column1>

							<GenericViewBackgroundImage>
								<Type>Image</Type>
								<ImgSrc>invisible_device.png</ImgSrc>
								<AltText>Secure Lock</AltText>
								<Frame X="0" Y="0" Width="310" Height="40" />
								<Style>LockImageStyle</Style>
							</GenericViewBackgroundImage>

							<Device_Name_display>
								<Type>Display</Type>
								<Content>Device Name</Content>
								<Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGrayOne
								</Style>
								<Frame X="55" Y="5" Width="100" Height="27" />
							</Device_Name_display>

							<Device_ID_display>
								<Type>Display</Type>
								<Content>Device ID</Content>
								<Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGrayOne
								</Style>
								<Frame X="175" Y="5" Width="100" Height="27" />
							</Device_ID_display>

						</Column1>
					</Canvas>
				</SuccessPageForm_GenericView>

				<TransactionList_MainTable border="0.1">
					<Type>Table</Type>
					<Style></Style>
					<Mode View="GenericViewInTable" X="6" Y="63" Width="310"
						Height="150" />

					<mba:forEach items="${DEVICE_LIST}" var="device"
						varStatus="position">
						<Rec1>
							<Frame X="0" Y="0" Width="312" Height="38"
								Style="${loop.index % 2 == 0 ? 'FMB_10.2.1_Accounts_TransactionList_TableRowLightGray' : 'FMB_10.2.1_Accounts_TransactionList_TableRowDarkGray'}"
								TargetURL="DeactivateDevice&amp;deviceIDX=${position.index}" />
							<Column1>

								<GenericViewBackgroundImage>
									<Type>Image</Type>
									<c:choose>
										<c:when test="${cdeviceIDX == position.index}">
											<ImgSrc>highlight_device.png</ImgSrc>
										</c:when>
										<c:otherwise>
											<ImgSrc>shade_device.png</ImgSrc>
										</c:otherwise>
									</c:choose>
									<AltText>Secure Lock</AltText>
									<Frame X="10" Y="7" Width="24" Height="24" />
									<Style>LockImageStyle</Style>
								</GenericViewBackgroundImage>

								<Device_Name_display1>
									<Type>Display</Type>
									<Content>
										<mba:out value="${device[1]}" />
									</Content>
									<Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGrayTwo
									</Style>
									<Frame X="55" Y="5" Width="100" Height="27" />
								</Device_Name_display1>

								<Device_ID_display1>
									<Type>Display</Type>
									<Content>
										<mba:out value="${device[2]}" />
									</Content>
									<Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGrayTwo
									</Style>
									<Frame X="175" Y="5" Width="100" Height="27" />
								</Device_ID_display1>

							</Column1>
						</Rec1>
					</mba:forEach>

				</TransactionList_MainTable>
				
			</Segment>

		</Segments>

	</ManageDevicesSegment>

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />

</ManageDevices>