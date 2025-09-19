<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_BeneficiaryHomeCont" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="AcOpdet_PNL_Workflow" >
	<mba:set var="benfDetail" value="${ValueObject3}"/>	
			
					<Panel id="AcOpdet_PNL_Help" styleclass="HelpImg_PNL_generic" >
						<mba:Help/>
					</Panel>

					
						<!-- commented for new Testing -->
					<Panel id="BEN_PNL_BeneficiaryName" styleclass="TwoColumn_LBL_generic"  >
						<Label id="BEN_LBL_BeneficiaryName" styleclass="ACop_LBL_accDetleft"   ><mba:message key="BeneficiaryHomeCont.BeneficiaryName"/></Label>
						<Label id="BEN_LBL_HomeModifyCont1"  styleclass="ACop_LBL_accDetright"   ><mba:out value="${benfDetail.benfName}" /></Label>
					</Panel>
					
					<Panel id="BEN_PNL_NickName" styleclass="TwoColumn_LBL_generic"  >
						<Label id="BEN_LBL_NickName" styleclass="ACop_LBL_accDetleft"   ><mba:message key="BeneficiaryHomeCont.NickName"/></Label>
						<Input id="BNF_NICK_NAME" name="BNF_NICK_NAME" type="text" value="<mba:out name="BNF_NICK_NAME" object="cache"/>"  styleclass="BL_INP_inputTop" />
						
					</Panel>
					
					<Panel id="BEN_PNL_BankName" styleclass="TwoColumn_LBL_generic" >
						<Label id="BEN_LBL_BankName" styleclass="ACop_LBL_accDetleft"   ><mba:message key="BeneficiaryHomeCont.Bankname"/></Label>
						<Label id="BEN_LBL_HomeModifyCont2" styleclass="ACop_LBL_accDetright"   ><mba:out value="${benfDetail.bnfBankName}" /></Label>
					</Panel>
					
					<Panel id="BEN_PNL_AccountNo" styleclass="TwoColumn_LBL_generic" >
						<Label id="BEN_LBL_AccountNo" styleclass="ACop_LBL_accDetleft"   ><mba:message key="BeneficiaryHomeCont.AccountNumber"/></Label>
						<Label id="BEN_LBL_HomeModifyCont3" styleclass="ACop_LBL_accDetright"   ><mba:out value="${benfDetail.benfAccountNo}" entity="ACCOUNTID"/></Label>
					</Panel>
					
					<mba:if test="${USERTYPE eq '2'}">				
					<Panel styleclass="TwoColumn_LBL_generic" >
					
						<Label styleclass="ACop_LBL_accDetleft"   ><mba:message key="BeneficiaryHomeCont.AccessType"/></Label>
						<Select id="BNF_ACCESS_TYPE" name="BNF_ACCESS_TYPE" styleclass="Transfers_Dropdown_TransferBig"   viewmode="picker">
						<mba:set var="accesstype" value="${benfDetail.benfAccessType}"></mba:set>
							<mba:forEach items="${ACCESSTYPE}" var="cocd">							
							<Option value="${cocd.code}" 
							<mba:choose>
								<mba:when test="${cocd.code eq accesstype}">
									selected="1"
								</mba:when>
							</mba:choose>
								><mba:out value="${cocd.description}" /></Option>
							</mba:forEach>
						</Select>
					</Panel>
					</mba:if>	
					
					
					  <mba:set var="sms" value="SMS"></mba:set>
	   		          <mba:set var="email" value="Email"></mba:set>
	   		          <mba:set var="fax" value="FAX"></mba:set>
	   		         <mba:set var="select" value="SELECT"></mba:set>
			         
					
					<Panel id="BEN_PNL_ConfirmationDetailsVia" styleclass="BEN_PNL_bgclor" >
						<Label id="BEN_LBL_ConfirmationDetailsVia" styleclass="BEN_LBL_bgclorLBL"   ><mba:message key="BeneficiaryHomeCont.ConfirmationDetailsVia"/></Label>
						
					</Panel>	
						
					
 				
 					<Panel id="BEN_PNL_Channel_Address" styleclass="TwoColumn_LBL_generic" >
						<Label id="BEN_LBL_Channel" styleclass="BEN_LBL_accDetleftBold"   ><mba:message key="BeneficiaryHomeCont.Channel"/></Label>
						<Label id="BEN_LBL_Address" styleclass="BEN_LBL_accDetrightBold"   ><mba:message key="BeneficiaryHomeCont.Address"/></Label>
					</Panel>
					
				<mba:forEach items="${ValueObject7}" var="notification" varStatus="rowCounter" begin="0">
					
					<Panel id="BEN_PNL_NOTIFICATION_CHANNEL${rowCounter.index+1}" styleclass="TwoColumn_LBL_generic" >
					
						<Select id="NOTIFICATION_CHANNEL${rowCounter.index+1}" name="NOTIFICATION_CHANNEL${rowCounter.index+1}" styleclass="BENCont_INP_Select"  viewmode="picker">
							
							<mba:choose>
				    			<mba:when test="${notification.notificationChannel eq select}">
				    				<Option selected="1" value="">Select</Option>
				    			</mba:when>
				    			<mba:otherwise>
				    				<Option  value="">Select</Option>
				    			</mba:otherwise>
				    		</mba:choose>
							
							<mba:choose>
				    			<mba:when test="${notification.notificationChannel eq sms}">
				    				<Option selected="1" value="SMS">SMS</Option>
				    			</mba:when>
				    			<mba:otherwise>
				    				<Option value="SMS">SMS</Option>
				    			</mba:otherwise>
				    		</mba:choose>
				    		
				    		<mba:choose>
				    			<mba:when test="${notification.notificationChannel eq email}">
				    				<Option selected="1" value="Email">Email</Option>
				    			</mba:when>
				    			<mba:otherwise>
				    				<Option value="Email">Email</Option>
				    			</mba:otherwise>
				    		</mba:choose>
				    		
				    		<mba:choose>
				    			<mba:when test="${notification.notificationChannel eq fax}">
				    				<Option selected="1" value="Fax">Fax</Option>
				    			</mba:when>
				    			<mba:otherwise>
				    				<Option value="Fax">Fax</Option>
				    			</mba:otherwise>
				    		</mba:choose>
							
						</Select>
						<Input id="NOTIFICATION_ADDRESS${rowCounter.index+1}" name="NOTIFICATION_ADDRESS${rowCounter.index+1}" type="text"  placeholder="" styleclass="BL_INP_inputTop" value="<mba:out value="${notification.notificationAddress}"/>" />
					</Panel>
					</mba:forEach>
					
			
					
					<Panel id="line" styleclass="Transfers_Panel_Components">
			       		<Image id="IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" /> 
					</Panel> 
						
					<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >

						<Button id="CancelRq" name="CancelRq" type="button" bgimagesrc="secondary_action_grey.png" value="Login" anchor="AndroidTab_BeneficaryHomeDetails&amp;position=<mba:out value="0"/>" styleclass="Button_rightGrey_TransferMain">
							<mba:message key="BeneficiaryHomeCont.Button.Reset"/>
						</Button>
						
						<Button id="ContinueModifyRq" name="ContinueModifyRq" type="submit" value="Login" bgimagesrc="primary_action_blue.png"  styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="BeneficiaryHomeCont.Button.Continue"/>
						</Button>
					
					</Panel>
					
						<Input type="text" id="BEN_LBL_homeModifylbl1" name="BEN_LBL_homeModifylbl1" value="<mba:out value="${benfDetail.benfName}" />" hidden="1" />
			            
			            <Input type="text" id="BEN_LBL_homeModifylbl3" name="BEN_LBL_homeModifylbl3" value="<mba:out value="${benfDetail.benfEntityType}" />" hidden="1" />
						<Input type="text" id="BEN_LBL_homeModifylbl4" name="BEN_LBL_homeModifylbl4" value="<mba:out value="${benfDetail.benfAccountNo}" />" hidden="1" />
			            <Input type="text" id="BEN_LBL_homeModifylbl5" name="BEN_LBL_homeModifylbl5" value="<mba:out value="${benfDetail.bnfBankName}" />" hidden="1" />
			            <Input type="text" id="BEN_LBL_homeModifylbl6" name="BEN_LBL_homeModifylbl6" value="<mba:out value="${benfDetail.bnfOtherBankBranch}" />" hidden="1" />
			            
					
					<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
					<mba:mbparam/>
				</Panel>

</Viewcontainer>

