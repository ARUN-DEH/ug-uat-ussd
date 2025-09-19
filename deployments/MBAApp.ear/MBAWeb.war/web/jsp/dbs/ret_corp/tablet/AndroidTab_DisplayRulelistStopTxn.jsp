<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_DisplayRulelistStopTxn" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

     

				<!-- Right Bottom -->
	
	<Panel id="AcTransfer_PNL_Workflow" styleclass="AcOpMini_PNLsty_Workflow" layout="vertical" sepspacing="0" vscrollable="true" >
		
		<Panel styleclass="HelpImg_PNL_generic" >
				<mba:Help/>
		</Panel>
		
		<Panel id="to" styleclass="Transfers_Panel_Components">
							<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Corp.RuleLabel" /></Label>				
									
				
						</Panel>
		
			
			
		<mba:forEach items="${WFRULE}" var="rule" varStatus="position">
			
				<Panel  id="BLAdd_PNL_1"   styleclass="BL_PNL_AddButtonImageOuter1" >
			   
			   		<Panel styleclass="BL_PNL_AddButtonImageInner1"  >
                                  
	                     <Button  id="BLAdd_BTN_1" type="button" value="BLAdd_BTN_1" anchor="AndroidTab_DisplayRoleDetailsStopTxn&amp;WFRULEINDEX=<mba:out value="${position.index}"/>&amp;LOOK_UP_COUNT=<mba:out value="${rule.noOfApprovers}"/>&amp;ROLE_DETAILS=" styleclass="ACop_PNL_submenuBTNNew" ></Button>
	                     <Image  imagesrc="disclosure.png" umeenabled="false" styleclass="BL_ImG_AddBillerImage" />
	                     <Label  id="BLAdd_LBL_top1" styleclass="BL_LBL1" ><mba:out value="${rule.ruleAuthority}"/></Label>
	                    
                  
                    </Panel>  
                     
                </Panel>				
		
		</mba:forEach>
		
		
		
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam/>
		
	</Panel>
				
		
</Viewcontainer>
