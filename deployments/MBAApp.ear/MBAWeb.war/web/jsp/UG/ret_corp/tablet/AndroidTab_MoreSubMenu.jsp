<%@ include file="CommonInclude.jsp" %>



<Panel id="More_submenus" bgimagesrc="middlepane_bg.png" layout="vertical" styleclass="ACop_PNL_submenuMain" sepspacing="0" >
		
	
    	<Panel  id="Payment__PNL_RegisteredBiller"   styleclass="ACop_PNL_submenuSP"   >
					<mba:choose>
						<mba:when test="${CLICKED eq 'RFRFRND'}">		
							<Button id="Payment_PNL_Biller_submenu" type="button" styleclass="ACop_PNL_submenuBTN11" value="details" anchor="AndroidTab_ReferAFriendURLRq&amp;menuId=RFRN&amp;CLICKED=RFRFRND" ></Button> 
								<Label  id="Payment_LBL_submenuTitle" styleclass="ACop_LBL_submenuTitle" >
									<mba:message key="ReferaFriend.lblRefer"/>
								</Label>		       
						</mba:when>		               
						<mba:otherwise>
							<Button id="Payment_PNL_Biller_submenu" type="button" styleclass="ACop_PNL_submenuBTN" value="details" anchor="AndroidTab_ReferAFriendURLRq&amp;menuId=RFRN&amp;CLICKED=RFRFRND" ></Button>
							 <Label  id="Payment_LBL_submenuTitle" styleclass="ACop_LBL_submenuTitle" >
							 	<mba:message key="ReferaFriend.lblRefer"/>
							</Label>
						</mba:otherwise>
						<Line styleclass="ACop_LINE_line"/>
					</mba:choose>
					</Panel>
					
					<mba:if test="${BUILD_TYPE eq 'OTP'}">
		<Panel id="Payment__PNL_RegisteredBiller" styleclass="ACop_PNL_submenuSP">


			<mba:choose>


				<mba:when test="${CLICKED eq 'MPIN'}">

					<Button id="ChangeMPIN" name="ChangeMPIN" type="button"
						value="ChangeMPIN" anchor="AndroidTab_ChangeMPIN&amp;CLICKED=MPIN&amp;Page=More"
						styleclass="ACop_PNL_submenuBTN11"></Button>

				</mba:when>



				<mba:otherwise>
					<Button id="ChangeMPIN" name="ChangeMPIN" type="button"
						value="ChangeMPIN" anchor="AndroidTab_ChangeMPIN&amp;CLICKED=MPIN&amp;Page=More"
						styleclass="ACop_PNL_submenuBTN"></Button>
				</mba:otherwise>
			</mba:choose>


			<Label styleclass="ACop_LBL_submenuTitle">
				<mba:message key="Button.ChangeMPIN" />
			</Label>

			<Line id="Payment_LBL_submenu" styleclass="ACop_LINE_line"
				linecolor="#cccccc" top="97%" />
		</Panel>
	</mba:if>

	<mba:if test="${BUILD_TYPE eq 'OTP' or BUILD_TYPE eq 'Pwd'}">

		<Panel id="Payment__PNL_RegisteredBiller" styleclass="ACop_PNL_submenuSP">


			<mba:choose>
				<mba:when test="${CLICKED eq 'TXNPWD'  }">

					<Button id="ChangeTranPwd" type="button" name="ChangeTranPwd"
						value="ChangeTranPwd"
						anchor="AndroidTab_ChangeTransactionPasswordURLRq&amp;CLICKED=TXNPWD&amp;Page=More"
						styleclass="ACop_PNL_submenuBTN11"></Button>

				</mba:when>
				<mba:otherwise>
					<Button id="ChangeTranPwd" type="button" name="ChangeTranPwd"
						value="ChangeTranPwd"
						anchor="AndroidTab_ChangeTransactionPasswordURLRq&amp;CLICKED=TXNPWD&amp;Page=More"
						styleclass="ACop_PNL_submenuBTN"></Button>
				</mba:otherwise>
			</mba:choose>

			<Label styleclass="ACop_LBL_submenuTitle">
				<mba:message key="Button.ChangeTranPWD" />
			</Label>

			<Line id="Payment_LBL_submenu" styleclass="ACop_LINE_line"
				linecolor="#cccccc" top="97%" />
		</Panel>
	</mba:if>

	<mba:if test="${BUILD_TYPE eq 'Pwd'}">
		<Panel id="Payment__PNL_RegisteredBiller" styleclass="ACop_PNL_submenuSP">


			<mba:choose>
				<mba:when test="${CLICKED eq 'PWD' }">

					<Button id="ChangeLoginPwd" type="button" name="ChangeLoginPwd"
						styleclass="ACop_PNL_submenuBTN11" value="ChangeLoginPwd"
						anchor="AndroidTab_ChangeLoginPasswordURLRq&amp;CLICKED=PWD&amp;Page=More"></Button>

				</mba:when>
				<mba:otherwise>
					<Button id="ChangeLoginPwd" type="button" name="ChangeLoginPwd"
						styleclass="ACop_PNL_submenuBTN" value="ChangeLoginPwd"
						anchor="AndroidTab_ChangeLoginPasswordURLRq&amp;CLICKED=PWD&amp;Page=More"></Button>
				</mba:otherwise>
			</mba:choose>


			<Label id="Payment_LBL_submenuTitle2" styleclass="ACop_LBL_submenuTitle">
				<mba:message key="Button.ChangeLoginPWD" />
			</Label>

			<Line styleclass="ACop_LINE_line" linecolor="#cccccc" top="97%" />
		</Panel>
	</mba:if>
					
					<mba:if test="${BUILD_TYPE eq 'OTP'}">
	 <Panel  id="Payment__PNL_RegisteredBiller"   styleclass="ACop_PNL_submenuSP"> 
      <mba:choose>
       <mba:when test="${CLICKED eq 'MDevice'}">                             
         <Button id="Payment_PNL_Biller_submenu" name="Payment_PNL_Biller_submenu" type="button" styleclass="ACop_PNL_submenuBTN11" value="details" 
         	anchor="AndroidTab_ManageDevices&amp;CLICKED=MDevice&amp;Page=More"></Button>
         	
          </mba:when>
          
          
            <mba:otherwise>
             <Button id="Payment_PNL_Biller_submenu" name="Payment_PNL_Biller_submenu" type="button" styleclass="ACop_PNL_submenuBTN" value="details" 
         	anchor="AndroidTab_ManageDevices&amp;CLICKED=MDevice&amp;Page=More"></Button>
         	
            </mba:otherwise>
         	</mba:choose>
	          <Label  id="Payment_LBL_submenuTitle" styleclass="ACop_LBL_submenuTitle" >
	          	<mba:message key="ManageDevices.lblManage"/>
	          </Label>
      </Panel>
      </mba:if>
					
					<Panel  id="Payment__PNL_RegisteredBiller"   styleclass="ACop_PNL_submenuSP"   >
					<mba:choose>
						<mba:when test="${CLICKED eq 'CONTACTUS'}">		
							<Button id="Payment_PNL_Biller_submenu" type="button" styleclass="ACop_PNL_submenuBTN11" value="details" anchor="AndroidTab_ContactUs&amp;CLICKED=CONTACTUS" ></Button> 
								<Label  id="Payment_LBL_submenuTitle" styleclass="ACop_LBL_submenuTitle" >
									<mba:message key="Panel.label.ContactUs"/>
								</Label>		       
						</mba:when>		               
						<mba:otherwise>
							<Button id="Payment_PNL_Biller_submenu" type="button" styleclass="ACop_PNL_submenuBTN" value="details" anchor="AndroidTab_ContactUs&amp;CLICKED=CONTACTUS" ></Button>
							 <Label  id="Payment_LBL_submenuTitle" styleclass="ACop_LBL_submenuTitle" >
							 	<mba:message key="Panel.label.ContactUs"/>
							</Label>
						</mba:otherwise>
						<Line styleclass="ACop_LINE_line"/>
					</mba:choose>
					</Panel>
					
					  <Panel  id="Payment__PNL_RegisteredBiller"   styleclass="ACop_PNL_submenuSP"   >
					<mba:choose>
						<mba:when test="${LOCATE_CLICKED eq 'LOCATEUS'}">		
							<Button id="Payment_PNL_Biller_submenu" type="button" styleclass="ACop_PNL_submenuBTN11" value="details" anchor="AndroidTab_NearATM&amp;LOCATE_CLICKED=LOCATEUS&amp;type=A" ></Button> 
								<Label  id="Payment_LBL_submenuTitle" styleclass="ACop_LBL_submenuTitle" >
									<mba:message key="Panel.Label.Locateus"/>
								</Label>		       
						</mba:when>		               
						<mba:otherwise>
							<Button id="Payment_PNL_Biller_submenu" type="button" styleclass="ACop_PNL_submenuBTN" value="details" anchor="AndroidTab_NearATM&amp;LOCATE_CLICKED=LOCATEUS&amp;type=A" ></Button>
							 <Label  id="Payment_LBL_submenuTitle" styleclass="ACop_LBL_submenuTitle" >
							 	<mba:message key="Panel.Label.Locateus"/>
							</Label>
						</mba:otherwise>
						<Line styleclass="ACop_LINE_line"/>
					</mba:choose>
					</Panel>     
      
    
        <Panel  id="PANEL_SELFAUDIT"   styleclass="ACop_PNL_submenuSP" >
                    <mba:choose>
                        <mba:when test="${CLICKED eq 'SLFAUDIT'}">          
				        	<Button  id="More_Submenu_button" type="button" value="details" anchor="AndroidTab_SelfAuditDateEnquiry&amp;CLICKED=SLFAUDIT" styleclass="ACop_PNL_submenuBTN11" ></Button>
				        </mba:when>
				        <mba:otherwise>
				           <Button  id="More_Submenu_button" type="button" value="details" anchor="AndroidTab_SelfAuditDateEnquiry&amp;CLICKED=SLFAUDIT" styleclass="ACop_PNL_submenuBTN" ></Button>
				        </mba:otherwise>    
				     </mba:choose>       
				            <!-- <Image  imagesrc="selected.png" umeenabled="false" styleclass="SubImgStyle"/>  -->
				            <Label  styleclass="ACop_LBL_submenuTitle" ><mba:message key="More.SelfAuditing.SubTitle"/></Label>
				            <Line   id="Payment_LBL_submenu"  styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%"  />
						</Panel>
      				      
                 <Panel  id="PANEL_SEC_QUEST"   styleclass="ACop_PNL_submenuSP" >
                      <mba:choose>
                        <mba:when test="${CLICKED eq 'SETSECURITY'}">           
				        	<Button  id="More_Submenu_button" type="button" value="details" anchor="AndroidTab_SetSecurityQuestions&amp;CLICKED=SETSECURITY" styleclass="ACop_PNL_submenuBTN11" ></Button>
				        </mba:when>
				        <mba:otherwise>
				           <Button  id="More_Submenu_button" type="button" value="details" anchor="AndroidTab_SetSecurityQuestions&amp;CLICKED=SETSECURITY" styleclass="ACop_PNL_submenuBTN" ></Button>
				        </mba:otherwise> 
				       </mba:choose>    
				            
				            <!-- <Image  imagesrc="selected.png" umeenabled="false" styleclass="SubImgStyle"/>  -->
				            <Label  styleclass="ACop_LBL_submenuTitle" ><mba:message key="More.SetSecurityQuestions.SubTitle"/></Label>
				            <Line   id="Payment_LBL_submenu"  styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%"  />
						</Panel>
						
						<Panel  id="Payment__PNL_RegisteredBiller"   styleclass="ACop_PNL_submenuSP"   >
					<mba:choose>
						<mba:when test="${CLICKED_LANG eq 'LANGUAGE'}">		
							<Button id="Payment_PNL_Biller_submenu" type="button" styleclass="ACop_PNL_submenuBTN11" value="details" anchor="AndroidTab_LanguageSelectPage_Login&amp;CLICKED_LANG=LANGUAGE" ></Button> 
								<Label  id="Payment_LBL_submenuTitle" styleclass="ACop_LBL_submenuTitle" >
									<mba:message key="Panel.Label.Language"/>
								</Label>		       
						</mba:when>		               
						<mba:otherwise>
							<Button id="Payment_PNL_Biller_submenu" type="button" styleclass="ACop_PNL_submenuBTN" value="details" anchor="AndroidTab_LanguageSelectPage_Login&amp;CLICKED_LANG=LANGUAGE" ></Button>
							 <Label  id="Payment_LBL_submenuTitle" styleclass="ACop_LBL_submenuTitle" >
							 	<mba:message key="Panel.Label.Language"/>
							</Label>
						</mba:otherwise>
						<Line styleclass="ACop_LINE_line"/>
					</mba:choose>
					<!-- MBK_008 Self Enrollment tablet -->
					<mba:choose>
						<mba:when test="${CLICKED eq 'OTHRCHAN'}">		
							<Button id="Payment_PNL_Biller_submenu" 
									type="button" 
									styleclass="ACop_PNL_submenuBTN11" 
									value="details"
									anchor="AndroidTab_OtherChannelSelectionMenu&amp;CLICKED=OTHRCHAN"/>
							<Label  id="Payment_LBL_submenuTitle" styleclass="ACop_LBL_submenuTitle" >
								<mba:message key="Panel.Label.RegisterOthrChannel"/>
							</Label>		       
						</mba:when>		               
						<mba:otherwise>
							<Button id="Payment_PNL_Biller_submenu" 
									type="button" 
									styleclass="ACop_PNL_submenuBTN" 
									value="details" 
									anchor="AndroidTab_OtherChannelSelectionMenu&amp;CLICKED=OTHRCHAN"/>
							 <Label  id="Payment_LBL_submenuTitle" styleclass="ACop_LBL_submenuTitle" >
							 	<mba:message key="Panel.Label.RegisterOthrChannel"/>
							</Label>
						</mba:otherwise>
						<Line styleclass="ACop_LINE_line"/>
					</mba:choose>
					</Panel>
					
				<!-- MBK_008 Self Enrollment tablet -->
      
                           
       
</Panel>