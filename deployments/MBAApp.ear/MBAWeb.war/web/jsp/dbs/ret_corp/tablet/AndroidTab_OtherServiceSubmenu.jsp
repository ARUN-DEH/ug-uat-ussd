<Panel id="AndroidTab_OtherServiceSubmenu" bgimagesrc="middlepane_bg.png" layout="vertical" styleclass="ACop_PNL_submenuMain" sepspacing="0" vscrollable="true">

      <!-- 
      	for manage devices to be loaded when otherservices called on
      	ensure anchor="AndroidTab_ManageDevices" for other services link; as this jsp contains 
      	the AndroidTab_OtherServiceSubmenu partial view.
      -->



      <Panel  id="Payment__PNL_RegisteredBiller"   styleclass="ACop_PNL_submenuSP"> 
      <mba:choose>
       <mba:when test="${CLICKED eq 'MDevice'}">                             
         <Button id="Payment_PNL_Biller_submenu" type="button" styleclass="ACop_PNL_submenuBTN11" value="details" 
         	anchor="AndroidTab_ManageDevices"></Button>
         	
          </mba:when>
          
          
            <mba:otherwise>
             <Button id="Payment_PNL_Biller_submenu" type="button" styleclass="ACop_PNL_submenuBTN" value="details" 
         	anchor="AndroidTab_ManageDevices"></Button>
         	
            </mba:otherwise>
         	</mba:choose>
	          <Label  id="Payment_LBL_submenuTitle" styleclass="ACop_LBL_submenuTitle" >
	          	<mba:message key="ManageDevices.lblManage"/>
	          </Label>
      </Panel>

	<Image imagesrc="blue_seperator.png" umeenabled="false" styleclass="SubLineImgStyle" />
	
	

      <Panel  id="Payment__PNL_RegisteredBiller"   styleclass="ACop_PNL_submenuSP">
      
      <mba:choose>
         <mba:when test="${CLICKED eq 'RFRFRND'}">                                
         <Button id="Payment_PNL_Biller_submenu" name="Payment_PNL_Biller_submenu" type="button" styleclass="ACop_PNL_submenuBTN11" value="details" 
         	anchor="AndroidTab_ReferaFriendSelRq" ></Button>
         	</mba:when>
         	
         	
         	
            <mba:otherwise>
            
               <Button id="Payment_PNL_Biller_submenu" name="Payment_PNL_Biller_submenu" type="button" styleclass="ACop_PNL_submenuBTN" value="details" 
         	anchor="AndroidTab_ReferaFriendSelRq" ></Button>
            </mba:otherwise>
            </mba:choose>
	          <Label  id="Payment_LBL_submenuTitle" styleclass="ACop_LBL_submenuTitle" >
	          	<mba:message key="ReferaFriend.lblRefer"/>
	          </Label>
      </Panel>
	<Image imagesrc="blue_seperator.png" umeenabled="false" styleclass="SubLineImgStyle" />
</Panel>