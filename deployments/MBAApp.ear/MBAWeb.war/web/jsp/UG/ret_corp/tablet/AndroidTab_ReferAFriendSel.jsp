<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_ReferAFriendSel" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">
				<Panel id="Refer_PNL_Workflow" >

						<Panel id="help" styleclass="Transfers_Panel_Components_Help">
							<mba:Help/>
						</Panel>

					<Panel id="ExistingPwd" styleclass="Transfers_Panel_Components">
						<Label id="Refer_LBL_FRIEND_NAME" styleclass="ACop_LBL_accDetleft">
							<mba:message key="ReferaFriend.lblName"/>							
						</Label>
						<Input id="friendname" name="friendname" type="text" placeholder="${param.friendname}" value="${param.friendname}" styleclass="BP_Text_right_Transfer" />

					</Panel>

					<Panel id="NewPwd" styleclass="Transfers_Panel_Components">
						<Label id="Refer_LBL_NEW_PWD" styleclass="ACop_LBL_accDetleft">
						<mba:message key="ReferaFriend.lblMbl"/>
						</Label>
						<Input id="friendmobile" name="friendmobile" placeholder="${param.friendmobile}" value="${param.friendmobile}" type="number" styleclass="BP_Text_right_Transfer" />
					</Panel>


					<Panel id="ReenterPWD" styleclass="Transfers_Panel_Components">
						<Label id="Refer_LBL_REENTER_PWD" styleclass="ACop_LBL_accDetleft">
						<mba:message key="ReferaFriend.lblMyname"/>
						</Label>

						<Input id="yourname" name="yourname" type="text" placeholder="<mba:choose><mba:when test="${param.yourname eq '' or param.yourname eq null}"> ${sessionScope['USERNAME'] }</mba:when><mba:otherwise>${param.yourname}</mba:otherwise></mba:choose>" 
						value="<mba:choose><mba:when test="${param.yourname eq '' or param.yourname eq null}"> ${sessionScope['USERNAME']  }</mba:when><mba:otherwise>${param.yourname}</mba:otherwise></mba:choose>" 
						styleclass="BP_Text_right_Transfer" />
					</Panel>


					<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image id="Refer_IMG_PAGE_SEPERATOR" imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
							styleclass="ButtonPaneLBTNSepMid_Style" />

					</Panel>


					<Panel id="buttons" styleclass="Transfers_Panel_Components"
						sepspacing="0"  >
					
						<Button id="ReferAfriend" name="ReferAfriend" type="submit" value="ReferAfriend" 
							 styleclass="Button_rightGrey_TransferMainRight" halign="center" bgimagesrc="primary_action_blue.png" >
							<mba:message key="ReferaFriend.btnShare"/>	
						</Button>
					</Panel>
					<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
					<mba:mbparam/>
				</Panel>

</Viewcontainer>
