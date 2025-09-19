<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_AdvancedSearch" layout="vertical" bgimagesrc="fb_login_bg.png" >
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
             			<mba:when test="${CLICKED eq 'LOCATEUS'}">
							<Button id="ZipButton" name="ZipButton" type="submit" 
								styleclass="ButtonPaneLBTN_Style21" >
								<mba:message key="Locate.Zipcode"/>
							</Button>
						</mba:when>
						<mba:otherwise>						
							<Button id="ZipButton" name="ZipButton" type="submit" 
								styleclass="ButtonPaneLBTN_Style21" >
									<mba:message key="Locate.Zipcode"/>
							</Button>
						</mba:otherwise>
						</mba:choose>					
						<Button id="ButtonRegion" name="ButtonRegion" type="submit" 
							styleclass="ButtonPaneLBTN_Style3" >
								<mba:message key="Locate.Region"/>
						</Button>
						<!-- <Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
							styleclass="LocateBlue_Image" />  -->
					</Panel>
				</Panel>
				<Panel id="help" styleclass="Locator_Help">
					<mba:Help/>
				</Panel>
			</Panel>
			<Panel id="Locate_PNL_Bottom" styleclass="Locate_OpenHeading" layout="horizontal" sepspacing="0">
				<Panel id="State:"  layout="horizontal" styleclass="Locate_Panel_Components1">
					<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Locate.Zipcode"/></Label>
					<Input id="TextZip" name="TextZip" type="number" placeholder="Type Zip Code" styleclass="Locate_Textbox"/>
					<Button id="ButtonZipSearch" name="ButtonZipSearch" type="submit" value="ButtonZipSearch" 
						styleclass="Locate_Zip_Button" bgimagesrc="primary_action_blue.png">
							<mba:message key="Locate.Go"/>
					</Button>
				</Panel>
			</Panel>			
		</Panel>
	
		<Input type="text" id="LOCATE_CLICKED" name="LOCATE_CLICKED" value="LOCATEUS" hidden="1" /> 
		<Input type="text" id="CLICKED" name="CLICKED" value="LOCATEUS" hidden="1" /> 
		<Input type="text" id="type" name="type" value="A" hidden="1" /> 
	</Panel>
</Viewcontainer>
