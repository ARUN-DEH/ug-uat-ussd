<%@ include file="CommonInclude.jsp" %>
<Panel id="AcOpdet_PNL_SubMenus" bgimagesrc="middlepane_bg.png" layout="vertical" styleclass="ACop_PNL_submenuMain" sepspacing="0" >
                           
                             <!-- <Image imagesrc="middlepane_bg.png" umeenabled="false" width="100%" height="100%" />  -->
         			 <Label styleclass="ACop_LBL_submenuTitle" >Home/Other Bank</Label>  
                           <mba:choose>
							<mba:when test="${not empty(ValueObject2)}"> 
                           <mba:forEach items="${ValueObject2}" var="benfList" varStatus="position">  
                           <Panel  id="BEN__PNLid_BANK"   styleclass="ACop_PNL_submenuSP" >
                                  
                                  <Button  id="BEN_BTN_1" type="button" value="details" anchor="AndroidTab_BeneficaryHomeModify" styleclass="ACop_PNL_submenuBTN" ></Button>
                                  <!-- <Image  imagesrc="selected.png" umeenabled="false" width="100%" height="100%" left="0%" top="0%"/> -->
                                  <Label  id="BEN_LBLid_homeModify"  styleclass="ACop_LBL_submenuAcc1" ><mba:out value="${benfList.beneficiaryName}" /></Label>
                                  <Label  id="BEN_LBLid_homeModify1" styleclass="ACop_LBL_submenuAcc2" ><mba:out value="${benfList.beneficiaryNickName}" /></Label>
                                  
                                   <Line  styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%" />
                           </Panel>
                           </mba:forEach>                             
	                       </mba:when>
	                       	<mba:otherwise>
	                       <Label  styleclass="ACop_LBL_submenuAcc1" >No Beneficiary Found</Label> 
	                       </mba:otherwise>
	                       </mba:choose> 
	                       
                           
                           		
		
                           <Label styleclass="ACop_LBL_submenuTitle"><mba:message key="IMPSManageBenf.IMPS"/></Label>
                           <mba:choose>
							<mba:when test="${not empty(ValueObject3)}">	
                           <mba:forEach items="${ValueObject3}" var="benfList" varStatus="position">        
                           <Panel  id="BEN_PNLid_IMPS" styleclass="ACop_PNL_submenuSP"  >
                                  
                                   <mba:choose>
				  	 <mba:when test="${position.index eq '0' && CLICKED eq 'IMPSBENF'}">  
				               <Button id="AcOpDetail_BTN_3" type="button"  styleclass="ACop_PNL_submenuBTN11" value="details" anchor="AndroidTab_BeneficiaryIMPSModify&amp;IMPS_BENF=${position.index}"></Button>
				          </mba:when>
				           <mba:otherwise>
				            <Button id="AcOpDetail_BTN_3" type="button"  styleclass="ACop_PNL_submenuBTN" value="details" anchor="AndroidTab_BeneficiaryIMPSModify&amp;IMPS_BENF=${position.index}"></Button>
				           </mba:otherwise>
                                 </mba:choose>
                                  
                                  <Label  styleclass="ACop_LBL_submenuAcc1" >${benfList.benNickName}</Label>
                                  <Label  styleclass="ACop_LBL_submenuAcc2" ></Label>
                                  
                                   <Line     styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%" />
                           </Panel>
                           </mba:forEach>                          
	                       </mba:when>
	                        <mba:otherwise>
	                       <Label  styleclass="ACop_LBL_submenuAcc1" >No IMPS Beneficiary Found</Label> 
	                       </mba:otherwise>
	                       </mba:choose> 
                                             
                           
                     </Panel>