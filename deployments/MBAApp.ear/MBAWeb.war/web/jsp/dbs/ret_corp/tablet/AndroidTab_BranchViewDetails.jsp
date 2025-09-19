<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_BranchViewDetails"
	layout="vertical" bgimagesrc="fb_login_bg.png" >

	<mba:set value="${IS_LOGIN}" var="loginstatus" scope="session"></mba:set>   
	<mba:choose>
    	<mba:when test="${loginstatus eq 'Y'}">
     		<%@include file="AndroidTab_Header.jsp" %>	
     	</mba:when>
     	<mba:otherwise>
			<%@include file="AndroidTab_HeaderNonLoggedin.jsp" %>	
		</mba:otherwise>
	</mba:choose>

	<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0">
		<mba:choose>
	     	<mba:when test="${loginstatus eq 'Y'}">
	     		<%@include file="AndroidTab_QuickLinks.jsp" %>
	     	</mba:when>
	     	<mba:otherwise>
				<%@include file="AndroidTab_NonLoggedinQuicklink.jsp" %>	
			</mba:otherwise>
		</mba:choose>
		
		<!-- Right Panel Top -->
		<Panel id="Locate_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">
			<Panel id="Locate_PNL_Upper" styleclass="Locate_PNL_Upper" layout="horizontal" sepspacing="0">
				<Panel id="OpenHeading" styleclass="Locate_OpenHeading" sepspacing="0" layout="vertical" >
					<Panel id="Locate_Tab_Panel" styleclass="Locate_Tab_Panel" layout="horizontal" sepspacing="0">
						<mba:choose>
	             			<mba:when test="${ZIPCODE_REGION_REQUESTID eq 'NEARBY_REQUEST'}">
								<Button id="NearButton" name="NearButton" anchor="AndroidTab_NearATM"
									styleclass="ButtonPaneLBTN_Style11" type="button">
										<mba:message key="Locate.NearBy"/>
								</Button>
							</mba:when>
							<mba:otherwise>
		                    	<Button id="NearButton" name="NearButton" anchor="AndroidTab_NearATM"
									styleclass="ButtonPaneLBTN_Style1" type="button">
										<mba:message key="Locate.NearBy"/>
								</Button>
	                        </mba:otherwise>
						</mba:choose>
						<mba:choose>
							<mba:when test="${ZIPCODE_REGION_REQUESTID eq 'ZIP_CODE_REQUEST'}">
								<Button id="ZipButton" name="ZipButton" type="submit"
									styleclass="ButtonPaneLBTN_Style21">
										<mba:message key="Locate.Zipcode"/>
								</Button>
							</mba:when>
							<mba:otherwise>
								<Button id="ZipButton" name="ZipButton" type="submit"
									styleclass="ButtonPaneLBTN_Style2">
										<mba:message key="Locate.Zipcode"/>
								</Button>
							</mba:otherwise>
						</mba:choose>
						<mba:choose>
							<mba:when test="${ZIPCODE_REGION_REQUESTID eq 'REGION_REQUEST'}">				
								<Button id="ButtonRegion" name="ButtonRegion" type="submit" 
									styleclass="ButtonPaneLBTN_Style31" >
										<mba:message key="Locate.Region"/>
								</Button>
							</mba:when>
							<mba:otherwise>
								<Button id="ButtonRegion"  name="ButtonRegion" type="submit"
									styleclass="ButtonPaneLBTN_Style3">	
									<mba:message key="Locate.Region"/>
								</Button>
						</mba:otherwise>
						</mba:choose>
						<!--  <Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
							styleclass="LocateBlue_Image" />  -->
					</Panel>
					<!-- <Panel id="Locate_LocationValue_Panel" styleclass="Locate_Tab_Panel" sepspacing="0"> -->
					<Panel id="Locate_LocationValue_Panel" styleclass="Locate_Tab_Panel" layout="horizontal" sepspacing="0">
						<mba:choose>
	             			<mba:when test="${ZIPCODE_REGION_REQUESTID eq 'NEARBY_REQUEST'}">
	             				<Label id="from" styleclass="locate_main_label" >
									<mba:message key="Locate.CurrentLocation"/>
								</Label>
								<Label id="from" styleclass="locate_main_label" >
									${CURRENT_LOCATION}				
								</Label>
							</mba:when>
						</mba:choose>	
						<mba:choose>
							<mba:when test="${ZIPCODE_REGION_REQUESTID eq 'ZIP_CODE_REQUEST'}">
								<Label id="from" styleclass="locate_main_label" >
									<mba:message key="Locate.Zipcode"/> : 									
								</Label>
								<Label id="from" styleclass="locate_main_label" >
									<mba:out  name="TextZip" object="cache" />			
								</Label>									
							</mba:when>
						</mba:choose>
						<mba:choose>
							<mba:when test="${ZIPCODE_REGION_REQUESTID eq 'REGION_REQUEST'}">
								<Label id="from" styleclass="locate_main_label" >
									<mba:message key="Locate.Region"/> : 
								</Label>			
								<Label id="location" styleclass="locate_main_label"  >
									<mba:out value="${ValueObject8.MPostalAddress}"/>  
								</Label>
							</mba:when>
						</mba:choose>
					</Panel>
				</Panel>
				<Panel id="help" styleclass="Locator_Help">
					<mba:Help/>
				</Panel>
			</Panel>
			<Panel id="Locate_PNL_Bottom" layout="horizontal" styleclass="Locate_PNL_Bottom" sepspacing="0">
				<Panel id="Locate_Map_Panel_BranchDetails" styleclass="Locate_Map_Panel_BranchDetails" sepspacing="0">
					<Map id="MyMap" styleclass="Map_Pnl_Search">
						<mba:set var="atm" value="${ValueObject8}"></mba:set>
							<Poi>
								<Item id="Advisor1" latitude="${atm.MLatitude}" longitude="${atm.MLongitude}"  imagesrc="${atm.mImageName}" >
									<Msg><mba:out value="${atm.MBankName}"/><mba:out value="${atm.MArea}"/><mba:out value="${atm.MCity}"/></Msg>
								</Item>
						</Poi>
					</Map>
				</Panel>
				<Panel id="BranchATMDetailsPanel" styleclass="Locate_Map_rightPanel" layout="vertical" sepspacing="0" hscrollable="true" vscrollable="true">
						<Panel layout="vertical" styleclass="Branch_Address_Panel">
							<Panel layout="horizontal" styleclass="Locate_BranchAddress_Panel" 
							sepspacing="0">
								<mba:choose>
									<mba:when test="${ZIPCODE_REGION_REQUESTID eq 'NEARBY_REQUEST'}">
										<Label styleclass="Locate_BranchAddress_Label">
											<mba:out value="${ValueObject8.MType}"/>, <mba:out value="${locate_Distance_label}"/>		
										</Label>
									</mba:when>
									<mba:otherwise>
										<Label styleclass="Locate_BranchAddress_Label">
											<mba:out value="${ValueObject8.MType}"/>		
										</Label>
									</mba:otherwise>
								</mba:choose>
							</Panel>
							<Panel layout="horizontal" styleclass="Locate_BranchAddress_Panel" 
							sepspacing="0">
								<Label styleclass="Locate_BranchAddress_Label">
									<mba:out value="${ValueObject8.MPostalAddress}"/>
								</Label>
							</Panel>
						</Panel>
						<Panel layout="horizontal" styleclass="Locate_button_Panel" sepspacing="0">
							<Button id="ContactNumber_Button" name="ContactNumber_Button"  type="button" value="${ValueObject8.mContactNumber}"
								styleclass="ContactNumber_Button" bgimagesrc="secondary_action_grey.png">
									<mba:out value="${ValueObject8.mContactNumber}"/>
							</Button>
						</Panel>
						<Panel layout="horizontal"  styleclass="Locate_horz_Panel1"   
							sepspacing="0">
							<Label styleclass="Locate_brach_label">
								<mba:message key="Locate.BranchName"/>
							</Label>
							<Label styleclass="Locate_brach_label1"><mba:out value="${ValueObject8.MBranchName}"/></Label>
						</Panel>
		
						<Panel layout="horizontal" styleclass="Locate_horz_Panel1" 
							sepspacing="0">
							<Label styleclass="Locate_brach_label"
								><mba:message key="Locate.BranchCode"/></Label>
							<Label styleclass="Locate_brach_label1"><mba:out value="${ValueObject8.MBranchCode}"/></Label>
						</Panel>
		
						<Panel layout="horizontal" styleclass="Locate_horz_Panel1" 
							sepspacing="0">
							<Label styleclass="Locate_brach_label"
								><mba:message key="Locate.Postal"/></Label>
							<Label styleclass="Locate_brach_label1"><mba:out value="${ValueObject8.MPostalAddress}"/></Label>
						</Panel>
		
						<Panel layout="horizontal" styleclass="Locate_horz_Panel1" 
							sepspacing="0">
							<Label styleclass="Locate_brach_label"
								><mba:message key="Locate.Service"/></Label>
							<Label styleclass="Locate_brach_label1"><mba:out value="${ValueObject8.MServicesOffered}"/></Label>
						</Panel>
						
						<Panel layout="horizontal" styleclass="Locate_button_Panel" 
							sepspacing="0">
							<Label styleclass="Locate_brach_label"
								><mba:message key="Locate.Email"/></Label>
							<Button id="Email_Button" name="Email_Button" type="button" value="${ValueObject8.mEmail}"
								styleclass="Email_Button" bgimagesrc="secondary_action_grey.png">
									<mba:out value="${ValueObject8.mEmail}"/>
							</Button>
						</Panel>						
						
						<Panel layout="horizontal" styleclass="Locate_horz_Panel_Direction" 
							sepspacing="0">
							<Button id="DirectionsButton" name="DirectionsButton" type="button" value="${ValueObject8.MLatitude}-${ValueObject8.MLongitude}"
								styleclass="DirectionsButton" bgimagesrc="secondary_action_grey.png">
									<mba:message key="Locate.Directions"/>
							</Button>
						</Panel>
		
						<Panel layout="horizontal" styleclass="Locate_horz_Panel1" 
							sepspacing="0">
							<Label  styleclass="Locate_brach_label"><mba:message key="Locate.Operating"/></Label>
						</Panel>
						<Panel layout="vertical" styleclass="Locate_brach_detail" sepspacing="0">
							<Table id="miniStatementTable" rowheight="48" styleclass="Locate_brach_detail1">
		
								<tHeader styleclass="AcopminiStmt_TBL_tHeader">
									<Label id="HeaderLabel112" styleclass="Locate_tHeaderLblFirst">
										<mba:message key="Locate.Days" />
									</Label>
									<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
										<mba:message key="Locate.Lobbies" />
									</Label>
								</tHeader>
								
								<tRow styleclass="Locate_brach_detail2">
									<Label id="HeaderLabel112" styleclass="Locate_tRowLblFirst">
										<mba:message key="Locate.Monday" />
									</Label>
									<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl">
										<mba:out value="${ValueObject8.MMonOT}" />
									</Label>
								</tRow>
							
								<tRow styleclass="Locate_brach_detail2">
									<Label id="HeaderLabel112" styleclass="Locate_tRowLblFirst">
										<mba:message key="Locate.Tuesday" />
									</Label>
									<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl">
										<mba:out value="${ValueObject8.MTueOT}" />
									</Label>
								</tRow>
								
								<tRow styleclass="Locate_brach_detail2">
									<Label id="HeaderLabel112" styleclass="Locate_tRowLblFirst">
										<mba:message key="Locate.Wednesday" />
									</Label>
									<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl">
										<mba:out value="${ValueObject8.MWedOT}" />
									</Label>
								</tRow>
								
								<tRow styleclass="Locate_brach_detail2">
									<Label id="HeaderLabel112" styleclass="Locate_tRowLblFirst">
										<mba:message key="Locate.Thursday" />
									</Label>
									<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl">
										<mba:out value="${ValueObject8.MThuOT}" />
									</Label>
								</tRow>
								
								<tRow styleclass="Locate_brach_detail2">
									<Label id="HeaderLabel112" styleclass="Locate_tRowLblFirst">
										<mba:message key="Locate.Friday" />
									</Label>
									<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl">
										<mba:out value="${ValueObject8.MFriOT}" />
									</Label>
								</tRow>
							
								<tRow styleclass="Locate_brach_detail2">
									<Label id="HeaderLabel112" styleclass="Locate_tRowLblFirst">
										<mba:message key="Locate.Saturday" />
									</Label>
									<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl">
										<mba:out value="${ValueObject8.MSatOT}" />
									</Label>
								</tRow>
								
								<tRow styleclass="Locate_brach_detail2">
									<Label id="HeaderLabel112" styleclass="Locate_tRowLblFirst">
										<mba:message key="Locate.Sunday" />
									</Label>
									<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl">
										<mba:out value="${ValueObject8.MSunOT}" />
									</Label>
								</tRow>
							
							</Table>
						</Panel>
				</Panel>
			</Panel>
		</Panel>
	</Panel>

	<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_BranchViewDetails" hidden="1" />
	<Input type="text" id="CLICKED" name="CLICKED" value="LOCATEUS" hidden="1" /> 
	<Input type="text" id="LOCATE_CLICKED" name="LOCATE_CLICKED" value="LOCATEUS" hidden="1" /> 
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>

</Viewcontainer>
