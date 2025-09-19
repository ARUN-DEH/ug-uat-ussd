<%@ include file="CommonInclude.jsp" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="cfn" %>
<Viewcontainer id="AndroidTab_ATM" layout="vertical"
	bgimagesrc="fb_login_bg.png">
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
						<Button id="NearButton" name="NearButton" anchor="AndroidTab_NearATM"
							styleclass="ButtonPaneLBTN_Style1" type="button">
							<mba:message key="Locate.NearBy"/>
						</Button>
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
							styleclass="LocateBlue_Image" /> -->
					</Panel>
					<!-- <Panel id="Locate_LocationValue_Panel" styleclass="Locate_Tab_Panel" sepspacing="0"> -->
					<Panel id="Locate_LocationValue_Panel" styleclass="Locate_Tab_Panel" layout="horizontal" sepspacing="0">	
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
									<mba:out value="${DropDownArea}"/>, <mba:out value="${city}"/>, <mba:out value="${state}"/>, <mba:out value="${country}"/>  
								</Label>
							</mba:when>
						</mba:choose>
					</Panel>
				</Panel>
				<Panel id="help" styleclass="Locator_Help">
					<mba:Help/>
				</Panel>
			</Panel>
			<Panel id="Locate_PNL_Bottom" layout="horizontal" sepspacing="0">
				<Panel id="Locate_update_Flow" styleclass="Locate_OpenHeading" sepspacing="0" layout="vertical" >
					<Panel id="Locate_LocatorType_Panel" bgimagesrc="secondary_action_grey.png" layout="horizontal" styleclass="Locate_LocatorType_Panel" sepspacing="0">
						<mba:forEach items="${LOCATOR_TYPE}" var="locatorTypes" varStatus="index">
							<mba:choose>
             					<mba:when test="${index.index ne '0'}">
									<Image id="Locator_Seperator" styleclass="Locator_Seperator" imagesrc="seperator.png" umeenabled="false"/>
								</mba:when>
							</mba:choose>
							<Image id="Locator_Type_Icon" styleclass="Locator_Type_Icon" imagesrc="${LOCATOR_TYPE_IMAGE[index.index]}" umeenabled="false"/>
							<Label id="Locator_Type_Label" styleclass="locate_main_label"  >
								<mba:out value="${locatorTypes}"/>  
							</Label>
							<Input id="Locator_Type_CheckBox${index.index}" name="Locator_Type_CheckBox${index.index}" type="checkbox" styleclass="locate_main_label" checked="${LOCATOR_TYPE_VALUE[index.index]}" value="${locatorTypes}"/>
						</mba:forEach>
						<mba:choose>
							<mba:when test="${ZIPCODE_REGION_REQUESTID eq 'ZIP_CODE_REQUEST'}">
								<Button id="NearZipSearchAgain" name="NearZipSearchAgain" type="submit" value="Login"
									 styleclass="Locate_BlueButton_Small" bgimagesrc="secondary_action_grey.png">
										<mba:message key="Locate.ButtonSearchAgain"/>
								</Button>
							</mba:when>
						</mba:choose>
						<mba:choose>
							<mba:when test="${ZIPCODE_REGION_REQUESTID eq 'REGION_REQUEST'}">
								<Button id="NearRegionSearchAgain" name="NearRegionSearchAgain" type="submit" value="Login"
									 styleclass="Locate_BlueButton_Small" bgimagesrc="secondary_action_grey.png">
										<mba:message key="Locate.ButtonSearchAgain"/>
								</Button>		
							</mba:when>
						</mba:choose>
					</Panel>
					<Panel id="Locate_Map_Panel" styleclass="Locate_Map_Panel" sepspacing="0">
						<Map id="Map_Panel" styleclass="Map_Pnl_Search" >
							<Poi>
								<mba:forEach items="${ATM_BRANCH_LIST}" var="atmlist" varStatus="index">
									<mba:forEach items="${atmlist}" var="atmdetails" varStatus="position2">
										<Item id="Advisor1" latitude="${atmdetails.MLatitude}" longitude="${atmdetails.MLongitude}"  imagesrc="${atmdetails.mImageName}">
											<Msg><mba:out value="${atmdetails.MBankName}"/>,<mba:out value="${atmdetails.MArea}"/>,<mba:out value="${atmdetails.MCity}"/></Msg>
										</Item>
									</mba:forEach>
								</mba:forEach>
							</Poi>
						</Map>
					</Panel>
				</Panel>
				<Panel id="BranchATMPanel" vscrollable="true" styleclass="Locate_Map_rightPanel" layout="vertical" sepspacing="0">
					<mba:set var="noOfATMs" value="0"></mba:set>
					<mba:forEach items="${ATM_BRANCH_LIST}" var="atmlist" varStatus="position1">
						<mba:set var="noOfATMs" value="${noOfATMs+1}"></mba:set>
						<mba:set var="atmInfo" value="${atmlist[0]}"></mba:set>
						<Panel id="ATMlist" styleclass="Locate_right_Panel_header" layout="horizontal" sepspacing="0" > 
							<Image id="Locator_Type_Icon" styleclass="Locator_Type_Icon" imagesrc="${LOCATOR_TYPE_PANEL_IMAGE[position1.index]}" umeenabled="false"/>
							<Label id="BranchATM_Header" styleclass="BranchATM_Header"><mba:out value="${atmInfo.MType}"/></Label>														
						</Panel>
						<mba:forEach items="${atmlist}" var="atmdetails" varStatus="position2">
							<Panel id="ATMBranchlist_Panel" styleclass="ATMBranchlist_Panel" layout="vertical" sepspacing="0" >
								<Panel id="ATMBranchlist_DetailsPanel" styleclass="ATMBranchlist_DetailsPanel" layout="horizontal" sepspacing="0" >
									<Panel id="ATMBranchlist_DetailsArea_Panel" styleclass="ATMBranchlist_DetailsArea_Panel" layout="vertical" sepspacing="0">
										<Label styleclass="locate_main_label"><mba:out value="${atmdetails.MArea}"/>,<mba:out value="${atmdetails.MCity}"/></Label>
										<Label styleclass="locate_main_label"><mba:out value="${atmdetails.MState}"/>,<mba:out value="${atmdetails.MZipCode}"/></Label>
										<!--  <Label styleclass="locate_Distance_label"><mba:out value="${atmdetails.MDistance}"/>  <mba:out value="${Distance_Metric}"/></Label> -->
									</Panel>
									<Panel id="ATMBranchlist_IconsPanel" styleclass="ATMBranchlist_IconsPanel" layout="vertical" sepspacing="0">
										<mba:choose>
             								<mba:when test="${cfn:contains(atmdetails.MType, 'BRANCH')}">
												<!--  <Button id="Branch_Detail_Icon" name="Branch_Detail_Icon" styleclass="Branch_Detail_Icon" type="button" value="Login" 	bgimagesrc="view_details.png"
													anchor="AndroidTab_BranchViewDetails&amp;branch_code=${atmdetails.MBranchCode}&amp;branch_position=${position2.index}&amp;position=${position2.index}">
												</Button>-->
												<Button id="Branch_Detail_Icon" name="Branch_Detail_Icon" styleclass="Branch_Detail_Icon" type="submit" 
													value="${atmdetails.MBranchCode}&amp;${position2.index}" bgimagesrc="view_details.png">
												</Button>
											</mba:when>
										</mba:choose>
										<Button id="DirectionsButton" name="DirectionsButton" type="button" value="${atmdetails.MLatitude}-${atmdetails.MLongitude}"
											styleclass="DirectionsButton_Icon" bgimagesrc="directions.png">
											</Button>
									</Panel>
								</Panel>
								<Line id="Payment_LBL_submenu" styleclass="ACop_Locate_line" />
							</Panel>
						</mba:forEach>
					</mba:forEach>
					<mba:choose>
						<Panel  styleclass="Locate_PNlright_label" sepspacing="0">
							<mba:when test="${noOfATMs eq 0}">
								<Label styleclass="Locate_right_label2"><mba:message key="Locate.Msg"/></Label>
							</mba:when>
						</Panel>
					</mba:choose>	
				</Panel>
			</Panel>
		</Panel>
	</Panel>

	<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_ATM" hidden="1" />
	<Input type="text" id="LOCATE_CLICKED" name="LOCATE_CLICKED" value="LOCATEUS" hidden="1" /> 
	<Input type="text" id="CLICKED" name="CLICKED" value="LOCATEUS" hidden="1" /> 
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</Viewcontainer>
