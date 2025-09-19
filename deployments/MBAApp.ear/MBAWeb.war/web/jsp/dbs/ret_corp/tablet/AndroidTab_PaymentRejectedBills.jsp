<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_PaymentRejectedBills" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">
	
	
	
	<!-- Right Bottom -->
	
	<Panel id="AcTransfer_PNL_Workflow" styleclass="AcOpMini_PNLsty_Workflow" layout="vertical" sepspacing="0" vscrollable="true" >
		
		<Panel styleclass="HelpImg_PNL_generic" >
				<mba:Help/>
		</Panel>
				
		
		
			<mba:set var="status" value="BRJ"></mba:set>
			<mba:set var="noOfBills" value="0"></mba:set>
			
				
			<mba:forEach items="${ValueObject2}" var="bill" varStatus="loop">
			
			<mba:choose>
				<mba:when test="${bill.status eq status}">
				<mba:set var="noOfBills" value="${noOfBills+1}"></mba:set>
		
				<Panel  id="BLAdd_PNL_1"   styleclass="BL_PNL_AddButtonImageOuter1" >
			   
			   		<Panel styleclass="BL_PNL_AddButtonImageInner1"  >
                                  
	                     <Button  id="BLAdd_BTN_1" type="button" value="BLAdd_BTN_1" anchor="AndroidTab_RejectedBillDetailsUrlRq&amp;BillId=<mba:out value="${bill.billId}"/>" styleclass="ACop_PNL_submenuBTN" ></Button>
	                     <Image  imagesrc="disclosure.png" umeenabled="false" styleclass="BL_ImG_AddBillerImage" />
	                     <Label  id="BLAdd_LBL_top1" styleclass="BL_LBL1" ><mba:out value="${bill.beneficiaryName}"/></Label>
	                     <Label  id="BLAdd_LBL_bottom1" styleclass="BL_LBL2" ><mba:out value="${bill.amount}"/></Label>
	                      <Label  id="BLAdd_LBL_bottom1" styleclass="BL_LBL3" >Due Date:<mba:out value="${bill.dueDate}"/></Label>
                  
                    </Panel>  
                     
                </Panel>				
			</mba:when>
		</mba:choose>
		</mba:forEach>
		
		<mba:choose>
				<mba:when test="${noOfBills eq 0}">
						<Label id="successMsg"  styleclass="mailPnlDtata_NomailLBL"   >
							No Rejected Bills
						</Label>
				</mba:when>
		</mba:choose>
		
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam/>
		
	</Panel>
	
</Viewcontainer>
