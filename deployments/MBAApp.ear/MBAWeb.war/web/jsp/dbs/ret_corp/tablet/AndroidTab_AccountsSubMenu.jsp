<Panel id="AcOpdet_PNL_SubMenus" bgimagesrc="middlepane_bg.png" layout="vertical" styleclass="ACop_PNL_submenuMain" sepspacing="0" vscrollable="true">
                           
                           
                           <Label styleclass="ACop_LBL_submenuTitle" >
                           <mba:message key="AccSubMenu.OpAccLbl"/>
                           </Label>     
                           
                           <mba:forEach items="${VO_OPR_AC_LIST}" var="opraccounts" varStatus="position">
                           <Panel  id="AcOpDetail__PNL_operative"   styleclass="ACop_PNL_submenuSP" >
                                  
                                 <Button  id="AndroidTab_OpAcDetailDisplayUrlRq" type="button" value="<mba:out value="${position.index}"/>" anchor="AndroidTab_OpAcDetailDisplayUrlRq&amp;MAIN_ACCOUNT_TYPE=<mba:out value="${opraccounts.mainAccountType}"/>&amp;ACCOUNT_TYPE=<mba:out value="${opraccounts.accountType}"/>&amp;CURRENCY=<mba:out value="${opraccounts.currencyCode}"/>&amp;ACCOUNT_IDX=<mba:out value="${position.index}"/>" styleclass="ACop_PNL_submenuBTN" >
                                  </Button>
                                  
                                  <Image  imagesrc="selected.png" umeenabled="false" width="100%" height="100%" left="0%" top="0%"/>
                                  
                                  <Label  styleclass="ACop_LBL_submenuAccFoc1" >
                                  	<mba:message key="AccSubMenu.AccNbr"/> <mba:out value="${opraccounts.accountNumber}" entity="ACCOUNTID"/>
                                  </Label>
                                  <Label  styleclass="ACop_LBL_submenuAccFoc2" >
                                  	<mba:message key="AccSubMenu.AccBal"/> <mba:out value="${opraccounts.accountBalance}"/>
                                  </Label>
                                  <Label  styleclass="ACop_LBL_submenuAccFoc3" >
                                  	<mba:message key="AccSubMenu.AccType"/> <mba:out value="${opraccounts.subAccountTypeToDescription}"/>
                                  </Label> 
                                  
                                  <Line  styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%" />
                           </Panel>
                           </mba:forEach> 
                           
                          
                           
                           
                           <Label styleclass="ACop_LBL_submenuTitle">
                           <mba:message key="AccSubMenu.DepAccLbl"/>
                           </Label>        
                           
                           <mba:forEach items="${VO_DEP_AC_LIST}" var="depaccounts" varStatus="position">
                           <Panel  id="AcOpDetail__PNL_deposit" styleclass="ACop_PNL_submenuSP"  >
                                  
                                  <Button id="AndroidTab_DepAcDetailUrlRq" type="button"  styleclass="ACop_PNL_submenuBTN" value="<mba:out value="${position.index}"/>" anchor="AndroidTab_DepAcDetailDisplayUrlRq&amp;MAIN_ACCOUNT_TYPE=<mba:out value="${depaccounts.mainAccountType}"/>&amp;ACCOUNT_TYPE=<mba:out value="${depaccounts.accountType}"/>&amp;CURRENCY=<mba:out value="${depaccounts.currencyCode}"/>&amp;ACCOUNT_IDX=<mba:out value="${position.index}"/>"></Button>
                                  
                                  <Label  styleclass="ACop_LBL_submenuAcc1" >
                                  	<mba:message key="AccSubMenu.AccNbr"/> <mba:out value="${depaccounts.accountNumber}" entity="ACCOUNTID"/></Label>
                                  <Label  styleclass="ACop_LBL_submenuAcc2" >
                                  	<mba:message key="AccSubMenu.AccBal"/> <mba:out value="${depaccounts.accountBalance}"/></Label>
                                  <Label  styleclass="ACop_LBL_submenuAcc3" >
                                  	<mba:message key="AccSubMenu.AccType"/> <mba:out value="${depaccounts.subAccountTypeToDescription}"/></Label> 
                                  
                                  <Line   styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%" />
                           </Panel>
                           </mba:forEach> 
                           
                           
                           <Label styleclass="ACop_LBL_submenuTitle">
                           <mba:message key="AccSubMenu.LoanAccLbl"/>
                           </Label>            
                           
                           <mba:forEach items="${VO_LON_AC_LIST}" var="lonaccounts"  varStatus="position">
                           <Panel id="AcOpDetail__PNL_loan" styleclass="ACop_PNL_submenuSP" >
                                  
                                  <Button id="AndroidTab_LoanAcDetailDisplayUrlRq" type="button"  styleclass="ACop_PNL_submenuBTN" value="<mba:out value="${position.index}"/>" anchor="AndroidTab_LoanAcDetailDisplayUrlRq&amp;MAIN_ACCOUNT_TYPE=<mba:out value="${lonaccounts.mainAccountType}"/>&amp;ACCOUNT_TYPE=<mba:out value="${lonaccounts.accountType}"/>&amp;CURRENCY=<mba:out value="${lonaccounts.currencyCode}"/>&amp;ACCOUNT_IDX=<mba:out value="${position.index}"/>"></Button>
                                  <!-- <Image imagesrc="selected.png" umeenabled="false" width="100%" height="100%" left="0%" top="0%"/> -->
                                  
                                  <Label  styleclass="ACop_LBL_submenuAcc1" >
                                  	<mba:message key="AccSubMenu.AccNbr"/> <mba:out value="${lonaccounts.accountNumber}" entity="ACCOUNTID"/></Label>
                                  <Label  styleclass="ACop_LBL_submenuAcc2" >
                                  	<mba:message key="AccSubMenu.AccBal"/> <mba:out value="${lonaccounts.accountBalance}"/></Label>
                                  <Label  styleclass="ACop_LBL_submenuAcc3" >
                                  	<mba:message key="AccSubMenu.AccType"/> <mba:out value="${lonaccounts.subAccountTypeToDescription}"/></Label> 
                                  
                                  <Line     styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%" />
                           </Panel>
                           </mba:forEach> 
                           
                           
                           <Label styleclass="ACop_LBL_submenuTitle">
                           <mba:message key="AccSubMenu.DematAccLbl"/>
                           </Label>           
                           
                           <mba:forEach items="${ValueObject5}" var="dematAccounts" varStatus="position">
                           <Panel id="AcOpDetail__PNL_demat" styleclass="ACop_PNL_submenuSP" >
                                  
                                  <Button id="AcOpDetail_BTN_5"  type="button"  styleclass="ACop_PNL_submenuBTN" value="details"  anchor="AndroidTab_DematViewHold" ></Button>
                                  <!-- <Image imagesrc="selected.png" umeenabled="false" width="100%" height="100%" left="0%" top="0%"/> -->
                                  
                                  <Label  styleclass="ACop_LBL_submenuAcc1" >
                                  	<mba:message key="AccSubMenu.AccNbr"/> <mba:out value="${dematAccounts.accountNumber}" entity="ACCOUNTID"/></Label>
                                  <Label  styleclass="ACop_LBL_submenuAcc2" >
                                  	<mba:message key="AccSubMenu.AccBal"/> 123.0 INR</Label>
                                  <Label  styleclass="ACop_LBL_submenuAcc3" >
                                  	Account Type: Saving</Label> 
                                  
                                  <Line   styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%" />
                           </Panel>
                     	   </mba:forEach>
                     	   
                           
                           <Label styleclass="ACop_LBL_submenuTitle">
                           <mba:message key="AccSubMenu.CCAccLbl"/>
                           </Label>        
                           
                           <mba:forEach items="${ValueObject4}" var="ccSummary" >
                           <Panel id="AcOpDetail__PNL_cc"    styleclass="ACop_PNL_submenuSP"  >
                                  
                                  <Button id="AcOpDetail_BTN_6" type="button" styleclass="ACop_PNL_submenuBTN" value="details"  anchor="AndroidTab_CreditCardDetails" ></Button>
                                  <!-- <Image imagesrc="selected.png" umeenabled="false" width="100%" height="100%" left="0%" top="0%"/> -->
                                  
                                  <Label  styleclass="ACop_LBL_submenuAcc1" >
                                  	<mba:message key="AccSubMenu.AccNbr"/> <mba:out value="${ccSummary.cardNo}" entity="CREDITCARDNO"/></Label>
                                  <Label  styleclass="ACop_LBL_submenuAcc2" >
                                  	<mba:message key="AccSubMenu.AccBal"/> <mba:out value="${ccSummary.amountDue}"/></Label>
                                  <Label  styleclass="ACop_LBL_submenuAcc3" >
                                  	<mba:message key="AccSubMenu.AccType"/> <mba:out value="${ccSummary.asOfDate}"/></Label> 
                                  
                                  <Line   styleclass="ACop_LINE_line" linecolor="#cccccc" top="97%" />
                           </Panel>
                           </mba:forEach>
                           
                           
			</Panel>