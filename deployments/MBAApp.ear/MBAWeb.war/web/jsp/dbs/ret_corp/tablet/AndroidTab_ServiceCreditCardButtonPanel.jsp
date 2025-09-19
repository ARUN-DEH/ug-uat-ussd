<!-- Button Panel -->
<Panel id="AcService_PNL_btnPanel" styleclass="BlueImage_Style" bgimagesrc="tab_unselected.png"  layout="horizontal" sepspacing="0">
		<!-- Panel for tabs -->
		<!-- Tab - 1 (Apply Card) -->
	<c:set var="applycc_flag"  value="${requestScope['UI_CACHE_MANAGER'].cache['APCC_FLAG']}" />
						<c:set var="apply_cc"  value="${requestScope['UI_CACHE_MANAGER'].cache['APPLY_CC']}" />
						
	<c:if test="${applycc_flag=='1'}">
		<c:if test="${apply_cc=='Y'}">	
	<mba:choose>
		<mba:when test="${CLICKED eq 'CREAPPLY'}">		
		<Button id="ServiceAc_BTN_openAcc" name="ServiceAc_BTN_openAcc" anchor="AndroidTab_ServiceCreditCardApplySelURLRq&amp;menuId=APLYCC" styleclass="General_ButtonPaneLBTN11" type="button">
			<mba:message key="ServiceReq.CCApplyCard.BTNApplyCard"/>						
		</Button>				
        </mba:when> 
               
        <mba:otherwise>
        <Button id="ServiceAc_BTN_openAcc" name="ServiceAc_BTN_openAcc" anchor="AndroidTab_ServiceCreditCardApplySelURLRq&amp;menuId=APLYCC" styleclass="General_ButtonPaneLBTN" type="button">
			<mba:message key="ServiceReq.CCApplyCard.BTNApplyCard"/>						
		</Button>        
        </mba:otherwise>
   </mba:choose>
</c:if>
</c:if>
	<!-- Tab - 2 (Lost Card) -->
	
	<c:set var="LCR_FLAG"  value="${requestScope['UI_CACHE_MANAGER'].cache['LCR_FLAG']}" />
						<c:set var="LOST_CC"  value="${requestScope['UI_CACHE_MANAGER'].cache['LOST_CC']}" />
						
	<c:if test="${LCR_FLAG=='1'}">
		<c:if test="${LOST_CC=='Y'}">		
	<mba:choose>
		<mba:when test="${CLICKED eq 'CRELOST'}">		
		<Button id="ServiceAc_BTN_LOSTCARD" name="ServiceAc_BTN_LOSTCARD" anchor="AndroidTab_ServiceCreditCardLostBTNURLRQ&amp;menuId=RLCRD&amp;RequestId=LCR" styleclass="General_ButtonPaneLBTN11" type="button">
			<mba:message key="ServiceReq.CCApplyCard.BTNLostCard"/>				
		</Button>
        </mba:when>                
        <mba:otherwise>
        <Button id="ServiceAc_BTN_openAcc" name="ServiceAc_BTN_openAcc" anchor="AndroidTab_ServiceCreditCardLostBTNURLRQ&amp;menuId=RLCRD&amp;RequestId=LCR" styleclass="General_ButtonPaneLBTN" type="button">
			<mba:message key="ServiceReq.CCApplyCard.BTNLostCard"/>							
		</Button>        
        </mba:otherwise>
   </mba:choose>	
</c:if>
</c:if>
	<!-- Tab - 3 (Link Card) -->
	
		<c:set var="linkcc_flag"  value="${requestScope['UI_CACHE_MANAGER'].cache['LCC_FLAG']}" />
						<c:set var="link_cc"  value="${requestScope['UI_CACHE_MANAGER'].cache['LINK_CC']}" />
						
	<c:if test="${linkcc_flag=='1'}">
		<c:if test="${link_cc=='Y'}">	
		<mba:choose>
		<mba:when test="${CLICKED eq 'CRELINK'}">		
		<Button id="ServiceAc_BTN_Break" name="ServiceAc_BTN_Break" styleclass="General_ButtonPaneLBTN11" type="button" anchor="AndroidTab_ServiceCreditCardLinkBTNURLRq&amp;menuId=LCCREQ&amp;RequestId=LCC">
			<mba:message key="ServiceReq.CCApplyCard.BTNLinkCard"/>						
		</Button>				
        </mba:when> 
               
        <mba:otherwise>
        <Button id="ServiceAc_BTN_Break" name="ServiceAc_BTN_Break" styleclass="General_ButtonPaneLBTN" type="button" anchor="AndroidTab_ServiceCreditCardLinkBTNURLRq&amp;menuId=LCCREQ&amp;RequestId=LCC">
			<mba:message key="ServiceReq.CCApplyCard.BTNLinkCard"/>							
		</Button>        
        </mba:otherwise>
   </mba:choose>


	</c:if>
</c:if>	

		<!-- Tab - 4 (De-link Card) -->
	<c:set var="delinkcc_flag"  value="${requestScope['UI_CACHE_MANAGER'].cache['DLC_FLAG']}" />
						<c:set var="delink_cc"  value="${requestScope['UI_CACHE_MANAGER'].cache['DELINK_CC']}" />
						
	<c:if test="${delinkcc_flag=='1'}">
		<c:if test="${delink_cc=='Y'}">		
	<mba:choose>
		<mba:when test="${CLICKED eq 'CREDELINK'}">		
			<Button id="ServiceAc_BTN_Break" name="ServiceAc_BTN_Break" styleclass="General_ButtonPaneLBTN11" type="button" anchor="AndroidTab_ServiceCreditCardDeLinkBTNURLRq&amp;menuId=DLCCRE&amp;RequestId=DLC">
				<mba:message key="ServiceReq.CCApplyCard.BTNDeLinkCard"/>		
			</Button>												
        </mba:when>                
        <mba:otherwise>
			<Button id="ServiceAc_BTN_Break" name="ServiceAc_BTN_Break" styleclass="General_ButtonPaneLBTN" type="button" anchor="AndroidTab_ServiceCreditCardDeLinkBTNURLRq&amp;menuId=DLCCRE&amp;RequestId=DLC">
				<mba:message key="ServiceReq.CCApplyCard.BTNDeLinkCard"/>
		</Button>
        </mba:otherwise>
   </mba:choose>
	

	
	</c:if>
	</c:if>	
		<!-- Tab - 5 (Change Limit) -->
	<c:set var="ChangeLimtCC_flag"  value="${requestScope['UI_CACHE_MANAGER'].cache['CCL_FLAG']}" />
						<c:set var="Limit_CC"  value="${requestScope['UI_CACHE_MANAGER'].cache['CHANGE_CC']}" />
						
	<c:if test="${ChangeLimtCC_flag=='1'}">
		<c:if test="${Limit_CC=='Y'}">		
	<mba:choose>
		<mba:when test="${CLICKED eq 'CRECGLM'}">		
			<Button id="ServiceAc_BTN_Break" name="ServiceAc_BTN_Break" styleclass="General_ButtonPaneLBTN11" anchor="AndroidTab_ServiceCCChangeLimitBTNURLRq&amp;menuId=CHCRDL&amp;RequestId=CCL" type="button">
				<mba:message key="ServiceReq.CCApplyCard.BTNChangeLimit"/>						
			</Button>
        </mba:when>                
        <mba:otherwise>
			<Button id="ServiceAc_BTN_Break" name="ServiceAc_BTN_Break" styleclass="General_ButtonPaneLBTN" anchor="AndroidTab_ServiceCCChangeLimitBTNURLRq&amp;menuId=CHCRDL&amp;RequestId=CCL" type="button">
				<mba:message key="ServiceReq.CCApplyCard.BTNChangeLimit"/>						
			</Button>
        </mba:otherwise>
   </mba:choose>

	
	</c:if>
	</c:if>		
						
</Panel>				
	
