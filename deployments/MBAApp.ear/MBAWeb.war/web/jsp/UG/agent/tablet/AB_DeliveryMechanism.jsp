<%@ include file="AB_IncludeImports.jsp" %>

<Panel   width="25%"  >
<Label  styleclass="Label_DM"  top="16%"  id="MsgLabel1" >
					<fmt:message key="Message.a"/>
</Label>
<Label styleclass="Label_DM" top="33%"  id="MsgLabel2" >
					<fmt:message key="Message.b"/>
</Label>

</Panel>
<Panel   width="15%"  halign="center" >
<Panel layout="horizontal"  top="0%"  >

            
  <mba:set var="email"><fmt:message key="EmailCheckBox"/></mba:set>
  <mba:set var="chk" value="0"></mba:set> 
  <mba:if test="${email eq '1'}">
  <mba:set var="chk" value="1"></mba:set>
   </mba:if>
  

<Input id="EmailCheckBox" type="checkbox"    checked="${chk}"  left="10%"  imageon="red1.png" imageoff="icon1.png" value="1" />
<Label styleclass="Label_DM1"   id="EmailLabel" ><fmt:message key="Message.Email"/> </Label>
</Panel>
<Panel layout="horizontal"   top="35%"  >

<mba:set var="sms"><mbaParams:value key="SmsCheckBox"/></mba:set>
<mba:set var="brk" value="0"></mba:set> 
<mba:if test="${sms eq '1'}">
<mba:set var="brk" value="1"></mba:set>
</mba:if>
  

<Input id="SmsCheckBox" type="checkbox" checked="${brk}"  left="10%" imageon="red1.png" imageoff="icon1.png" value="1" />
<Label  styleclass="Label_DM1"  id="SMSLabel" ><fmt:message key="Message.SMS"/> </Label>
</Panel>
</Panel>


<Panel  width="25%" >
<Input id="Email"    height="35%" top="10%" borderstyle="rounded" halign="left"  maxlength="50"  styleclass="Input_Style" type="text"  />
</Panel>

