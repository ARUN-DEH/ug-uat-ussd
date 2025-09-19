<%@ include file="CommonInclude.jsp" %>

<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cacheManager" scope="request"></mba:set>

<Panel id="Payment_PNL_SubMenus" bgimagesrc="middlepane_bg.png" layout="vertical" styleclass="ACop_PNL_submenuMain" sepspacing="0" >
		
		<Panel  id="Payment__PNL_RegisteredBiller"   styleclass="ACop_PNL_submenuSP_Main"   >
                                  
     		<Button id="Payment_PNL_Biller_submenu" type="button" styleclass="ACop_PNL_submenuBTN" value="details" ></Button>
            <Image imagesrc="unselected.png" umeenabled="false" styleclass="SubImgStyle"/>
             
            <Label  id="Payment_LBL_submenuTitle" styleclass="ACop_LBL_submenuTitle" >
            	<mba:message key="IMPSTransfer.Accounts_Registered_With_MMID"/>
            </Label>
            <Image imagesrc="blue_seperator.png" umeenabled="false" styleclass="SubLineImgStyle" /> 
        </Panel>
    	
    	<mba:choose>
			<mba:when test="${not empty(cacheManager.cache['accountids'])}"> 
        		<mba:forEach items="${cacheManager.cache['accountids']}" var="account" varStatus="position">
    				  
        
        				<Panel  id="Payment__PNL_RegisteredBiller"   styleclass="ACop_PNL_submenuSP" >
                                  
				        	<Button  id="Payment_PNL_Biller_submenu_1" type="button" name="Payment_PNL_Biller_submenu_1" value="details" anchor="AndroidTab_AccountIMPS&amp;menuId=IMPSFT&amp;Index=${position.index}" styleclass="ACop_PNL_submenuBTN"></Button>
				            <!-- <Image  imagesrc="selected.png" umeenabled="false" styleclass="SubImgStyle"/>  -->
				            <Label  styleclass="Payment_LBL_submenuTitle1" ><mba:out value="${account.accountNickName}" entity="ACCOUNTID"/></Label>
				            <Line   id="Payment_LBL_submenu"  styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%"  />
						</Panel>
      				 </mba:forEach>                          
	     	 </mba:when>
	       	 <mba:otherwise>
	       	 	<Panel  id="Payment__PNL_RegisteredBiller"   styleclass="ACop_PNL_submenuSP" >
                                  
				        	<Button  id="Payment_PNL_Biller_submenu_1" type="button" value="details" name="Payment_PNL_Biller_submenu_1" styleclass="ACop_PNL_submenuBTN"></Button>
	                      <Label  styleclass="Payment_LBL_submenuTitle1" ><mba:message key="IMPSTransfer.No_Accounts_Registered"/></Label> 
	                      <Line   id="Payment_LBL_submenu"  styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%"  />
	                      </Panel>
	         </mba:otherwise>
	   </mba:choose>                  
               
      
                           
        <Panel  id="AcOpDetail__PNL_operative"   styleclass="ACop_PNL_submenuSP_Main"   >
                                  
        	<Button id="Payment_PNL_Biller_submenu_4" type="button" styleclass="ACop_PNL_submenuBTN" name="Payment_PNL_Biller_submenu_4" value="details" ></Button>
            <Image imagesrc="unselected.png" umeenabled="false" styleclass="SubImgStyle"/> 
            <Label id="Payment_LBL_submenuTitle"  styleclass="ACop_LBL_submenuTitle" ><mba:message key="IMPSTransfer.IMPS_Beneficiary"/></Label>
                                 
            <Image imagesrc="blue_seperator.png" umeenabled="false" styleclass="SubLineImgStyle" />  
      	</Panel>
                                
        	
        	
        	 <mba:choose>
			<mba:when test="${not empty(ValueObject3)}">  
               <mba:forEach items="${ValueObject3}" var="impsBeneficiary" varStatus="position">
    				 
        
        				<Panel  id="Payment__PNL_RegisteredBiller"   styleclass="ACop_PNL_submenuSP" >
                                  
				        	<Button  id="Payment_PNL_Biller_submenu_1" type="button" value="details" anchor="AndroidTab_PaymentIMPSBenificiary&amp;menuId=IMPSFT&amp;BenfIndex=${position.index}&amp;Index=${Index}&amp;TabValue=IMPSBENF" styleclass="ACop_PNL_submenuBTN"></Button>
				            <!-- <Image  imagesrc="selected.png" umeenabled="false" styleclass="SubImgStyle"/> --> 
				            <Label  styleclass="Payment_LBL_submenuTitle1" ><mba:out value="${impsBeneficiary.benNickName}"/></Label>
				                                  
				            <Line   id="Payment_LBL_submenu"  styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%"  />
						</Panel>
      				 </mba:forEach>                             
	     	 </mba:when>
	       	 <mba:otherwise>
	       	 <Panel  id="Payment__PNL_RegisteredBiller"   styleclass="ACop_PNL_submenuSP" >
                                  
				        	<Button  id="Payment_PNL_Biller_submenu_1" type="button" value="details" styleclass="ACop_PNL_submenuBTN"></Button>
				            <!-- <Image  imagesrc="selected.png" umeenabled="false" styleclass="SubImgStyle"/> --> 
				           <Label  styleclass="Payment_LBL_submenuTitle1" ><mba:message key="IMPSTransfer.No_IMPS_beneficiaries_added"/></Label> 
				                                  
				            <Line   id="Payment_LBL_submenu"  styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%"  />
						</Panel>
	                      
	         </mba:otherwise>
	   </mba:choose>      

</Panel>