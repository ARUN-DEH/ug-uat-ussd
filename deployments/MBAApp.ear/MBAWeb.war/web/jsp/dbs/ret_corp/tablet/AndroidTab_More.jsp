<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_More" layout="vertical" bgimagesrc="fb_login_bg.png">
       <Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >          
             <%@include file="AndroidTab_Header.jsp" %>
		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
                  
 				<!-- Quick Links -->
				<%@include file="AndroidTab_QuickLinks.jsp" %>
				<!-- Submenus -->			
			 <Panel id="Payment_PNL_SubMenus" bgimagesrc="middlepane_bg.png" layout="vertical" styleclass="ACop_PNL_submenuMain" sepspacing="0" >
			       <Panel  id="Payment__PNL_RegisteredBiller"   styleclass="ACop_PNL_submenuSP"   >
					<mba:choose>
						<mba:when test="${CLICKED eq 'RFRFRND'}">		
							<Button id="Payment_PNL_Biller_submenu" type="button" styleclass="ACop_PNL_submenuBTN11" value="details" anchor="AndroidTab_ReferaFriendSelRq" ></Button> 
								<Label  id="Payment_LBL_submenuTitle" styleclass="ACop_LBL_submenuTitle" >
									<mba:message key="ReferaFriend.lblRefer"/>
								</Label>		       
						</mba:when>		               
						<mba:otherwise>
							<Button id="Payment_PNL_Biller_submenu" type="button" styleclass="ACop_PNL_submenuBTN" value="details" anchor="AndroidTab_ReferaFriendSelRq" ></Button>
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
       <Panel  id="PANEL_SELFAUDIT"   styleclass="ACop_PNL_submenuSP" >
                    <mba:choose>
                        <mba:when test="${CLICKED eq 'SLFAUDIT'}">          
				        	<Button  id="More_Submenu_button" name="More_Submenu_button" type="button" value="details" anchor="AndroidTab_SelfAuditDateEnquiry&amp;CLICKED=SLFAUDIT" styleclass="ACop_PNL_submenuBTN11" ></Button>
				        </mba:when>
				        <mba:otherwise>
				           <Button  id="More_Submenu_button" name="More_Submenu_button" type="button" value="details" anchor="AndroidTab_SelfAuditDateEnquiry&amp;CLICKED=SLFAUDIT" styleclass="ACop_PNL_submenuBTN" ></Button>
				        </mba:otherwise>    
				     </mba:choose>       
				            <!-- <Image  imagesrc="selected.png" umeenabled="false" styleclass="SubImgStyle"/>  -->
				            <Label  styleclass="ACop_LBL_submenuTitle" ><mba:message key="More.SelfAuditing.SubTitle"/></Label>
				            <Line   id="Payment_LBL_submenu"  styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%"  />
						</Panel>
      				      
                 <Panel  id="PANEL_SEC_QUEST"   styleclass="ACop_PNL_submenuSP" >
                      <mba:choose>
                        <mba:when test="${CLICKED eq 'SETSECURITY'}">           
				        	<Button  id="More_Submenu_button" name="More_Submenu_button" type="button" value="details" anchor="AndroidTab_SetSecurityQuestions&amp;CLICKED=SETSECURITY" styleclass="ACop_PNL_submenuBTN11" ></Button>
				        </mba:when>
				        <mba:otherwise>
				           <Button  id="More_Submenu_button" type="button" value="details" anchor="AndroidTab_SetSecurityQuestions&amp;CLICKED=SETSECURITY" styleclass="ACop_PNL_submenuBTN" ></Button>
				        </mba:otherwise> 
				       </mba:choose>    
				            
				            <!-- <Image  imagesrc="selected.png" umeenabled="false" styleclass="SubImgStyle"/>  -->
				            <Label  styleclass="ACop_LBL_submenuTitle" ><mba:message key="More.SetSecurityQuestions.SubTitle"/></Label>
				            <Line   id="Payment_LBL_submenu"  styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%"  />
						</Panel>
					
					    <Panel  id="PANEL_Contact"   styleclass="ACop_PNL_submenuSP" >
                      <mba:choose>
                        <mba:when test="${CLICKED eq 'CONTACTUS'}">           
				        	<Button  id="Contact" name="Contact" type="button" value="details" anchor="AndroidTab_ContactUs&amp;CLICKED=CONTACTUS" styleclass="ACop_PNL_submenuBTN11" ></Button>
				        </mba:when>
				        <mba:otherwise>
				           <Button  id="Contact" name="Contact" type="button" value="details" anchor="AndroidTab_ContactUs&amp;CLICKED=CONTACTUS" styleclass="ACop_PNL_submenuBTN" ></Button>
				        </mba:otherwise> 
				       </mba:choose>    
				            
				            <!-- <Image  imagesrc="selected.png" umeenabled="false" styleclass="SubImgStyle"/>  -->
				            <Label  styleclass="ACop_LBL_submenuTitle" ><mba:message key="NonQuickLinkLI.ContactUS"/></Label>
				            <Line   id="Payment_LBL_submenu"  styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%"  />
						</Panel>
						
						<!-- MBK_008 start  -->
						<Panel id="PANEL_OthrChan" styleclass="ACop_PNL_submenuSP">
						<mba:choose>
							<mba:when test="${CLICKED eq 'OTHRCHAN'}">
								<Button id="OthrChan" 
										name="OthrChan" 
										type="button" 
										value="details"
										anchor="AndroidTab_OtherChannelSelectionMenu&amp;CLICKED=OTHRCHAN"
										styleclass="ACop_PNL_submenuBTN11">
								</Button>
							</mba:when>
							<mba:otherwise>
								<Button id="OthrChan" 
										name="OthrChan" 
										type="button" 
										value="details"
										anchor="AndroidTab_OtherChannelSelectionMenu&amp;CLICKED=OTHRCHAN"
										styleclass="ACop_PNL_submenuBTN">
								</Button>
							</mba:otherwise>
						</mba:choose>
						<Label styleclass="Vas_LBL_submenuTitle">
							<mba:message key="Panel.Label.RegisterOthrChannel" />
						</Label>
						<Line id="Payment_LBL_submenu" styleclass="ACop_LINE_line" linecolor="#cccccc" top="97%" />
						</Panel>
						<!-- MBK_008 end -->
						
						    <Panel  id="PANEL_Locate"   styleclass="ACop_PNL_submenuSP" >
                      <mba:choose>
                        <mba:when test="${LOCATE_CLICKED eq 'LOCATEUS'}">           
				        	<Button  id="Locate" name="Locate" type="submit" value="details"  styleclass="ACop_PNL_submenuBTN11" ></Button>
				        </mba:when>
				        <mba:otherwise>
				           <Button  id="Locate" name="Locate" type="submit" value="details"  styleclass="ACop_PNL_submenuBTN" ></Button>
				        </mba:otherwise> 
				       </mba:choose>    
				            
				            <!-- <Image  imagesrc="selected.png" umeenabled="false" styleclass="SubImgStyle"/>  -->
				            <Label  styleclass="ACop_LBL_submenuTitle" ><mba:message key="NonQuickLinkLI.LocateUs"/></Label>
				            <Line   id="Payment_LBL_submenu"  styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%"  />
						</Panel>
						
						
						    <Panel  id="PANEL_Locate"   styleclass="ACop_PNL_submenuSP" >
                      <mba:choose>
                        <mba:when test="${CLICKED_LANG eq 'LANGUAGE'}">           
				        	<Button  id="Lanuagae" name="Lanuagae" type="button" value="details" anchor="AndroidTab_LanguageSelectPage_Login&amp;CLICKED_LANG=LANGUAGE" styleclass="ACop_PNL_submenuBTN11" ></Button>
				        </mba:when>
				        <mba:otherwise>
				           <Button  id="Lanuagae" name="Lanuagae" type="button" value="details" anchor="AndroidTab_LanguageSelectPage_Login&amp;CLICKED_LANG=LANGUAGE" styleclass="ACop_PNL_submenuBTN" ></Button>
				        </mba:otherwise> 
				       </mba:choose>    
				            
				            <!-- <Image  imagesrc="selected.png" umeenabled="false" styleclass="SubImgStyle"/>  -->
				            <Label  styleclass="ACop_LBL_submenuTitle" ><mba:message key="NonQuickLinkLI.Language"/></Label>
				            <Line   id="Payment_LBL_submenu"  styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%"  />
						</Panel>
					</Panel>  

			<!-- Right Panel Top -->
			<Panel id="Refer_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">
			

				<!-- Right Panel bottom -->
				<Panel id="Refer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style" sepspacing="0"  >

						<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>

					<Panel id="ExistingPwd" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="ReferaFriend.lblName"/>
							
						</Label>
						<Input id="friendname" name="friendname" type="text" placeholder="${param.friendname}" value="${param.friendname}" styleclass="BP_Text_right_Transfer" />

					</Panel>

					<Panel id="NewPwd" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="ReferaFriend.lblMbl"/>
						</Label>
						<Input id="friendmobile" name="friendmobile" placeholder="${param.friendmobile}" value="${param.friendmobile}" type="number" styleclass="BP_Text_right_Transfer" />
					</Panel>


					<Panel id="ReenterPWD" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="ReferaFriend.lblMyname"/>
						</Label>

						<Input id="yourname" name="yourname" type="text" placeholder="<mba:choose><mba:when test="${param.yourname eq '' or param.yourname eq null}"> ${sessionScope['USERNAME'] }</mba:when><mba:otherwise>${param.yourname}</mba:otherwise></mba:choose>" 
						value="<mba:choose><mba:when test="${param.yourname eq '' or param.yourname eq null}"> ${sessionScope['USERNAME']  }</mba:when><mba:otherwise>${param.yourname}</mba:otherwise></mba:choose>" 
						styleclass="BP_Text_right_Transfer" />
					</Panel>


					<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
							styleclass="ButtonPaneLBTNSepMid_Style" />

					</Panel>


					<Panel id="buttons" styleclass="Transfers_Panel_Components"
						sepspacing="0"  >
					
						<Button id="ReferAfriend" name="ReferAfriend" type="submit" value="ReferAfriend" 
							 styleclass="Button_rightGrey_TransferMainRight" halign="center" bgimagesrc="primary_action_blue.png" >
							<mba:message key="ReferaFriend.btnShare"/>	
						</Button>
					</Panel>

				</Panel>	
		</Panel>
	</Panel>

	<Location id="location" name="mylocation"/> 
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
</Panel>
</Viewcontainer>
