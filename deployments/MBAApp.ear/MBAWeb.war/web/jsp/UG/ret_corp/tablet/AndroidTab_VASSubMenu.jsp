<%@ include file="CommonInclude.jsp" %>

<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cacheManager" scope="request"></mba:set>

<Panel id="VAS_submenus" bgimagesrc="middlepane_bg.png" layout="vertical" styleclass="ACop_PNL_submenuMain" sepspacing="0" >
		
	
    	
    
        <Panel  id="Payment__PNL_MobileRecharge"   styleclass="ACop_PNL_submenuSP" >
                                  
				        	<Button  id="Payment_PNL_Biller_submenu_1" type="button" value="details" anchor="AndroidTab_MobileRechargeHome" styleclass="ACop_PNL_submenuBTN" ></Button>
				            <!-- <Image  imagesrc="selected.png" umeenabled="false" styleclass="SubImgStyle"/>  -->
				            <Label  styleclass="Vas_LBL_submenuTitle" ><mba:message key="VAS.MobileRecharge.SubTitle"/></Label>
				            <Line   id="Payment_LBL_submenu"  styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%"  />
						</Panel>
      				      
                 <Panel  id="Payment__PNL_DTH"   styleclass="ACop_PNL_submenuSP" >
                                  
				        	<Button  id="Payment_PNL_Biller_submenu_1" type="button" value="details" anchor="AndroidTab_MobileRechargeHome" styleclass="ACop_PNL_submenuBTN" ></Button>
				            <!-- <Image  imagesrc="selected.png" umeenabled="false" styleclass="SubImgStyle"/>  -->
				            <Label  styleclass="Vas_LBL_submenuTitle" ><mba:message key="VAS.DTH.SubTitle"/></Label>
				            <Line   id="Payment_LBL_submenu"  styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%"  />
						</Panel>
						
						  <Panel  id="Payment__PNL_FlightTicket"   styleclass="ACop_PNL_submenuSP" >
                                  
				        	<Button  id="Payment_PNL_Biller_submenu_1" type="button" value="details" anchor="AndroidTab_MobileRechargeHome" styleclass="ACop_PNL_submenuBTN" ></Button>
				            <!-- <Image  imagesrc="selected.png" umeenabled="false" styleclass="SubImgStyle"/>  -->
				            <Label  styleclass="Vas_LBL_submenuTitle" ><mba:message key="VAS.FlightTicket.SubTitle"/></Label>
				            <Line   id="Payment_LBL_submenu"  styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%"  />
						</Panel>
      
                           
       
</Panel>