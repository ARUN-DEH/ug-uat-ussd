<%@ include file="CommonInclude.jsp" %>
<Common_Error>

      <abc>
            <Type>Custom</Type>
            <DataTypeName>ErrorMessages</DataTypeName>
            <Data>
            <Message><mba:out name="ERROR_MESSAGE" object="cache"/></Message>   
            <Style></Style>
            <Title>Ok</Title>                 
			<Style></Style>
            </Data>
      </abc>
      <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
   <mba:mbparam/>


</Common_Error>