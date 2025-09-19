<Panel id="QuickLinks" styleclass="QuickLink_PNL_Main" sepspacing="0">
                        
                        <Image styleclass="QL_IMG_mainBG" imagesrc="leftpane_bg.png" umeenabled="false" />
                         
                        	<Panel id="AcOpDetail__PNL_operative" styleclass="QL_PNL_AcEnq" >
                                    <Button id="QL_BTNid_AcEnq" styleclass="QL_BTN_all" type="button" value="login" anchor="FB_Accounts_Savings"></Button>
                                    <Image  id="QL_imgid_Tab" styleclass="QL_IMG_Tab" imagesrc="tab_selected.jpg" umeenabled="false" />
                                    <Image  id="QL_imgid_Img1" styleclass="QL_IMG_Img" imagesrc="login.png" umeenabled="false" />
                                    <Label  styleclass="QL_LBL_lbl1"  >Login and Activation </Label>
                              </Panel>
                              
                              <Panel id="AcOpDetail__PNL_operative1" styleclass="QL_PNL_FundTrnsfr"  >
                                    <Button id="QL_BTNid_FundTrnfr" styleclass="QL_BTN_all" type="button" value="login" anchor="AndroidTab_LoanAcTransHist"></Button>
                                    <Image  id="QL_imgid_Tab1" styleclass="QL_IMG_Tab" imagesrc="tab_unselected_bg.png" umeenabled="false" />
                                    <Image id="QL_imgid_Img2" styleclass="QL_IMG_Img" imagesrc="location.png" umeenabled="false" />
                                    <Label   styleclass="QL_LBL_lbl1" >Locate US </Label>
                              </Panel>
                              
                          						  
							   <Panel id="AcOpDetail__PNL_operative2" styleclass="QL_PNL_BillPayment">
                              <mba:choose>
								<mba:when test="${CLICKED eq 'CONTACTUS'}">
                                   	 <Button id="QL_BTNid_BillPayment" styleclass="QL_BTN_all" type="button"  value="login" anchor="FB_Accounts_Savings"></Button>
                                   	 <Image id="QL_imgid_Tab2" styleclass="QL_IMG_Tab" imagesrc="tab_selected.jpg" umeenabled="false" />
                                   	 <Image id="QL_imgid_Img3" styleclass="QL_IMG_Img" imagesrc="contact.png" umeenabled="false" />
                                   	 <Label styleclass="QL_LBL_lbl2">Contact US</Label>
                                  </mba:when>
                                  <mba:otherwise>
                                  
                                  <Button id="QL_BTNid_BillPayment" styleclass="QL_BTN_all" type="button"  value="login" anchor="FB_Accounts_Savings"></Button>
                                   	 <Image id="QL_imgid_Tab2" styleclass="QL_IMG_Tab" imagesrc="tab_unselected_bg.png" umeenabled="false" />
                                   	 <Image id="QL_imgid_Img3" styleclass="QL_IMG_Img" imagesrc="contact.png" umeenabled="false" />
                                   	 <Label styleclass="QL_LBL_lbl2">Contact US</Label>
                                  
                                  </mba:otherwise>
                               </mba:choose>
                              </Panel>
                              
                              <Panel id="AcOpDetail__PNL_operative3"  styleclass="QL_PNL_ImmediatePay"  >
                                    <Button  id="QL_BTNid_BillPayment" styleclass="QL_BTN_all" type="button"  value="login" anchor="FB_Accounts_Savings"></Button>
                                    <Image id="QL_imgid_Tab3" styleclass="QL_IMG_Tab" imagesrc="tab_unselected_bg.png" umeenabled="false" />
                                    <Image id="QL_imgid_Img4" styleclass="QL_IMG_Img" imagesrc="faqs.png" umeenabled="false" />
                                    <Label  styleclass="QL_LBL_lbl1" >FAQ'S</Label>
                              </Panel>
                              
                              <Panel id="AcOpDetail__PNL_operative4"  styleclass="QL_PNL_serReq"  >
                                    <Button id="QL_BTNid_BillPayment" styleclass="QL_BTN_all" type="button"  value="login" anchor="FB_Accounts_Savings"></Button>
                                    <Image  id="QL_imgid_Tab4" styleclass="QL_IMG_Tab" imagesrc="tab_unselected_bg.png" umeenabled="false" />
                                    <Image id="QL_imgid_Img5" styleclass="QL_IMG_Img" imagesrc="language.png" umeenabled="false" />
                                    <Label styleclass="QL_LBL_lbl1"  >Language</Label>
                              </Panel>
                </Panel>