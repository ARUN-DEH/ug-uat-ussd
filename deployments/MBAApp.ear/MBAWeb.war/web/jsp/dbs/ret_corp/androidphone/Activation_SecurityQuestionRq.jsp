<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
 <%@ include file="CommonInclude.jsp" %> 
   <Activation_SecurityQuestionRq> 
    
      <HeaderCustom> 
       <Type>Custom</Type> 
       <DataTypeName>PageHead</DataTypeName> 
       <Data> 
        <Style1>FBHeadingLeft</Style1> 
        <Name>Activation</Name> 
        <HeadIndicator>NotHead</HeadIndicator> 
        <Dummy1>NA</Dummy1> 
        <Dummy2>NA</Dummy2> 
        <Dummy3>NA</Dummy3> 
        <Dummy4>NA</Dummy4> 
        <Dummy5>NA</Dummy5> 
    
        <Icon1>alertson_normal.png</Icon1> 
        <Link1>NoPageLink</Link1> 
    
        <Icon2>statistics_normal.png</Icon2> 
        <Link2>NoPageLink </Link2> 
    
        <Icon3>sale_normal.png</Icon3> 
        <Link3>NoPageLink </Link3> 
    
        <Icon4>favourite_normal.png</Icon4> 
        <Link4>NoPageLink</Link4> 
    
        <Icon5>preferences_normal.png</Icon5> 
        <Link5>NoPageLink</Link5> 
    
        <mba:Help/> 
    
        <Endflg>EndHere</Endflg> 
        <Flg>Y</Flg> 
    
       </Data> 
      </HeaderCustom> 
    
           <DivDataType> 
                   <Type>DIVStart</Type> 
                   <Style>FBActiDiv</Style> 
                   <Value>DivDataType</Value> 
           </DivDataType> 
    
           <Text> 
            <Type>Display</Type> 
            <Content>Enter the Security Questions</Content> 
            <Style>centerParaDis</Style> 
      </Text> 
    
      <lb> 
           <Type>LineBreak</Type> 
           </lb> 
           <mba:set var="userDetails" value="${ValueObject2}"></mba:set> 
           <mba:forEach items="${ValueObject1}" var="securityQuestions" varStatus="rowCounter" begin="0"> 
	   <mba:set var="counter" value="${fn:length(ValueObject1)-1}"></mba:set>
       <mba:set var="type" value="DATE"></mba:set> 
       <mba:choose> 
       <mba:when test="${securityQuestions.mFieldType eq type}"> 
           <Combo1> 
                   <Type>Combo</Type> 
                   <Style>combo1Style_Act</Style> 
                   <ComboList> 
                           <List> 
                                   <xxxx> 
                                           <QuestionText> 
                                                   <Type>Display</Type> 
                                                   <Content><mba:out value="${securityQuestions.mSecurityDesc}"/></Content> 
                                                   <Style>Display_Act1</Style> 
                                           </QuestionText> 
                                   </xxxx> 
                           </List> 
                           <List> 
                                   <xxxx> 
                                           <Question${rowCounter.index}> 
                                                   <Type>Text</Type> 
                                                   <PlaceHolder><mba:out value="${userDetails.dateFormat}"/></PlaceHolder> 
                                                   <Value></Value> 
                                                   <Style>Actext3</Style> 
                                           </Question${rowCounter.index}> 
                                   </xxxx> 
                           </List> 
                   </ComboList> 
           </Combo1> 
    
           <lb> 
                   <Type>LineBreak</Type> 
           </lb> 
             </mba:when> 
                  <mba:otherwise> 
           <Combo1> 
                   <Type>Combo</Type> 
                   <Style>combo1Style_Act</Style> 
                   <ComboList> 
                           <List> 
                                   <xxxx> 
                                           <QuestionText> 
                                                   <Type>Display</Type> 
                                                   <Content><mba:out value="${securityQuestions.mSecurityDesc}"/></Content> 
                                                   <Style>Display_Act1</Style> 
                                           </QuestionText> 
                                   </xxxx> 
                           </List> 
                           <List> 
                                   <xxxx> 
                                           <Question${rowCounter.index}> 
                                                   <Type>Text</Type> 
                                                   <Value></Value> 
						<c:if test="${rowCounter.index == counter}">
						<Style>Actext3_Last</Style>
						</c:if>
						<c:if test="${rowCounter.index != counter}">
                                                   <Style>Actext3</Style> 
						</c:if>
                                           </Question${rowCounter.index}> 
                                   </xxxx> 
                           </List> 
                   </ComboList> 
           </Combo1> 
    
           <lb> 
                   <Type>LineBreak</Type> 
           </lb> 
           </mba:otherwise> 
           </mba:choose> 
           </mba:forEach> 
    
           <ButtonCombo> 
                   <Type>Combo</Type> 
                   <Style>FBretbuttonCombostyle</Style> 
                   <ComboList> 
                           <List> 
                                   <Cancel> 
                                           <Type>Button</Type> 
                                           <DisplayType>Submit</DisplayType> 
                                           <Value>Cancel</Value> 
                                           <Style>FBcancel_button</Style> 
                                   </Cancel> 
    
                           </List> 
                           <List> 
                           <Validate_Credentials> 
                                           <Type>Button</Type> 
                                           <DisplayType>Submit</DisplayType> 
                                           <Value>Activate</Value> 
                                           <Style>FBWrapButton</Style> 
                                           <OnClick></OnClick> 
                                   </Validate_Credentials> 
    
                           </List> 
                   </ComboList> 
           </ButtonCombo> 
    
           <DivDataType> 
                   <Type>DIVEnd</Type> 
                   <Value>DivDataType</Value> 
           </DivDataType> 
    
           <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey> 
           <mba:mbparam/> 
    
           <Back> 
           <Type>Custom</Type> 
                   <DataTypeName>CustomBack</DataTypeName> 
           <Data> 
                   <BackRqd>Y</BackRqd> 
           </Data> 
       </Back> 
   </Activation_SecurityQuestionRq> 
