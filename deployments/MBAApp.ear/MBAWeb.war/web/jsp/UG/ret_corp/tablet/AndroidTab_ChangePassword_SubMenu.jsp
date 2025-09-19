 <Panel id="Payment_PNL_SubMenus" bgimagesrc="middlepane_bg.png" layout="vertical" styleclass="ACop_PNL_submenuMain" sepspacing="0" >
                   <mba:if test="${BUILD_TYPE eq 'OTP'}">    
                <Panel  id="Payment__PNL_RegisteredBiller"   styleclass="ACop_PNL_submenuSP" >
                                
                                
                                <mba:choose>
                                                                                
                                                                                
                                                                                                <mba:when test="${CLICKED eq 'MPIN'}">
                                                                                                
                                                <Button id="ChangeMPIN" name="ChangeMPIN" type="button" value="ChangeMPIN" anchor="AndroidTab_ChangeMPIN&amp;CLICKED=MPIN" styleclass="ACop_PNL_submenuBTN11" ></Button>
                                                                                                
                                                                </mba:when>
                                                                                                
                                                                                                
                                                                                
                                                <mba:otherwise>
                                                <Button id="ChangeMPIN" name="ChangeMPIN" type="button" value="ChangeMPIN" anchor="AndroidTab_ChangeMPIN&amp;CLICKED=MPIN" styleclass="ACop_PNL_submenuBTN" ></Button>
                                                </mba:otherwise>
                                                </mba:choose>                                                
                                                         
                     
                    <Label  styleclass="ACop_LBL_submenuTitle" >
                                <mba:message key="Button.ChangeMPIN"/>
                    </Label>
                    
                    <Line id="Payment_LBL_submenu"  styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%"  />
               </Panel>
                   </mba:if>     

  <mba:if test="${BUILD_TYPE eq 'OTP' or BUILD_TYPE eq 'Pwd'}">  
                                                                   
                <Panel  id="Payment__PNL_RegisteredBiller"   styleclass="ACop_PNL_submenuSP" >
                                
                                
                                <mba:choose>
                                                                                                <mba:when test="${CLICKED eq 'TXNPWD'  }">
                                                                                                
                                                <Button id="ChangeTranPwd" type="button" name="ChangeTranPwd" value="ChangeTranPwd" anchor="AndroidTab_ChangeTransactionPasswordURLRq&amp;CLICKED=TXNPWD" styleclass="ACop_PNL_submenuBTN11" ></Button>
                                
                                                                                                </mba:when>
                                                <mba:otherwise>
                                                <Button id="ChangeTranPwd" type="button" name="ChangeTranPwd" value="ChangeTranPwd" anchor="AndroidTab_ChangeTransactionPasswordURLRq&amp;CLICKED=TXNPWD" styleclass="ACop_PNL_submenuBTN" ></Button>
                                                </mba:otherwise>
                                                </mba:choose>     
                                                
                    <Label  styleclass="ACop_LBL_submenuTitle" >
                                <mba:message key="Button.ChangeTranPWD"/>
                    </Label>
                    
                    <Line   id="Payment_LBL_submenu"  styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%"  />
                </Panel>
                                                                </mba:if >
                
                                                                <mba:if test="${BUILD_TYPE eq 'Pwd'}"> 
                <Panel  id="Payment__PNL_RegisteredBiller"   styleclass="ACop_PNL_submenuSP"  >
                                
                                
                                <mba:choose>
                                                                                                <mba:when test="${CLICKED eq 'PWD' }">
                                                                                                
                                                <Button id="ChangeLoginPwd" type="button" name="ChangeLoginPwd" styleclass="ACop_PNL_submenuBTN11" value="ChangeLoginPwd" anchor="AndroidTab_ChangeLoginPasswordURLRq&amp;CLICKED=PWD" ></Button>
                                                                
                                                                                                </mba:when>
                                                <mba:otherwise>
                                                <Button id="ChangeLoginPwd" type="button" name="ChangeLoginPwd" styleclass="ACop_PNL_submenuBTN" value="ChangeLoginPwd" anchor="AndroidTab_ChangeLoginPasswordURLRq&amp;CLICKED=PWD" ></Button>
                                                </mba:otherwise>
                                                </mba:choose> 
                                
                    
                    <Label  id="Payment_LBL_submenuTitle2"  styleclass="ACop_LBL_submenuTitle" >
                                <mba:message key="Button.ChangeLoginPWD"/>
                    </Label>
                    
                    <Line   styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%" />
                </Panel>                              
                </mba:if>
         <Image imagesrc="blue_seperator.png" umeenabled="false" styleclass="SubLineImgStyle" />
</Panel>
