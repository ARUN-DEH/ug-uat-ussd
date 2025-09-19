<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_ReferAFriend" layout="vertical" bgimagesrc="fb_login_bg.png">
       <Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >          
             <%@include file="AndroidTab_Header.jsp" %>
		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
                  
 				<!-- Quick Links -->
				<%@include file="AndroidTab_QuickLinks.jsp" %>
				<!-- Submenus -->			
			 <%@ include file="AndroidTab_MoreSubMenu.jsp" %> 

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
	</Panel> 
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</Viewcontainer>
