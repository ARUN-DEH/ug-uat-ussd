<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_LocateUSCity" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">
	<Panel id="Locate_PNL_Bottom" styleclass="Locate_OpenHeading" layout="horizontal" sepspacing="0">
		<Panel id="Locate_Region_Panel" width="100%" height="100%" layout="vertical" sepspacing="0">
			<Panel id="Region_Country_Panel"  layout="horizontal" styleclass="Locate_Panel_Components1">
					<Label styleclass="Locate_LBL_left"><mba:message key="Locate.Country"/></Label>
					
 							<mba:set var="selectedCountry" value="${country}"></mba:set>
					 		<Select id="DropDownCountry" name="DropDownCountry" viewmode="picker"  styleclass="Locate_Dropdown_TransferBig">
					 			<Option value="Select" >
							 			<mba:out value="Select"/>
					    	    </Option>
								<mba:forEach items="${COUNTRY_LIST}" var="CountryList" varStatus="position">
									<mba:set var="countryValue" value="${CountryList.MCountry}"></mba:set>
									<mba:choose>
										<mba:when test="${selectedCountry eq countryValue}">
											<Option selected="1" value="<mba:out value="${CountryList.MCountry}"/>" >
									 			<mba:out value="${CountryList.MCountry}"/>
							    	        </Option>
										</mba:when>
										<mba:otherwise>
											<Option value="<mba:out value="${CountryList.MCountry}"/>" >
									 			<mba:out value="${CountryList.MCountry}"/>
							    	        </Option>
										</mba:otherwise>
									</mba:choose>
								</mba:forEach>
							</Select>
				</Panel>
				<Panel id="Region_State_Panel"  layout="horizontal" styleclass="Locate_Panel_Components1">
					<Label styleclass="Locate_LBL_left"  ><mba:message key="Locate.State"/></Label>
					<mba:set var="selectedState" value="${state}"></mba:set>
					<Select  id="DropDownState" name="DropDownState" viewmode="picker"  styleclass="Locate_Dropdown_TransferBig">
						<Option selected="1" value="Select" >
							<mba:out value="Select"/>
					    </Option>
						<mba:forEach items="${STATE_LIST}" var="StateList" varStatus="position">
							<mba:set var="stateValue" value="${StateList.MState}"></mba:set>
									<mba:choose>
										<mba:when test="${selectedState eq stateValue}">
											<Option selected="1" value="<mba:out value="${StateList.MState}"/>" >
									 			<mba:out value="${StateList.MState}"/>
							    	        </Option>
										</mba:when>
										<mba:otherwise>
											<Option value="<mba:out value="${StateList.MState}"/>" >
									 			<mba:out value="${StateList.MState}"/>
							    	        </Option>
										</mba:otherwise>
									</mba:choose>
						</mba:forEach>
					</Select>
				</Panel>
				<Panel id="Region_City_Panel"  layout="horizontal" styleclass="Locate_Panel_Components1">
					<Label styleclass="Locate_LBL_left"  ><mba:message key="Locate.City"/></Label>
					<Select  id="DropDownCity" name="DropDownCity" viewmode="picker"  styleclass="Locate_Dropdown_TransferBig">
						<Option selected="1" value="Select" >
							<mba:out value="Select"/>
					    </Option>
						<mba:forEach items="${CITY_LIST}" var="CityList" varStatus="position">
							<Option value="<mba:out value="${CityList.MCity}"/>">
								<mba:out value="${CityList.MCity}"/>
							</Option>
						</mba:forEach>
					</Select>
				</Panel>
		</Panel>			
	</Panel>
	<Input type="text" id="CLICKED" name="CLICKED" value="LOCATEUS" hidden="1" /> 
	<Input type="text" id="LOCATE_CLICKED" name="LOCATE_CLICKED" value="LOCATEUS" hidden="1" /> 		  
	<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_LocateUSCity" hidden="1" />	

	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</Viewcontainer>
