<Panel id="AcOpdet_PNL_SubMenus" bgimagesrc="middlepane_bg.png" layout="vertical" styleclass="ACop_PNL_submenuMain" sepspacing="0" vscrollable="true">

		
		<mba:if test="${not empty(VO_OPR_AC_LIST)}">
		<Label styleclass="ACop_LBL_submenuTitle" >
			<mba:message key="Service.Request.Operative.Accounts"/>
		</Label>
			<Image imagesrc="blue_seperator.png" umeenabled="false" styleclass="SubLineImgStyle" />
			<mba:forEach items="${VO_OPR_AC_LIST}" var="opraccounts" varStatus="position">
				<Panel  id="AcOpDetail__PNL_operative" styleclass="ACop_PNL_submenuSP" >
				     <mba:choose>
						<mba:when test="${position.index eq '0' && CLICKED eq 'SROPENOPACC'}">
							<Button  id="AndroidTab_ServiceOpenAccount" name="AndroidTab_ServiceOpenAccount" type="button" value="<mba:out value="${position.index}"/>" anchor="AndroidTab_ServiceOA&amp;MAIN_ACCOUNT_TYPE=<mba:out value="${opraccounts.mainAccountType}"/>&amp;ACCOUNT_TYPE=<mba:out value="${opraccounts.accountType}"/>&amp;CURRENCY=<mba:out value="${opraccounts.currencyCode}"/>&amp;ACCOUNT_IDX=<mba:out value="${position.index}"/>&amp;CLICKED=SROPENOPACC" styleclass="ACop_PNL_submenuBTN11" ></Button>           	 			
						</mba:when>
	           			<mba:otherwise>
	           		 		<Button  id="AndroidTab_ServiceOpenAccount" name="AndroidTab_ServiceOpenAccount" type="button" value="<mba:out value="${position.index}"/>" anchor="AndroidTab_ServiceOA&amp;MAIN_ACCOUNT_TYPE=<mba:out value="${opraccounts.mainAccountType}"/>&amp;ACCOUNT_TYPE=<mba:out value="${opraccounts.accountType}"/>&amp;CURRENCY=<mba:out value="${opraccounts.currencyCode}"/>&amp;ACCOUNT_IDX=<mba:out value="${position.index}"/>&amp;CLICKED=SROPENOPACC" styleclass="ACop_PNL_submenuBTN" ></Button>
	           			</mba:otherwise>
				     </mba:choose>
				     
					<Label  styleclass="ACop_LBL_submenuAcc1" >
						<mba:message key="Service.Request.Account.Numbers"/> <mba:out value="${opraccounts.accountNumber}" entity="ACCOUNTID"/>
					</Label>
					
					<Label  styleclass="ACop_LBL_submenuAcc2" >
						<mba:message key="Service.Request.Account.Balance"/> <mba:out value="${opraccounts.accountBalance}"/>
					</Label>
					
					<Label  styleclass="ACop_LBL_submenuAcc3" >
						<mba:message key="Service.Request.Account.Type"/> <mba:out value="${opraccounts.subAccountTypeToDescription}"/>
					</Label>

					<Line  styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%" />
				</Panel>
			</mba:forEach>
		</mba:if>

		
		<mba:if test="${not empty(VO_DEP_AC_LIST)}">
			
		<Label styleclass="ACop_LBL_submenuTitle">
			<mba:message key="Service.Request.Deposit.Accounts"/>						
		</Label>
			<Image imagesrc="blue_seperator.png" umeenabled="false" styleclass="SubLineImgStyle" />

			<mba:forEach items="${VO_DEP_AC_LIST}" var="depaccounts" varStatus="position">
				<Panel  id="AcOpDetail__PNL_deposit" styleclass="ACop_PNL_submenuSP"  >
					<mba:choose>
						<mba:when test="${position.index eq '0' && CLICKED eq 'SRDEPACC'}">
							<Button id="AndroidTab_DepAcDetailUrlRq" name="AndroidTab_DepAcDetailUrlRq" type="button"  styleclass="ACop_PNL_submenuBTN11" value="<mba:out value="${position.index}"/>" anchor="AndroidTab_ServiceDepositOpenSelUrlRq&amp;MAIN_ACCOUNT_TYPE=<mba:out value="${depaccounts.mainAccountType}"/>&amp;ACCOUNT_TYPE=<mba:out value="${depaccounts.accountType}"/>&amp;CURRENCY=<mba:out value="${depaccounts.currencyCode}"/>&amp;ACCOUNT_IDXDEP=<mba:out value="${position.index}"/>&amp;CLICKED=SRDEPACC"></Button>           	 			
						</mba:when>
	           			<mba:otherwise>
	           		 		<Button id="AndroidTab_DepAcDetailUrlRq" name="AndroidTab_DepAcDetailUrlRq" type="button"  styleclass="ACop_PNL_submenuBTN" value="<mba:out value="${position.index}"/>" anchor="AndroidTab_ServiceDepositOpenSelUrlRq&amp;MAIN_ACCOUNT_TYPE=<mba:out value="${depaccounts.mainAccountType}"/>&amp;ACCOUNT_TYPE=<mba:out value="${depaccounts.accountType}"/>&amp;CURRENCY=<mba:out value="${depaccounts.currencyCode}"/>&amp;ACCOUNT_IDXDEP=<mba:out value="${position.index}"/>&amp;CLICKED=SRDEPACC"></Button>
	           			</mba:otherwise>
				     </mba:choose>
						<Label  styleclass="ACop_LBL_submenuAcc1" >
							<mba:message key="Service.Request.Account.Numbers"/> <mba:out value="${depaccounts.accountNumber}" entity="ACCOUNTID"/></Label>
						<Label  styleclass="ACop_LBL_submenuAcc2" >
							<mba:message key="Service.Request.Account.Balance"/> <mba:out value="${depaccounts.accountBalance}"/></Label>
						<Label  styleclass="ACop_LBL_submenuAcc3" >
							<mba:message key="Service.Request.Account.Type"/> <mba:out value="${depaccounts.subAccountTypeToDescription}"/></Label> 
						<Line   styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%" />
				</Panel>
			</mba:forEach>
		</mba:if>

		<Image imagesrc="blue_seperator.png" umeenabled="false" styleclass="SubLineImgStyle" />
		
			<Panel  id="AcOpDetail__PNL_request"   styleclass="ACop_PNL_submenuSP_Main"   >                                  
				<mba:choose>
					<mba:when test="${CLICKED eq 'SRLOANAPPLY'}">		
	               	<Button id="AcOpDetail_BTN_3" name="AcOpDetail_BTN_3" type="button" styleclass="ACop_PNL_submenuBTN11" value="details" anchor="AndroidTab_ServiceLoanAccountsSelUrlRq"></Button>
						<Label id="LBL_LoanApply" styleclass="ACop_LBL_submenuTitle">
							<mba:message key="Service.Request.Loan.Accounts"/>
						</Label>						 
			        </mba:when>		               
			        <mba:otherwise>
	               	<Button id="AcOpDetail_BTN_3" name="AcOpDetail_BTN_3" type="button" styleclass="ACop_PNL_submenuBTN" value="details" anchor="AndroidTab_ServiceLoanAccountsSelUrlRq"></Button>
						<Label id="LBL_LoanApply" styleclass="ACop_LBL_submenuTitle">
							<mba:message key="Service.Request.Loan.Accounts"/>
						</Label>	
						 		
			        </mba:otherwise>
			        <Line styleclass="ACop_LINE_line"/>
			   	</mba:choose> 
        	</Panel> 
		<Image imagesrc="blue_seperator.png" umeenabled="false" styleclass="SubLineImgStyle" />
		
		<Panel  id="AcOpDetail__PNL_request"   styleclass="ACop_PNL_submenuSP_Main"   >
			<mba:choose>
				<mba:when test="${CLICKED eq 'CREAPPLY' or CLICKED eq 'CRELINK' or CLICKED eq 'CREDELINK' or CLICKED eq 'CRELOST' or CLICKED eq 'CRECGLM'}">		
					<Button id="AcOpDetail_BTN_4" name="AcOpDetail_BTN_4" type="button" value="details" anchor="AndroidTab_ServiceCreditCardApplySelURLRq&amp;menuId=APLYCC&amp;CLICKED=CREAPPLY" styleclass="ACop_PNL_submenuBTN11"></Button>
						<Label id="LBL_CCApply" styleclass="ACop_LBL_submenuTitle">
							<mba:message key="ServiceReq.CCApplyCard.LBLCreditCards"/>
						</Label> 						
									
		        </mba:when>		               
		        <mba:otherwise>
					<Button id="AcOpDetail_BTN_4" name="AcOpDetail_BTN_4" type="button" value="details" anchor="AndroidTab_ServiceCreditCardApplySelURLRq&amp;menuId=APLYCC&amp;CLICKED=CREAPPLY" styleclass="ACop_PNL_submenuBTN"></Button>
						<Label id="LBL_CCApply" styleclass="ACop_LBL_submenuTitle">
							<mba:message key="ServiceReq.CCApplyCard.LBLCreditCards"/>
						</Label> 						
									
		        </mba:otherwise>
		        <Line styleclass="ACop_LINE_line"/>
		   	</mba:choose> 
        </Panel>
        		
		<Image imagesrc="blue_seperator.png" umeenabled="false" styleclass="SubLineImgStyle" />

        <Panel  id="AcOpDetail__PNL_request"   styleclass="ACop_PNL_submenuSP_Main"   >        
        	<mba:choose>
				<mba:when test="${CLICKED eq 'SRACCSTMT'}">		
               	<Button id="AcOpDetail_BTN_2" name="AcOpDetail_BTN_2" type="button" styleclass="ACop_PNL_submenuBTN11" value="details" anchor="AndroidTab_ServiceStatementRequestDetailURLRq" ></Button> 
	                <Label  styleclass="ACop_LBL_submenuTitle" >
	                	<mba:message key="ServiceRq.AcctSTMT.LBLAcctSTMT"/>
	                </Label>
		        </mba:when>		               
		        <mba:otherwise>
               	<Button id="AcOpDetail_BTN_2" name="AcOpDetail_BTN_2" type="button" styleclass="ACop_PNL_submenuBTN" value="details" anchor="AndroidTab_ServiceStatementRequestDetailURLRq" ></Button> 
	                <Label  styleclass="ACop_LBL_submenuTitle" >
	                	<mba:message key="ServiceRq.AcctSTMT.LBLAcctSTMT"/>
	                </Label>
		        </mba:otherwise>
		         <Line styleclass="ACop_LINE_line"/>
		   	</mba:choose>        
        </Panel>

         <Image imagesrc="blue_seperator.png" umeenabled="false" styleclass="SubLineImgStyle" />
        
        <Panel  id="AcOpDetail__PNL_status"   styleclass="ACop_PNL_submenuSP_Main"   >
             <mba:choose>
				<mba:when test="${CLICKED eq 'SRREQSTATUS'}">		
               	<Button id="AcOpDetail_BTN_2" name="AcOpDetail_BTN_2" type="button" styleclass="ACop_PNL_submenuBTN11" value="details" anchor="AndroidTab_ServiceStatementRequestDetailURLRq&amp;menuId=RSREQ" ></Button> 
	               	<Label  styleclass="ACop_LBL_submenuTitle" >
	               		<mba:message key="ServiceRq.ReqStatus.LBLReqStatus"/>
	               	</Label>                                 
		        </mba:when>		               
		        <mba:otherwise>
               	<Button id="AcOpDetail_BTN_2" name="AcOpDetail_BTN_2" type="button" styleclass="ACop_PNL_submenuBTN" value="details" anchor="AndroidTab_ServiceRequestStatusDetailURLRq&amp;menuId=RSREQ" ></Button>               	 
	               	<Label  styleclass="ACop_LBL_submenuTitle" >
	               		<mba:message key="ServiceRq.ReqStatus.LBLReqStatus"/>
	               	</Label>                                 
		        </mba:otherwise>
		         <Line styleclass="ACop_LINE_line"/>
		   	</mba:choose>  
        </Panel>

</Panel>